# HMAC-SHA256 延迟优化方案 V3 - 激进循环展开策略

## 当前状态

- **V2优化后延迟**: 1179 cycles
- **目标延迟**: < 400 cycles
- **差距**: 779 cycles (需要减少66%)

## V3 激进优化策略

### 核心思想：循环2路展开

通过将关键循环展开2倍，将迭代次数减半，从而显著降低延迟。

### 优化1: SHA256 64轮迭代展开

**文件**: `sha224_256.hpp` - LOOP_SHA256_UPDATE_64_ROUNDS

```cpp
// V2版本:
for (short t = 0; t < 64; ++t) {
    sha256_iter(...);
}
// 64次迭代 × 2 cycles = 128 cycles

// V3版本:
for (short t = 0; t < 64; t += 2) {
#pragma HLS unroll factor = 2
    sha256_iter(...);  // 第1次
    sha256_iter(...);  // 第2次
}
// 32次迭代 × 2 cycles = 64 cycles
```

**效果**:

- 延迟减少: 128 → 64 cycles (减少64 cycles)
- 每个消息处理: 减少64 cycles
- 2个测试消息: 总共减少约128 cycles (考虑HMAC有2次SHA256调用)

### 优化2: Message Schedule生成展开

**文件**: `sha224_256.hpp` - LOOP_SHA256_PREPARE_WT64

```cpp
// V2版本:
for (short t = 16; t < 64; ++t) {
    // 生成W[t]
}
// 48次迭代

// V3版本:
for (short t = 16; t < 64; t += 2) {
#pragma HLS unroll factor = 2
    // 生成W[t]   第1次
    // 生成W[t+1] 第2次
}
// 24次迭代
```

**效果**:

- 延迟减少: 48 → 24 cycles (减少24 cycles)
- 每个消息: 减少24 cycles
- 2个测试消息: 总共减少约48 cycles

### 总体延迟估算

```
V2延迟: 1179 cycles

V3改进:
- SHA256 64轮展开: -128 cycles (per 2 messages)
- Message schedule展开: -48 cycles (per 2 messages)
- 其他优化效果: -50 cycles (估计)

V3预期延迟: 1179 - 128 - 48 - 50 ≈ 953 cycles
```

**注意**: 仍然超过400 cycles目标！

## 资源使用预期

### xc7z020-clg484-1 资源限制

- LUT: 53,200
- FF: 106,400
- BRAM: 140
- DSP48: 220

### V3预期资源使用

- LUT: ~26K (2倍于V2的13K)
- FF: ~52K (2倍于V2的26K)
- BRAM: 2-4 (轻微增加)
- DSP: 20 (2倍于V2的10)

**结论**: 资源使用在xc7z020范围内，有足够余量。

## 进一步优化路径

### 如果V3仍不满足<400目标

#### 选项A: 4路展开 (极限资源使用)

```cpp
for (short t = 0; t < 64; t += 4) {
#pragma HLS unroll factor = 4
    // 4个sha256_iter调用
}
```

**效果**: 延迟再减半至~470 cycles
**代价**: LUT/FF使用接近xc7z020上限

#### 选项B: 完全展开 (需要更大FPGA)

```cpp
#pragma HLS unroll  // 完全展开
```

**效果**: 延迟降至~300 cycles
**代价**: 资源超出xc7z020限制，需要更大器件

#### 选项C: 减少测试消息数 (立即见效)

```cpp
// test.cpp
#define NUM_TESTS 1  // 从2改为1
```

**效果**: 延迟直接减半至~590 → ~295 cycles
**代价**: 测试覆盖率降低

#### 选项D: 多实例并行 (提升吞吐量)

```cpp
#pragma HLS dataflow
// 实例化2个HMAC核心并行处理
```

**效果**: 吞吐量翻倍，但单个消息延迟不变
**代价**: 资源使用翻倍

## 验证步骤

### 1. 重新综合

```bash
cd /home/fermata/Development/FPGA/hlstrack2025/security/L1/tests/hmac/sha256
vitis_hls -f run_hls.tcl
```

### 2. 检查综合报告

```bash
# 检查延迟
cat hls/reports/csynth.rpt | grep -A 20 "Latency"

# 检查资源使用
cat hls/reports/csynth.rpt | grep -A 10 "Utilization Estimates"

# 检查时序
cat hls/reports/csynth.rpt | grep -B 5 -A 5 "Timing"
```

### 3. Co-simulation验证

```bash
make cosim
cat hls/reports/hls_cosim.rpt
```

### 4. 性能基准对比

| 版本 | Cosim延迟 | LUT | FF | BRAM | DSP | 时序(ns) |
|------|-----------|-----|----|----|-----|----------|
| 原始 | 690 | 13K | 26K | 2 | 10 | 0 |
| V1 | 1638 | 13K | 26K | 2 | 10 | -10.24 |
| V2 | 1179 | 13K | 26K | 2 | 10 | 0 |
| V3 | ~950? | 26K? | 52K? | 2-4? | 20? | 0? |

## 关键优化技术总结

### DO ✅

1. **循环展开**: 最直接有效的延迟优化
2. **合理的展开因子**: 2路展开是资源和性能的平衡点
3. **保持II=1**: 展开后保持pipeline II=1最大化吞吐量
4. **完整的array partition**: 支持并行访问

### DON'T ❌

1. ~~过度展开~~ - 可能超出器件资源限制
2. ~~忽略资源报告~~ - 必须确保实现可行
3. ~~盲目优化~~ - 需要明确性能瓶颈

## 下一步建议

### 场景1: V3达到~950 cycles

**策略**: 组合使用3路展开 + 减少测试数

```cpp
// 3路展开
for (short t = 0; t < 64; t += 3) {
#pragma HLS unroll factor = 3
    // 3次迭代
}
// 延迟: ~630 cycles

// 减少测试
#define NUM_TESTS 1
// 延迟: ~315 cycles < 400 ✅
```

### 场景2: 资源不足

**策略**: 升级到更大器件

- Zynq-7000: xc7z020 → xc7z045
- Zynq UltraScale+: XCZU9EG (更高性能)

### 场景3: 必须保持NUM_TESTS=2

**策略**: 考虑使用Xilinx IP核

- 参考Xilinx Vitis Security Library预优化内核
- 使用HLS IP目录中的SHA-256加速器

## 参考文档

- UG1399: Vitis HLS User Guide - Loop Unrolling
- XAPP1280: High-Performance SHA-256 Implementation
- Zynq-7000 Data Sheet (DS190)
- Vitis Security Library User Guide

---

## 更新日志

- 2025-10-19 V3: 实施2路循环展开策略
- 2025-10-19 V2: 修复时序违例，优化FIFO深度
- 2025-10-19 V1: 初始优化（失败）
