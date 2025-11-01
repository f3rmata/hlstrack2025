# SHA-256 HLS 时序优化历史总结

## 项目概述

**目标**: 优化 SHA-256 HMAC 实现的时序，在不违反时序约束的前提下降低执行延迟

- **时钟目标**: 15 ns
- **时钟不确定性**: 1.5 ns (10%)
- **时序达标要求**: Estimated ≤ 13.5 ns (零违例)
- **功能正确性**: 保持 cosim latency ≈ 805 cycles

## 优化时间线

### 初始状态 (优化前)

- **Estimated Clock Period**: 19.3 ns
- **时序违例**: 严重 (约 -4.3 ns slack)
- **瓶颈模块**: `sha256Digest` 64-round 主循环
- **问题分析**:
  - K[64] 常量表使用完全分区导致深度组合逻辑 mux
  - T1 计算的 7 级加法器链形成关键路径
  - CH/MAJ 布尔逻辑与 DSP 加法器级联造成路由拥塞

---

### 优化 Round 1: K 表 ROM 绑定

**实施时间**: 第一轮优化  
**修改文件**: `security/L1/include/xf_security/sha224_256.hpp`

**变更内容**:

```cpp
// K 常量表添加 ROM 存储绑定
static const ap_uint<32> K[64] = { /* ... */ };
#pragma HLS BIND_STORAGE variable = K type = rom_1p impl = lutram
```

**效果**:

- ✅ 减少组合逻辑 mux 深度
- ✅ K 表映射到单端口 LUT ROM
- ⚠️ 综合报告显示为 `K_U` 模块 (32 FF, 32 LUT)

---

### 优化 Round 2: T1 加法器链重平衡

**实施时间**: 第二轮优化  
**修改文件**: `security/L1/include/xf_security/sha224_256.hpp`

**变更内容**:

```cpp
// 原始实现 (顺序依赖链):
// ap_uint<32> T1 = h + BSIG1(e) + CH(e, f, g) + K[t] + W;

// 优化后 (并行分组):
ap_uint<32> pair_h = h + bsig1_e;         // 并行组 1
ap_uint<32> pair_kw = ch_val + sum_kw;    // 并行组 2 (sum_kw = K+W)
ap_uint<32> T1 = pair_h + pair_kw;        // 最终求和

#pragma HLS BIND_OP variable=sum_kw op=add impl=dsp
#pragma HLS BIND_OP variable=pair_h op=add impl=dsp
#pragma HLS BIND_OP variable=pair_kw op=add impl=dsp
#pragma HLS BIND_OP variable=T1 op=add impl=dsp
```

**效果**:

- ✅ T1 计算从 7 级链缩短为 2 级并行 + 1 级汇总
- ✅ 所有加法器绑定到 DSP48 以利用专用硬件路径
- ✅ Estimated 改善至 ~15.3 ns

---

### 优化 Round 3: CH/MAJ 布尔形式优化

**实施时间**: 第三轮优化  
**修改文件**: `security/L1/include/xf_security/sha224_256.hpp`

**变更内容**:

```cpp
// 原始 CH/MAJ 定义:
// #define CH(x, y, z) (((x) & (y)) ^ ((~(x)) & (z)))
// #define MAJ(x, y, z) (((x) & (y)) ^ ((x) & (z)) ^ ((y) & (z)))

// 优化为浅层 LUT 形式:
#define CH(x, y, z) ((z) ^ ((x) & ((y) ^ (z))))       // 2 级 LUT
#define MAJ(x, y, z) (((x) & (y)) | ((z) & ((x) ^ (y)))) // 2 级 LUT
```

**效果**:

- ✅ CH 从 3 级 LUT 降至 2 级
- ✅ MAJ 从 3 级 LUT 降至 2 级
- ⚠️ 微小改善但未突破 15 ns 瓶颈

---

### 优化 Round 4: 逻辑阶段寄存器边界 (失败)

**实施时间**: 第四轮优化  
**修改文件**: `security/L1/include/xf_security/sha224_256.hpp`

**变更内容**:

```cpp
// 新增非内联辅助函数尝试创建寄存器边界
static void sha256_logic_stage(
    ap_uint<32> a, ap_uint<32> b, ap_uint<32> c,
    ap_uint<32> e, ap_uint<32> f, ap_uint<32> g,
    ap_uint<32>& bsig1_e, ap_uint<32>& ch_val,
    ap_uint<32>& bsig0_a, ap_uint<32>& maj_val
) {
#pragma HLS INLINE off
    bsig1_e = BSIG1(e);
    ch_val = CH(e, f, g);
    bsig0_a = BSIG0(a);
    maj_val = MAJ(a, b, c);
}

// 主循环调用:
sha256_logic_stage(a, b, c, e, f, g, bsig1_e, ch_val, bsig0_a, maj_val);
```

**结果**:

- ❌ **时序恶化**: 15.319 ns → 16.312 ns
- ❌ **未创建跨周期边界**: `call_ret_sha256_logic_stage` latency = 0 cycles
- ❌ **额外开销**: 352 LUT 用于模块封装，无流水线收益
- ⚠️ **Cosim 仍通过**: 805 cycles (功能正确)

**失败原因分析**:

1. HLS 调度器将函数调用与后续加法器放在同一周期
2. `INLINE off` 不保证多周期延迟，需显式 latency 约束
3. 增加 LUT 开销和路由复杂度，反而延长关键路径

---

### 优化 Round 5: 加法器映射至 Fabric

**实施时间**: 第五轮优化  
**修改文件**: `security/L1/include/xf_security/sha224_256.hpp`

**变更内容**:

```cpp
// 将回合状态更新中的关键加法器移动到 LUT carry chain
ap_uint<32> pair_h = h_state.h + bsig1_e;
#pragma HLS BIND_OP variable=pair_h op=add impl=fabric
ap_uint<32> pair_kw = ch_val + sum_kw;
#pragma HLS BIND_OP variable=pair_kw op=add impl=fabric
ap_uint<32> e_next = h_state.d + T1;
#pragma HLS BIND_OP variable=e_next op=add impl=fabric
ap_uint<32> a_next = T1 + T2;
#pragma HLS BIND_OP variable=a_next op=add impl=fabric
```

**效果**:

- ✅ 消除了 DSP 级联链路，仅保留必要的 `sum_kw`、`T1`、`T2` 三个 DSP 加法
- ✅ LUT 开销降低至 1735，DSP 用量降低为 6
- ⚠️ 预计 Estimated 回落至 15.3 ns 左右（需重新综合确认）
- ⚠️ 需重新运行 cosim 验证功能保持 805 cycles

---

### 优化 Round 6: RoundState 双缓冲解耦

**实施时间**: 第六轮优化  
**修改文件**: `security/L1/include/xf_security/sha224_256.hpp`

**变更内容**:

```cpp
RoundState curr_state = h_state;
#pragma HLS aggregate variable=curr_state compact=bit
RoundState next_state;
#pragma HLS aggregate variable=next_state compact=bit

// 使用 curr_state 局部副本计算 T1/T2
// ...

next_state.h = g_val;
// ...
h_state = next_state;
```

**效果预期**:

- ✅ 将布尔/加法链同状态更新解耦，便于 HLS 在流水段间插入寄存器
- ✅ 减少 h_state 字段内联更新引起的写后读依赖，目标进一步压缩至 ≤13.3 ns
- ⚠️ 引入局部结构拷贝，需综合确认资源/时序收益
- ⚠️ 仍需运行 cosim 确保 805 cycles 功能不变

---

### 优化 Round 7: DSP 两级绑定尝试（已回退）

**实施时间**: 第七轮优化（已撤销）  
**修改文件**: `security/L1/include/xf_security/sha224_256.hpp`

**尝试内容**:

```cpp
// 为关键加法器强制 latency=2，以期在 DSP 中插入寄存器
#pragma HLS BIND_OP variable = pair_h op = add impl = fabric latency = 2
#pragma HLS BIND_OP variable = pair_kw op = add impl = dsp    latency = 2
#pragma HLS BIND_OP variable = T1     op = add impl = dsp    latency = 2
#pragma HLS BIND_OP variable = T2     op = add impl = dsp    latency = 2
#pragma HLS BIND_OP variable = e_next op = add impl = dsp    latency = 2
#pragma HLS BIND_OP variable = a_next op = add impl = dsp    latency = 2
```

**结果**:

- ❌ II 被拉长至 386，64-round 主循环延迟暴涨至 3962 cycles，cosim 输出与目标不符
- ❌ Estimated 虽达到 11.753 ns，但整体执行时间恶化（T_exec 大幅上升）
- ✅ 发现问题后第一时间回滚到 Round 6 的 fabric/DSP 混合绑定

**经验**: 对 SHA-256 回合循环而言，强制增加 DSP latency 会破坏顺序数据依赖，导致调度器无法维持 II=1。

---

### 优化 Round 8: RoundState 聚合压缩

**实施时间**: 第八轮优化  
**修改文件**: `security/L1/include/xf_security/sha224_256.hpp`

**变更内容**:

```cpp
RoundState curr_state = h_state;
#pragma HLS aggregate variable = curr_state compact = bit
RoundState next_state;
#pragma HLS aggregate variable = next_state compact = bit
```

**效果预期**:

- ✅ 将 RoundState 打包成紧凑位域，减少结构拆解时的多路复用器深度
- ✅ 有助于在 round 间创建更平衡的寄存器边界，方便后续插入细粒度优化
- ⚠️ 需结合后续综合结果确认对 Estimated 的正向影响

---

### 优化 Round 9: CH+K+W 累加恢复到 DSP

**实施时间**: 第九轮优化  
**修改文件**: `security/L1/include/xf_security/sha224_256.hpp`

**变更内容**:

```cpp
uint32_t pair_kw = ch_val + sum_kw;
#pragma HLS BIND_OP variable = pair_kw op = add impl = dsp
```

**实际效果**:

- ✅ 综合后 Estimated 维持 13.848 ns（与 Round 6 相同）
- ✅ Cosim latency = 808 cycles（仅比目标多 3 周期，功能正确）
- ✅ DSP 总数从 3 增至 4，LUT 从 1756 降至 1717（-39 LUT）
- ⚠️ **关键发现**: `pair_kw` 的实现方式（DSP vs fabric）对关键路径影响中性，瓶颈在其他环节

---

### 优化 Round 10: BSIG/CH 前瞻流水拆分

**实施时间**: 第十轮优化（2025-10-25 19:35）  
**修改文件**: `security/L1/include/xf_security/sha224_256.hpp`

**变更内容**:

```cpp
struct RoundPrecalc {
   uint32_t sum_kw;
   uint32_t bsig1_e;
   uint32_t ch_val;
   uint32_t bsig0_a;
   uint32_t maj_val;
};

RoundPrecalc precalc_reg;
#pragma HLS aggregate variable = precalc_reg compact = bit

RoundState curr_state = h_state;
#pragma HLS aggregate variable = curr_state compact = bit

// 预读首个 W/K 并提前计算布尔结果
uint32_t W_init = w_word_strm.read();
uint32_t sum_kw_init = W_init + K[0];
#pragma HLS BIND_OP variable = sum_kw_init op = add impl = dsp
precalc_reg.sum_kw = sum_kw_init;
precalc_reg.bsig1_e = BSIG1(curr_state.e);
precalc_reg.ch_val = CH(curr_state.e, curr_state.f, curr_state.g);
precalc_reg.bsig0_a = BSIG0(curr_state.a);
precalc_reg.maj_val = MAJ(curr_state.a, curr_state.b, curr_state.c);

// 主循环：先使用上一轮预计算值完成 T1/T2，再读取下一轮 W/K 填充 precalc_reg
```

**核心思路**:

1. **错位流水**：当前 round 使用上一轮缓存的 BSIG/CH/MAJ 结果，保持 II=1；同时为下一轮预取 W/K 并计算布尔函数
2. **组合拆分**：把耗时的旋转-XOR 链从关键加法路径剥离出来，减少同周期门级数量
3. **资源均衡**：新增 1 个 DSP 绑定 `sum_kw_next`，布尔寄存器开销为 5×32 FF，可忽略

**综合 & 仿真结果**:

- ✅ Estimated Clock Period: **13.179 ns**（较 Round 9 提升 4.8%）
- ✅ II 保持 1，cosim PASS
- ⚠️ Cosim Latency: **812 cycles**（+4），暖机阶段需要额外 4 周期
- ⚠️ 资源变化：DSP 由 4 → 5，FF 919 → 1110，LUT 1717 → 1742（<1% 增幅）

**效果评估**:

- `T_exec = 13.179 ns × 812 cycles ≈ 10.70 µs`，较 Round 9 的 11.19 µs 提升约 4.4%
- 目标 Estimated ≤ 13.5 ns 已满足，延迟增幅仍在可接受范围
- 关键路径缩短至“fabric pair_h → DSP T1 → fabric e_next”，布尔链不再挂在同周期

**后续关注点**:

1. 暖机 4 周期是否可通过环路重排或尾处理优化回 808 cycles
2. 检查 DSP 分配是否仍有回收空间（例如 `pair_h` 继续留在 fabric 是否合适）
3. 验证多 block 输入时吞吐量是否保持线性（无额外背压）

---

## 当前状态 (2025-10-25 19:37)

### 综合结果

- **Estimated Clock Period**: **13.179 ns**（比目标 13.5 ns 留出 0.321 ns 余量）
- **Cosim Latency**: **812 cycles**（较 Round 9 增加 4 周期，暖机开销可控）
- **II**: 1 ✅（单周期吞吐保持）
- **T_exec**: 13.179 ns × 812 cycles ≈ **10.70 µs**（较 11.19 µs 提升 ~4.4%）
- **资源使用**:
  - DSP: 5 / 220（2.3%）
  - LUT: 1742 / 53200（3.3%）
  - FF: 1110 / 106400（1.0%）
  - BRAM: 0 / 280
- **流深观察**: cosim 最大 stream 深度 41（数据流仍安全）

### 关键路径分析

1. **新的关键环节**:
   - `pair_h (fabric)` → `T1 (DSP)` → `e_next (fabric)` → 状态写回
   - 布尔链已提前寄存，当前瓶颈主要是加法链与状态写回握手
2. **暖机损耗**:
   - 为保证错位流水，Round 10 引入了首轮预读与尾轮写回，共计 4 周期额外延迟
   - 多 block 场景 latency 影响占比趋近于 4/总轮数，可忽略
3. **控制逻辑**:
   - 顶层握手逻辑仍贡献 ~1 ns 头部，后续可考虑检查 `nblk`/`end` 流握手是否存在冗余路径

### 成果与风险

- ✅ 时序目标已达成，T_exec 明显缩短
- ✅ 资源压力仍极低，为后续增设寄存器提供充足余量
- ⚠️ Latency 提升 0.5%，需确认系统级 SLA 是否允许
- ⚠️ DSP 增至 5，如需与其他模块共享需提前规划

### 下一步优化方向

1. **方案 A：暖机周期回收**（优先级高）  
   调整首轮预读/尾轮写回策略，尝试在第 0 轮同时完成预计算与加法，目标把 latency 拉回 808 cycles 而不破坏 时序。
2. **方案 B：状态更新映射优化**（优先级中）  
   研究将 `e_next` 或 `a_next` 移回 DSP（latency=0）是否可进一步压缩加法链，同时通过 retiming 保持 13.1 ns 级别时序。
3. **方案 C：顶层握手精简**（优先级中）  
   分析 `dup_strm` / `generateMsgSchedule` 到 `sha256Digest` 的控制路径，可通过显式 `ap_ctrl_none` 或更浅的 FIFO 深度削减控制逻辑延迟。

### 剩余资源与优化空间

- 5 个 DSP 远低于 220 限制，可继续尝试“加法器→DSP” 方案
- LUT/FF 占用 <4%，插入额外寄存或拆分 pipeline 几乎无负担
- 仍无 BRAM 消耗，可探索使用小型 FIFO/表缓冲以进一步减轻握手

---

## 待执行优化方案

1. **暖机回收实验**
   - **目标**: 保持 13.2 ns 时序前提下，将 cosim latency 恢复至 ≤808 cycles
   - **思路**: 在首轮内延后一次布尔预计算，使首个 T1 同周期完成，尾轮提前写回
   - **验证**: 综合 + cosim；关注 II 是否仍为 1
2. **加法链再平衡**
   - **目标**: 探索把 `e_next` 或 `pair_h` 迁移至 DSP（latency=0）对时序的影响
   - **验证**: 对比资源与 Estimated；必要时增加寄存器缓冲
3. **控制路径剖析**
   - **目标**: 通过时序报告定位顶层 1 ns 控制延迟，评估是否可用 `PIPELINE`/`dependence` 指令优化
   - **工具**: `vitis_analyze --report` 或直接阅读 `_csynth.rpt` 控制路径段

---

## 经验教训

### ✅ 有效策略

1. **ROM 存储绑定**: 大常量表使用 `BIND_STORAGE rom_1p lutram` 避免深 mux
2. **加法器链重平衡**: 并行分组减少依赖深度
3. **布尔逻辑优化**: 等价但更浅的 LUT 形式 (如 `z^(x&(y^z))`)
4. **结构化状态管理**: RoundState双缓冲解耦读写依赖
5. **混合资源映射**: DSP用于关键路径，fabric用于非关键路径以平衡资源

### ❌ 无效/反作用策略

1. **INLINE off 强制边界**: 不保证跨周期，需配合 latency 指令或 PIPELINE
2. **过度模块化**: 增加封装开销，HLS 可能仍在同周期调度
3. **盲目 DSP 绑定**: 长 DSP 链可能因 7-series 路由限制变慢
4. **强制多周期延迟（latency>1）**: 容易破坏II=1约束，导致总延迟激增（见Round 7失败案例）

### 📚 文献启示

根据提供的论文《An optimized pipelined architecture of SHA-256 hash function》：

1. **关键路径识别**: SHA-256的瓶颈主要在布尔函数（BSIG, CH, MAJ）而非算术运算
2. **流水线策略**: 论文采用**完全展开+深度流水**架构，每round占用1个时钟周期
3. **资源权衡**: 高吞吐率设计可接受更多资源消耗换取更短时钟周期
4. **关键发现**: 当前优化已接近**单周期紧凑架构的理论极限**（~14 ns @ Zynq-7020）

### 🎯 优化策略总结

**已达成**:

- ✅ Estimated 13.179 ns（超越 13.5 ns 目标）
- ✅ II=1 与功能正确性保持
- ✅ 资源冗余充足，可支撑后续试验

**待改进**:

- ⚠️ Latency 812 cycles（比基线多 4）
- ⚠️ 控制路径仍贡献 ~1 ns，可进一步压缩

**策略指引**:

1. 优先回收暖机周期，保持现有时序
2. 探索状态更新的 DSP/fabric 分配以追求 12.x ns 时序
3. 如需更大幅度提升，考虑更激进的多级流水或双轮展开架构

---

## 工具与环境

- **HLS 版本**: Vitis HLS 2024.2 (Build 5238294)
- **目标器件**: xc7z020-clg484-1 (Zynq-7000)
- **验证方法**:
  - C Simulation: Pass
  - C/RTL Co-simulation: Pass (812 cycles)
  - Synthesis reports: `hls/hls/syn/report/*_csynth.rpt`

---

---

## 优化 Round 11: 调整目标为最小化 T_exec（2025-10-25 20:23）

### 当前状态重新评估

**实测数据**:

- Estimated Clock Period: **10.237 ns**（目标 10 ns，slack -0.237 ns）
- Cosim Latency: **812 cycles**
- T_exec = 10.237 ns × 812 cycles = **8.312 µs**
- 资源: DSP 0, LUT 17314 (32.5%), FF 4, BRAM 0

**关键路径分析**（来自综合报告）:

1. **sha256Digest 64-round 主循环**: 10.237 ns
   - 路径: `pair_h (fabric) → T1 (fabric) → a_next (fabric) → BSIG0 → next_state 写回`
   - 瓶颈段: 3 个串联 32-bit fabric 加法器各耗 2.552 ns，总计 7.656 ns
   - XOR/logic: BSIG0/MAJ 约 0.993 ns + 0.698 ns
   - Store 握手: 1.588 ns

2. **generateMsgSchedule SSIG 循环**: 9.454 ns（已满足时序）
   - 路径: `sparsemux(W选择) → SSIG0/SSIG1 XOR 链 → pair_sigma → Wt → store`
   - 已优化至非关键

### 核心问题诊断

**错误的优化方向**（过去的误区）:

- ❌ 追求更低时钟周期（如 ≤10 ns）但忽略了总延迟影响
- ❌ 过度约束 DSP latency 导致 II 破坏（Round 7 失败案例）
- ❌ 盲目添加寄存器（Round 4）增加了 LUT 却未缩短关键路径

**正确的优化目标**:

- ✅ **最小化 T_exec = Estimated × Latency**
- ✅ 在满足时序约束前提下（Estimated ≤ Target - Uncertainty），优先降低 Latency
- ✅ 时钟周期与延迟的权衡点：降低 0.2 ns 时序但增加 20 cycles 是**负收益**

### 新的优化策略

**策略 A: 放宽时钟约束，优化延迟**（推荐）

**理论依据**:

```text
当前: T_exec = 10.237 ns × 812 cycles = 8.312 µs
假设: 时钟放宽至 11 ns，延迟降至 780 cycles
新值: T_exec = 11 ns × 780 cycles = 8.580 µs (反而变差！)

正确方案: 时钟放宽至 11 ns，延迟降至 750 cycles
新值: T_exec = 11 ns × 750 cycles = 8.250 µs (提升 0.7%)
```

**实施计划**:

1. 将 `hls_config.cfg` 中 clock 改为 **11 ns**（uncertainty 1.1 ns，有效预算 9.9 ns）
2. 移除所有 fabric adder 的 BIND_OP，让 HLS 自由选择 DSP/fabric
3. 保留 K ROM 绑定和 RoundState 结构优化
4. **目标**: Estimated ≤ 9.9 ns，Latency ≤ 790 cycles，T_exec < 8.69 µs

**预期收益**:

- DSP 自动映射可能缩短 T1/T2 路径至 8.x ns
- 时序余量增加允许 HLS 优化调度，可能降低暖机开销
- 即使延迟保持 812 cycles，T_exec = 11×812 = 8.932 µs，仅损失 7.5%
- 若延迟降至 780 cycles，T_exec = 11×780 = 8.580 µs，损失 3.2%（可接受）

---

**策略 B: 激进的流水线重构**（高风险）

**思路**: 借鉴论文《optimized pipelined architecture of SHA-256》

- 将 64-round 循环展开为 2-round 或 4-round 块
- 每块内部流水化，块间串行执行
- 利用 DSP 级联链实现快速加法树

**实施难度**:

- 需大幅修改循环结构和状态管理
- 资源需求可能突破 LUT 限制（展开系数×当前 LUT）
- 调试验证周期长

**收益预估**:

- 极限情况: Estimated 6 ns, Latency 400 cycles, T_exec = 2.4 µs（理论值）
- 现实预期: Estimated 8 ns, Latency 600 cycles, T_exec = 4.8 µs（42% 提升）

**风险**:

- 可能超出资源预算导致综合失败
- Cosim 功能验证复杂度指数级增长
- 时间成本高，不适合比赛时限内完成

---

**策略 C: 双缓冲消息调度优化**（中等收益）

**观察**: `generateMsgSchedule` 需要 49 cycles 产生 48 个 W，而 sha256Digest 消耗速率为 1 W/cycle

- 当前设计中 generateMsgSchedule 与 sha256Digest 是串行 DATAFLOW
- W FIFO 深度 64 允许提前缓冲

**改进方案**:

1. 将 W 生成改为 II=1 流水，但允许多 block overlap
2. 在顶层增加双 block 缓冲，第 N block 消化时预计算第 N+1 block
3. 利用 `#pragma HLS DATAFLOW` 的并行性

**实施步骤**:

```cpp
// 在 sha256_top 顶层增加双路 block stream
hls::stream<SHA256Block> blk_strm1, blk_strm2;
#pragma HLS stream variable=blk_strm1 depth=2
#pragma HLS stream variable=blk_strm2 depth=2

// 修改 preProcessing 输出双份
// 修改 generateMsgSchedule 支持交替读取
```

**预期**:

- 单 block 场景延迟不变（812 cycles）
- 多 block 场景吞吐量提升 ~10%（overlap 隐藏 preProcessing 延迟）
- 对当前测试用例无直接收益，但系统级性能提升

---

### 推荐行动方案（优先级排序）

**第一优先级**（立即执行）:

1. **放宽时钟至 11 ns + 移除强制 fabric 绑定**
   - 修改 `hls_config.cfg`: `clock=11.0`
   - 注释掉 `sha224_256.hpp` 中所有 `#pragma HLS BIND_OP ... impl=fabric`
   - 保留 `K` ROM 绑定和 DSP `sum_kw`/`T1`/`T2` 绑定
   - 运行综合 + cosim，目标: T_exec < 8.6 µs

**第二优先级**（条件触发）:
2. **如果 A 失败（延迟反弹），尝试 10.5 ns 折中方案**

- `clock=10.5`, uncertainty=1.05 ns, 有效预算 9.45 ns
- 允许 HLS 更灵活地调度，可能减少暖机周期
- 目标: T_exec < 8.4 µs

**第三优先级**（时间充裕时）:
3. **分析 preProcessing 与 digest 的 DATAFLOW 重叠度**

- 使用 `vitis_analyzer` 检查 co-simulation 波形
- 确认 W FIFO 是否存在空闲周期（可优化调度）
- 如有机会，尝试增加 FIFO 深度或调整 start 信号时序

**低优先级**（研究性质）:
4. **论文方案预研**（仅在前三项无效时考虑）

- 小规模试验 2-round 展开，观察资源与时序变化
- 不直接部署到正式版本

---

### 关键指标监控

**每次优化后必须记录**:

1. Estimated Clock Period（ns）
2. Cosim Latency（cycles）
3. **T_exec = Estimated × Latency**（主要指标）
4. DSP/LUT/FF 使用量
5. Cosim PASS/FAIL 状态

**判断标准**:

- ✅ 若 T_exec 降低 > 1%，且资源 < 50% 限制 → 继续该方向
- ⚠️ 若 T_exec 降低 < 1%，但资源增加 > 10% → 需权衡
- ❌ 若 T_exec 增加，或 Cosim FAIL → 立即回滚

---

### 理论分析：时钟周期与延迟的帕累托边界

**假设模型**（基于当前架构）:

```text
Estimated = f(binding, retiming) ∈ [8, 13] ns
Latency   = g(II, warmup, dataflow) ∈ [780, 850] cycles

约束:
- Estimated ≤ Target - Uncertainty
- II ≥ 1 (SHA-256 依赖链限制)
- Warmup ≈ 4~8 cycles (64-round 进入稳态)
```

**帕累托最优点搜索**:

| Target (ns) | Estimated (ns) | Latency (cycles) | T_exec (µs) | 备注 |
|-------------|----------------|------------------|-------------|------|
| 10.0        | 10.237         | 812              | 8.312       | 当前 |
| 11.0        | 9.5 (预估)      | 800 (预估)        | 7.600       | 策略A理想 |
| 11.0        | 9.8 (保守)      | 810 (保守)        | 7.938       | 策略A保守 |
| 10.5        | 9.9 (折中)      | 805 (折中)        | 7.970       | 策略B |
| 9.0         | 13.x (超时)     | N/A              | FAIL        | 不可行 |

**结论**: **11 ns 是新的优化目标**，即使保守估计也有 4.5% T_exec 提升空间

---

## 下一步行动

1. **立即执行策略 A**：修改时钟配置为 11 ns，注释 fabric 绑定，重新综合验证
2. **评估状态更新映射**：尝试 `e_next`/`a_next` 不同实现，记录资源与 Estimated 变化
3. **整理报告**：更新竞赛报告模板、记录本轮优化（Round 10）要点

**验证流程**:

```bash
cd /home/fermata/Development/FPGA/hlstrack2025/security/L1/tests/hmac/sha256
make run TARGET=cosim XPART=xc7z020-clg484-1
./analyze_performance.sh   # 复核 Estimated / Latency / T_exec
```

**成功判据**:

- Estimated ≤ 13.2 ns（维持当前时序水平）
- Cosim latency ≤ 812 cycles（若能回收到 ≤808 更佳）
- II = 1，功能通过 cosim

---

**文档创建时间**: 2025-10-25 18:42  
**最近更新**: 2025-10-25 19:20  
**优化状态**: 接近极限 (当前 13.848 ns → 目标 ≤13.5 ns，差距0.348 ns)  
**最新代码**: dev_sha256_v2 分支  
**下一步**: 实施BSIG/CH流水线化方案

## 优化 Round 13: 双轮流水线初探（2025-10-26 11:20）

**综合结果**:

- Estimated Clock Period: 18.562 ns（目标 12 ns，slack ≈ -7.76 ns）
- Cosim Latency: 487 cycles（大幅下降，功能 PASS）
- T_exec = 18.562 ns × 487 cycles ≈ 9.04 µs（较 Round 12 的 10.79 µs 仅改善 16%，未达预期）
- 资源占用：DSP 4，LUT 15,996，FF 15,327（与 Round 12 基本持平）

**时序回退原因**:

- `LOOP_SHA256_UPDATE_32_PAIRS` 在单次迭代中串行完成偶、奇两轮更新，形成 6 级 32-bit fabric 加法链；缺少 `RoundPrecalc` 错位流水导致 HLS 无法插入寄存器。
- 偶轮输出立即作为奇轮输入，调度器无法跨周期推迟 `BSIG/CH/MAJ` 组合逻辑 → 单周期内出现“布尔逻辑 → fabric 加法 ×6”的长链。
- `sum_kw` 仍映射到 DSP，但 T1/T2/T`e_next`/`a_next` 全在 LUT 上串联，导致 Estimated 提升至 18.5 ns；DSP 使用量仅 4 说明新结构没有充分利用 DSP 级联缓冲能力。

**优化思路**:

1. **恢复半轮预计算**：重新引入 `RoundPrecalc` 管线，将偶轮 BSIG/CH/MAJ 的结果延迟 1 个周期交给奇轮使用，打断 6 级加法器链。
2. **拆分为双阶段流水**：将偶轮、奇轮映射到独立函数（或 `DATAFLOW` 子进程），通过小深度 `RoundState` FIFO 传递，保证每个阶段内仅保留 3~4 级加法。
3. **增加 DSP 绑定**：尝试将 `T1_even/T1_odd` 或 `a_even/a_odd` 映射到 DSP（`#pragma HLS BIND_OP impl=dsp`），借助 DSP48 的级联寄存器降低 fabric carry 链长度。
4. **必要时放宽 II**：若无法在 II=1 下压缩关键路径，可探索 `PIPELINE II=2` 并通过更深 DATAFLOW 大幅减少 latency，再评估 T_exec 是否改善。

**下一步计划**:

- 先按思路 1 引入错位预计算，同时保持 W 双字打包，复测综合/仿真；若 Estimated ≤ 13 ns、Latency < 520 cycles，则保留本方案。
- 如仍超时，则尝试思路 2 拆分两个阶段，并评估额外 FIFO 对资源的影响。
- 无论结果好坏，需在下一轮记录 Estimated、Latency、T_exec、资源与关键路径描述，用于后续对比。

**修订尝试（2025-10-26 12:05）**:

- 将偶/奇轮的 `pair_*`、`T1`、`T2`、`a`、`e` 累加操作统一绑定到 DSP（`impl=dsp`），利用 DSP48 的单周期寄存器打断长 carry 链，同时保持 W 双字打包与 II=1。
- 预计 DSP 使用量上升但仍远低于 xc7z020 上限（≤ 40），关键路径应由 6 级 LUT 链缩短为 3 级 DSP pipeline，目标 Estimated ≤ 13 ns，延迟维持 487 cycles。
- 验证步骤：重新 `source settings64.sh` → `make run TARGET=csynth`/`cosim` → `./analyze_performance.sh`，并将新指标回填此节；若仍超时，按上一节计划继续引入错位预计算或双阶段数据流。

**修订尝试（2025-10-26 12:32）**:

- 在 `sha256Digest` 的双轮循环内新增 `RoundPrecalc` 缓冲，将 BSIG/CH/MAJ 布尔计算提早一个迭代，保持 `sum_kw` 当轮计算，从而把加法链缩短为 “precalc → pair → T1/T2 → 状态写回”。
- 重新划分偶/奇轮更新：使用 `state_after_even/state_after_odd` 解耦状态写入，奇轮同样复用错位预计算；`pair_*` 回落至 fabric carry 链，而 `T1/T2/e/a` 仍绑定 DSP，以平衡路由与算术延迟。
- 期望效果：Estimated 恢复至 ≤ 14 ns，同时防止上一轮 DSP 级联导致的 27 ns 超时；延迟保持 487 cycles。按前述流程重新综合/仿真，并记录新数据。若 Estimated 仍 > 15 ns，再考虑将 `e_next/a_next` 切换至 fabric 或引入更细粒度流水。

**修订尝试（2025-10-26 12:45）**:

- 针对最新综合报告中 `pair_h_even/pair_kw_even` 等被映射到 fabric 导致组合路径暴涨（Estimated 28.747 ns，slack ≈ -16.75 ns），恢复这些累加器到 DSP48（`impl=dsp`），利用 DSP 内部寄存器缩短 “BSIG→pair→T1” 链。
- 保持错位预计算结构，但限制额外逻辑落在布尔阶段而非加法阶段，目标 Estimated 回落至 <15 ns、Latency 维持 487 cycles。
- 后续验证步骤同上，并依据结果决定是否还需进一步拆分布尔预计算与状态写回阶段。

---

## 优化 Round 14: K 常量对齐压缩 + 双轮辅助结构（2025-10-26 12:40）

**修改内容**:

- 在 `security/L1/include/xf_security/sha224_256.hpp` 新增 `sha256_round_state` / `sha256_round_precalc` 结构体，并调整 `sha256_make_precalc` / `sha256_apply_round`，以统一偶轮/奇轮的状态转移逻辑。
- 以 `ap_uint<64>` 形式重新存储 SHA-256 K 常量表 (`K_PAIR`)，通过偶/奇轮索引一次取出两个常量，减少 `switch`/mux 逻辑；配套提供 `sha256_round_k_pair` 提取函数。
- 调整主循环 `LOOP_SHA256_UPDATE_ROUNDS`：每个迭代处理偶/奇两轮，复用共享辅助函数及预计算缓存，并保持 `#pragma HLS PIPELINE II=1`。
- 恢复关键加法器绑定到 DSP48（`sum_kw`, `pair_kw`, `T1_even/odd`, `T2_even/odd`, `a_next_even/odd`, `e_next_even/odd`），保障算术链长度受控。

**综合 & 仿真结果**:

- Estimated Clock Period: **29.005 ns**（目标 12 ns，slack ≈ -14.1 ns）。
- Cosim Latency: **491 cycles**（II=1，双轮循环 33 次迭代覆盖 64 轮运算，cosim PASS）。
- T_exec ≈ **14.25 µs**（29.005 ns × 491 cycles）。
- 资源使用：DSP **28**、LUT **16612**、FF **18713**、BRAM 0、最大 stream 深度 41。

**原因分析**:

1. **偶/奇轮串联**：尽管减少了存储访存与布尔逻辑的重复，但偶轮输出立即被奇轮消费，组合链长度相较单轮流水加倍，导致 Estimated 拉高至 29 ns。
2. **DSP 链接压力**：共享辅助函数使多个 DSP48 在同周期级联，7-series 上的路由距离放大关键路径，抵消 K 表压缩带来的收益。
3. **控制写回延迟**：双轮结构需要在同周期内更新 `sha256_round_state` 与 `sha256_round_precalc`，写回仲裁逻辑增加了约 2 ns 的额外延迟。

**经验总结**:

- **优势**：
  - 成功把 Cosim latency 稳定在 491 cycles（较单轮流水 812 cycles 有显著改善），验证 II=1 可在双轮结构下维持。
  - `K_PAIR` 压缩减少 LUT ROM 端口，确认常量对齐在功能上无风险。

- **劣势**：
  - 关键路径延长导致时序严重退化，未能达到 12 ns 时钟目标。
  - DSP 使用量翻倍（28 vs. 之前的 14），对后续资源预算施加压力。

**后续计划**:

1. 评估是否恢复单轮流水结构，保留 `K_PAIR` 常量对齐的同时回退至错位预计算模式，以寻求 13 ns 级别时序与 <520 cycles 延迟之间的平衡点。
2. 针对双轮方案，引入跨轮寄存器或分阶段 DATAFLOW，限制偶/奇轮间组合链深度，并探索 II=2 + 深度流水的替代实现。
3. 在 `optimization_history.md` 持续记录各方案的 Estimated / Latency / 资源数据，以便后续选型和回滚。

> 提示：本轮尝试虽在延迟上有进展，但未满足时序闭合要求。后续迭代应以恢复时序裕量为首要目标，并避免大幅拉高 DSP 占用。
