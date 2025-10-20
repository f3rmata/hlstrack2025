# HLS Latency Optimization for SHA256/HMAC Module

## 优化日期

2025年10月19日

## HLS警告问题

### 原始警告信息

1. **LOOP_SHA256_UPDATE_64_ROUNDS**: 用户指定的延迟约束被忽略，因为区域包含具有可变延迟的函数调用
2. **LOOP_SHA256_PREPARE_WT16**: 用户指定的延迟约束被忽略，因为区域包含具有可变延迟的函数调用
3. **VITIS_LOOP_118_1 (hmac.hpp)**: 无法展平循环，外层循环不是完美循环（因为循环锁存器中有非平凡逻辑）
4. **LOOP_SHA256_DIGEST_NBLK**: 无法展平循环，外层循环不是完美循环（因为循环锁存器中有非平凡逻辑）

## 优化方案

### 1. 移除不兼容的延迟约束

#### 文件: `sha224_256.hpp`

**修改位置1 - generateMsgSchedule函数:**

- **问题**: 循环体内部的 `latency max = 65` 约束与流读取操作（`blk_strm.read()`）的可变延迟冲突
- **优化**: 移除 `#pragma HLS latency max = 65` 约束
- **添加**: 增加 `loop_tripcount` 指令帮助HLS工具更好地估算性能

```cpp
// 原代码:
for (uint64_t i = 0; i < n; ++i) {
#pragma HLS latency max = 65
    ...
}

// 优化后:
for (uint64_t i = 0; i < n; ++i) {
#pragma HLS loop_tripcount min = 1 max = 4
    ...
}
```

**修改位置2 - sha256Digest函数:**

- **问题**: `LOOP_SHA256_DIGEST_NBLK` 循环的 `latency max = 32` 约束不兼容
- **优化**: 移除延迟约束，增加更精确的 `loop_tripcount`

```cpp
// 原代码:
LOOP_SHA256_DIGEST_NBLK:
    for (uint64_t n = 0; n < blk_num; ++n) {
#pragma HLS loop_tripcount min = 1 max = 1
#pragma HLS latency max = 32
        ...
    }

// 优化后:
LOOP_SHA256_DIGEST_NBLK:
    for (uint64_t n = 0; n < blk_num; ++n) {
#pragma HLS loop_tripcount min = 1 max = 4
        ...
    }
```

**修改位置3 - 内层循环优化:**

- 为 `LOOP_SHA256_PREPARE_WT16` 和 `LOOP_SHA256_UPDATE_64_ROUNDS` 添加精确的 `loop_tripcount`
- 有助于HLS工具进行更好的性能估算和资源分配

```cpp
LOOP_SHA256_PREPARE_WT16:
    for (short t = 0; t < 16; ++t) {
#pragma HLS pipeline II = 1
#pragma HLS loop_tripcount min = 16 max = 16
        ...
    }

LOOP_SHA256_UPDATE_64_ROUNDS:
    for (short t = 0; t < 64; ++t) {
#pragma HLS pipeline II = 1
#pragma HLS loop_tripcount min = 64 max = 64
        ...
    }
```

### 2. 优化HMAC模块的循环结构

#### 文件: `hmac.hpp`

**修改位置 - kpad函数:**

- **问题**: `VITIS_LOOP_118_1` 无法展平（loop latch中有非平凡逻辑）
- **优化**:
  1. 为外层循环添加明确的标签 `VITIS_LOOP_118_1`
  2. 为内层循环添加标签和 `loop_tripcount` 指令
  3. 拆分循环逻辑，让每个循环更加纯粹

```cpp
// 优化后:
VITIS_LOOP_118_1:
    while (!eStrm.read()) {
#pragma HLS loop_tripcount min = 1 max = 8
        ap_uint<blockSize * 8> k1 = 0;
    LOOP_KPAD_READ_KEY:
        for (int i = 0; i < ((keyLen * 8 + dataW - 1) / dataW); i++) {
#pragma HLS pipeline II = 1
#pragma HLS loop_tripcount min = 1 max = 16
            ...
        }
        ...
    LOOP_KPAD_GEN_PAD:
        for (int i = 0; i < blockSize; i++) {
#pragma HLS unroll
            ...
        }
        ...
    }
```

## 优化效果预期

### 性能方面

1. **更准确的时序**: 移除冲突的延迟约束后，HLS可以生成更优化的调度
2. **更好的流水线**: 精确的 `loop_tripcount` 帮助工具做出更好的流水线决策
3. **减少资源浪费**: 避免为不切实际的延迟约束分配额外资源

### 可综合性

1. **消除警告**: 所有延迟相关的HLS警告应该消失
2. **提高可移植性**: 代码在不同HLS版本间更加稳定
3. **更好的调试**: 循环标签使得报告更易读

## 验证建议

### 1. 功能验证

```bash
cd security/L1/tests/hmac/sha256
make run  # 运行C仿真
```

### 2. 性能分析

- 查看HLS综合报告中的延迟和吞吐量
- 对比优化前后的II (Initiation Interval)
- 检查资源使用情况（LUT, FF, BRAM, DSP）

### 3. 时序验证

- 运行C/RTL联合仿真
- 检查是否满足时序要求
- 验证流水线深度和吞吐量

## 注意事项

1. **流水线II=1保持不变**: 保持了所有关键循环的 `pipeline II = 1` 指令
2. **数组分区不变**: 保持了所有 `array_partition` 指令，确保并行访问
3. **数据流架构不变**: DATAFLOW 指令和流深度配置保持不变

## 额外建议

如果性能仍不满足要求，可以考虑：

1. **调整FIFO深度**:
   - 增加 `w_strm` 的深度（当前为32）
   - 根据实际数据流调整其他stream深度

2. **优化内存实现**:
   - 考虑使用 `bind_storage` 选择更优的FIFO实现（BRAM vs LUTRAM）

3. **展开因子调整**:
   - 如果资源充足，可以考虑部分展开某些循环

4. **增加并行度**:
   - 考虑多实例化处理多个独立消息流

## 参考文档

- Vitis HLS User Guide (UG1399)
- 特别关注 "Optimizing for Throughput" 和 "Pipeline" 章节
- AMD/Xilinx SHA-2 应用笔记
