# HMAC-SHA256 延迟优化方案 V6 - 双轮融合流水线

## 优化目标

- 恢复后基准: ~690 cycles (NUM_TESTS=2)
- 新目标: < 400 cycles，不降低测试数量
- 策略方向:  **一次循环内完成两轮 SHA-256 迭代** + **消息调度双发** + **加深数据流 FIFO**

## 核心思路

### 1. 64轮迭代 → 32次循环

- 新增 `sha256_round` 内联函数，封装单轮状态更新
- `LOOP_SHA256_UPDATE_64_ROUNDS` 改为 `t += 2`，每次循环完成两轮压缩
- 每次循环读取两个 W 值 & 两个 K 常量：

```cpp
for (short t = 0; t < 64; t += 2) {
#pragma HLS pipeline II = 1
  ap_uint<64> packed = w_pair_strm.read();
  uint32_t Wt0 = packed.range(31, 0);
  uint32_t Wt1 = packed.range(63, 32);

  sha256_round(a, b, c, d, e, f, g, h, Wt0, K[t]);
  sha256_round(a, b, c, d, e, f, g, h, Wt1, K[t + 1]);
}
```

**收益**：64 轮 → 32 次循环；若保持 II=1，则压缩阶段理论上减半。

### 2. 消息调度双发 (Wt0 / Wt1)

- `LOOP_SHA256_PREPARE_WT64` 重新设计，一次迭代生成两个 message schedule：

```cpp
for (short t = 16; t < 64; t += 2) {
#pragma HLS pipeline II = 1
    uint32_t Wt0 = ...; // 生成 W_t
    shift_register(W);  // 15→14...
    W[15] = Wt0;
    w_strm.write(Wt0);

    uint32_t Wt1 = ...; // 生成 W_{t+1}
    shift_register(W);
    W[15] = Wt1;
    w_strm.write(Wt1);
}
```

- 通过 `#pragma HLS UNROLL` 完全展开 15 级移位寄存器，从而避免形成内层循环瓶颈。
- `loop_tripcount` 更新为 24，明确调度范围。

**收益**：保证消费者单周期读取两个 W 值时不会欠供，减小跨阶段背压。

### 3. 直接输出打包 W 流 + FIFO 深度匹配

- `generateMsgSchedule` 直接输出 `{Wt_{even}, Wt_{odd}}` 的 64b 流，无需额外打包阶段，生产者侧只需一次写操作即可完成双值推送。
- `w_pair_strm` 深度设为 64，对应 32 次双轮迭代的需求；数据流只需一次 `dup_strm` 扇出即可同步 `generateMsgSchedule` 与 `sha256Digest`。

```cpp
hls::stream<ap_uint<64> > w_pair_strm("w_pair_strm");
#pragma HLS STREAM variable = w_pair_strm depth = 64
```

**收益**：打破单端口 stream 的双读瓶颈，同时精简数据流网络，避免额外的打包延迟和资源消耗。

## 代码入口

- `security/L1/include/xf_security/sha224_256.hpp`
  - `generateMsgSchedule` → 双发改写
  - `sha256_round` → 内联封装
  - `sha256Digest` → 双轮融合，消费打包流
  - `sha256_top` → 精简扇出与 FIFO 配置

## 预期性能评估

| 阶段 | Baseline 迭代数 | V6 迭代数 | 理论节省 |
|------|----------------|-----------|----------|
| 64轮压缩 | 64 × II(≈1.2) | 32 × II(≈1.1) | ~45% |
| Wt 生成 | 48 次 | 24 次 | ~50% |
| 数据流握手 | 受 FIFO 缓冲支持 | 同 | - |

### 估算延迟

- 64 轮压缩：≈ 35-40 cycles / block
- Wt 填充：≈ 40 cycles / block
- 预处理 & 收尾：≈ 40-60 cycles / block
- HMAC 3 个 SHA-256：≈ 3 × (120-140) cycles
- 数据流并行 + 重叠：≈ -120 cycles

**综合预估**：~360-390 cycles （目标 < 400）

> 实际结果需以 `vitis_hls` 报告和 `hls_cosim.rpt` 为准。

## 验证步骤

```bash
cd security/L1/tests/hmac/sha256
make clean
vitis_hls -f run_hls.tcl
make cosim
```

重点检查：

1. `hls/reports/hls_compile.rpt` 中 `LOOP_SHA256_UPDATE_64_ROUNDS`
   - 目标 II = 1
   - 实际 II ≤ 1.2
   - Latency ≈ 40-60 cycles
2. `hls/reports/hls_cosim.rpt`
   - avg latency < 400 cycles

## 资源影响

- LUT/FF：移位寄存器完全展开，资源略增（预计 < +10%）
- BRAM：`w_strm` 深度增加 → 仍在 LUTRAM/FIFO 实现内
- DSP：无新增（SHA-256 主要为逻辑运算）

## 可能风险与缓解

| 风险 | 说明 | 缓解措施 |
|------|------|----------|
| II 违例 | 双读或双写导致流水线拉长 | 1) 增加 FIFO 深度；2) 检查综合报告中数据相关性 |
| 时序压力 | 完全展开移位寄存器增加组合路径 | 可考虑对移位循环 `#pragma HLS PIPELINE rewind` 或适当 `#pragma HLS latency` |
| 功耗上升 | 增加并行度 → 动态功耗略增 | 若功耗敏感，可改为 `factor=2` 部分展开 |

## 后续可选增强

1. **消息调度阵列缓存**：先读取 64 个 W 至本地数组，再用 `array_partition complete` + `#pragma HLS unroll factor=4` 获得进一步加速。
2. **宏块级数据流优化**：为 `sha256Digest` 和 `generateMsgSchedule` 引入 `#pragma HLS dataflow` 内部子阶段，减少串行等待。
3. **HMAC 外层融合**：考察 `mergeKipad`、`mergeKopad` 的 FIFO 深度与 II，避免新的瓶颈。

## 验证快照

添加后可运行：

```bash
./quick_check.sh    # 老脚本，关注 II 和延迟
```

或执行 `verify_baseline.sh` 更新日志，比较 V6 与基准的性能差异。

---

> V6 的核心哲学：**在保持 II=1 的前提下，把算法层面的串行操作合并到一次循环中完成**。这兼顾了吞吐和资源，适合在 xc7z020 等中型器件上追求极限延迟。
