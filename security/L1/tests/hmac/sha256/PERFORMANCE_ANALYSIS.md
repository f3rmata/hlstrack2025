# HMAC SHA-256 性能分析报告

## 📊 当前性能指标

### 时序信息

- **Target Clock Period**: 15.00 ns (66.67 MHz)
- **Estimated Clock Period**: 12.882 ns (77.63 MHz)
- **Clock Uncertainty**: 1.50 ns (10%)
- **Slack**: +0.618 ns ✓ **时序满足**

### 延迟信息

- **CoSim Latency**: 809 cycles
- **执行时间 (T_exec)**: **10,421.538 ns = 10.42 μs**

### 计算公式

```
T_exec = Estimated_Clock_Period × Cosim_Latency
       = 12.882 ns × 809 cycles
       = 10,421.538 ns
```

### 资源利用率 (xc7z020)

| 资源类型 | 使用量 | 可用量 | 利用率 |
|---------|--------|--------|--------|
| BRAM_18K | 2 | 280 | 0.7% |
| DSP | 0 | 220 | 0% |
| FF | 15,159 | 106,400 | 14.2% |
| LUT | 12,835 | 53,200 | 24.1% |

**资源评估**: ✓ 资源充足，有大量优化空间

---

## 🎯 优化空间分析

### 1. 频率优化潜力

**当前瓶颈**: 关键路径 12.882 ns

由于当前 Estimated = 12.882 ns，直接提高频率到 <12.882 ns 无法满足时序。

**建议策略**:

1. **先优化关键路径** → 降低 Estimated Clock Period
2. **再提高频率** → 降低 Target Clock Period

**潜在收益计算** (假设延迟不变):

- 如果能将 Estimated 降到 10 ns: T_exec = 10 × 809 = 8,090 ns (**加速 1.29x**)
- 如果能将 Estimated 降到 8 ns: T_exec = 8 × 809 = 6,472 ns (**加速 1.61x**)
- 如果能将 Estimated 降到 6 ns: T_exec = 6 × 809 = 4,854 ns (**加速 2.15x**)

### 2. 延迟优化潜力

**当前延迟**: 809 cycles

**理论最小延迟分析**:

- HMAC-SHA256 算法需要两次 SHA-256 计算
- 每次 SHA-256 对于 64 字节输入需要处理 1 个block (512 bits)
- SHA-256 核心迭代：64 轮 × 2 次 ≈ 128 轮
- 加上 key padding, message padding 等开销

**保守估计**:

- 如果完全流水化，理论最小延迟可能在 **300-400 cycles**
- **潜在优化空间**: 约 **2x** 加速

### 3. 综合优化潜力

如果同时优化频率和延迟:

- **理想目标**: Estimated = 6 ns, Latency = 400 cycles
- **T_exec = 2,400 ns** (加速 **4.3x**)
- **执行时间**: 2.4 μs

---

## 🔍 性能瓶颈分析

根据 `csynth_design_size.rpt` 的模块分解:

### 主要模块及其复杂度

| 模块 | 指令数 (HW Transforms) | 占比 | 优先级 |
|------|----------------------|------|--------|
| preProcessing | 939 | 27.3% | ⭐⭐⭐ 高 |
| sha256Digest | 252 | 7.3% | ⭐⭐ 中 |
| generateMsgSchedule | 233 | 6.8% | ⭐⭐ 中 |
| kpad | 230 | 6.7% | ⭐ 低 |
| mergeKipad | 69 | 2.0% | ⭐ 低 |
| mergeKopad | 54 | 1.6% | ⭐ 低 |

**关键发现**:

1. **preProcessing** 占据最大比例，是主要优化目标
2. 两次 hash 调用 (msgHash + resHash) 共同占据约 87% 的逻辑
3. Dataflow 已启用，但各子模块内部可能有优化空间

---

## 💡 具体优化建议

### 优先级 1: 优化 preProcessing 模块

**位置**: `security/L1/include/xf_security/sha224_256.hpp:82`

**可能的优化点**:

```cpp
// 检查以下优化机会:
1. 循环是否完全流水化? #pragma HLS PIPELINE II=1
2. 数组访问是否有依赖? #pragma HLS ARRAY_PARTITION
3. 是否有可以并行的操作?
```

### 优先级 2: 优化 SHA-256 核心迭代

**位置**: `sha256Digest` 和 `sha256_iter`

**策略**:

```cpp
// 64轮迭代展开或流水化
#pragma HLS PIPELINE II=1  // 确保每轮1个cycle
#pragma HLS UNROLL factor=2 // 或部分展开
```

### 优先级 3: 优化 Message Schedule 生成

**位置**: `generateMsgSchedule`

**策略**:

```cpp
// W数组可能需要分区
#pragma HLS ARRAY_PARTITION variable=W complete
#pragma HLS PIPELINE II=1
```

### 优先级 4: 降低频率目标进行探索

**方法**: 修改 `run_hls.tcl`

```tcl
# 尝试不同的时钟周期
set CLKP 13  # 先从略高于 Estimated 开始
# 如果时序满足，逐步降低:
# 12 → 10 → 8 → 6
```

---

## 📈 建议的优化流程

### Step 1: Baseline 测量

✓ 当前已完成

- T_exec = 10,421.538 ns
- Latency = 809 cycles
- Estimated = 12.882 ns

### Step 2: 代码优化（保持频率）

1. 检查并添加 PIPELINE pragmas
2. 检查并优化 ARRAY_PARTITION
3. 检查 DATAFLOW 边界优化
4. **目标**: 将 Latency 降到 ~400-500 cycles

### Step 3: 频率扫描（基于优化后代码）

1. 创建频率扫描脚本
2. 测试 15, 13, 10, 8, 6, 5 ns
3. 绘制 Latency vs Frequency 曲线
4. **目标**: 找到 T_exec 最小的配置点

### Step 4: 综合评估

1. 计算最终 T_exec
2. 验证时序 Slack
3. 检查资源利用率
4. 确认 CoSim 通过

---

## 📝 评分预估

### 当前状态

- **T_student**: 10,421.538 ns
- **时序扣分**: 0 分 (Slack > 0)
- **资源扣分**: 0 分 (利用率 < 80%)

### 评分公式

```
Score = 100 × (T_baseline - T_student) / (T_baseline - T_best) - 时序扣分
```

**需要的数据**:

- `T_baseline`: 官方未优化版本的执行时间 (需要获取)
- `T_best`: 所有提交中的最优时间 (竞赛后期才知道)

### 预估得分范围

假设:

- T_baseline ≈ 15,000 ns (粗估)
- T_best ≈ 3,000 ns (顶尖优化)

**当前得分估算**:

```
Score ≈ 100 × (15000 - 10421.5) / (15000 - 3000)
      ≈ 100 × 4578.5 / 12000
      ≈ 38.2 分
```

**优化后得分估算** (目标 T_student = 3,000 ns):

```
Score ≈ 100 × (15000 - 3000) / (15000 - 3000)
      ≈ 100 分
```

---

## 🛠️ 下一步行动清单

- [ ] 1. 读取源代码 `xf_security/sha224_256.hpp` 和 `xf_security/hmac.hpp`
- [ ] 2. 定位 preProcessing 函数，分析循环结构
- [ ] 3. 添加/优化 PIPELINE 和 ARRAY_PARTITION pragmas
- [ ] 4. 重新综合并对比 Latency
- [ ] 5. 创建频率扫描脚本自动化测试
- [ ] 6. 分析关键路径 (查看 Bind Op Report)
- [ ] 7. 迭代优化直到达到目标性能

---

## 📚 参考资源

- HLS 优化指南: [Vitis HLS User Guide (UG1399)](https://docs.amd.com/r/en-US/ug1399-vitis-hls)
- 关键章节:
  - Chapter 3: Optimizing HLS Code
  - PIPELINE Pragma
  - DATAFLOW Optimization
  - ARRAY_PARTITION
  
---

**报告生成时间**: 2025-10-21
**当前版本**: Baseline (未优化)
**下次更新**: 完成代码优化后
