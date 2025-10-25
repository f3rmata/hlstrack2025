# LZ4 FPGA 优化路线图

## 目标
基于《High Throughput and Low Latency LZ4 Compressor on FPGA》论文，在保证**编译正确、时序通过**的前提下，优化当前 Vitis HLS 的 LZ4 压缩器实现。

## 竞赛背景
- **目标平台**：Zynq-7000 (xc7z020-clg484-1)
- **时钟频率**：15 ns（66.7 MHz）
- **时钟不确定性**：10%（固定）
- **评分指标**：Execution Time = Estimated Clock Period × Cosim Latency (max)
- **时序约束**：Slack = Target × 0.9 - Estimated（Slack > 0 时无扣分）

## 当前实现分析

### 现有架构（lz_compress.hpp）
```
┌─────────────────────────────────────────────────────────────┐
│ 当前 lzCompress 流程（串行优先级匹配）                        │
├─────────────────────────────────────────────────────────────┤
│ 1. 输入：以 8-bit 字节流逐个输入                              │
│ 2. 滑动窗口：维护 MATCH_LEN 大小的窗口（current_window）    │
│ 3. 哈希计算：单一哈希函数（取决于 MIN_MATCH）               │
│ 4. 字典查询：哈希表，MATCH_LEVEL 级联条目（多端口 BRAM）   │
│ 5. 匹配搜索：顺序遍历 MATCH_LEVEL 个候选，选最优的一个      │
│ 6. 输出：每周期输出 1 个 (literal, length, offset) 三元组   │
└─────────────────────────────────────────────────────────────┘

主要特点：
- ✅ 功能正确、久经验证
- ✅ 时钟周期较低（II=1）
- ❌ 串行匹配决策导致关键路径长
- ❌ Latency 较高（典型 3000+ cycles）
- ❌ 无流水线间隔优化
```

### 论文架构核心创新
```
┌─────────────────────────────────────────────────────────────┐
│ 论文中的流水线化并行设计                                      │
├─────────────────────────────────────────────────────────────┤
│ 1. Input Buffer (16KB)
│    └─ 128-bit 宽读取端口（每周期读 16 字节）
│
│ 2. Match Search Unit (MSU) - 8路并行
│    └─ 为每个字节位置生成匹配候选（生成式流水线）
│    └─ 打破顺序依赖性（不跳过）
│    └─ 输出：候选流 (current_addr, match_addr)
│
│ 3. FIFO1 (深度 64)
│    └─ 解耦 MSU 和 MLF
│
│ 4. Match Length Finder (MLF) - 预测执行
│    └─ 预测匹配长度 ≤ 16 字节
│    └─ 输出：验证后的 (length, offset)
│
│ 5. FIFO2 (深度 64)
│    └─ 解耦 MLF 和编码器
│
│ 6. Output Encoder - LZ4 格式编码
│    └─ 生成 LZ4 兼容的字节流
└─────────────────────────────────────────────────────────────┘

关键优势：
- 生成式流水线：无顺序依赖
- 低延迟：单核、短路径
- 高吞吐：8 路并行搜索 + 预测执行
- 资源高效：相比 Xilinx 多核方案，3.6 倍吞吐 + 1/18 资源
```

## 分阶段优化策略

### 第 1 阶段：保守优化（本周期）
**目标**：在当前框架基础上，通过 pragma 和算法调整提升性能，确保编译和时序通过。

#### 1.1 关键路径分析和优化
- ❌ **当前瓶颈**：
  - 哈希冲突的多级比较（MATCH_LEVEL 个候选的顺序循环）
  - 字典更新与查询的数据依赖
  - 输出打包的复杂逻辑

- ✅ **优化方案**：
  1. **并行匹配验证**：
     - 使用 `#pragma HLS UNROLL FACTOR=4` 对多级候选比较进行部分展开
     - 并行计算多个候选的匹配长度
     - 通过 mux 树选择最优的

  2. **打破字典依赖**：
     - 将字典分为多个 bank（dual-port BRAM）
     - 使用 `#pragma HLS ARRAY_PARTITION variable=dict cyclic factor=2`
     - 允许并行读写

  3. **流水线化输出编码**：
     - 分离 literal 打包和 (length, offset) 编码
     - 提前计算 offset 和 length，减少关键路径

#### 1.2 Pragma 优化清单
```cpp
// 在 lz_compress 顶部添加
#pragma HLS PIPELINE II=1
#pragma HLS RESOURCE variable=dict core=RAM_T2P_BRAM impl=BRAM

// 在字典比较循环添加
#pragma HLS UNROLL FACTOR=3  // 并行 3 个候选比较

// 在字典初始化添加
#pragma HLS UNROLL FACTOR=4

// 在匹配长度计算添加
#pragma HLS UNROLL FACTOR=2
```

#### 1.3 验证清单
- [ ] csim 通过（功能正确）
- [ ] 预期 Estimated Clock Period ≤ 13.0 ns（Slack > 0）
- [ ] 预期 Latency 不增加（或轻微增加）

---

### 第 2 阶段：架构演进（可选，技术难度高）
**目标**：引入论文的核心创新（生成式流水线 + 预测执行），实现显著性能提升。

#### 2.1 新增模块设计
```
1. MatchCandidateGenerator (MCG)
   - 输入：InputBuffer 的当前位置
   - 输出：所有匹配候选流（生成式）
   - 关键：不跳过任何位置

2. PredictiveMLF
   - 输入：候选流
   - 预测执行路径：匹配长度 ≤ 16 字节
   - 失败恢复：发出扩展读请求

3. FIFO 缓冲
   - 在关键节点插入 FIFO（64 深度）
   - 允许上下游独立运行
```

#### 2.2 实现复杂性评估
- ❌ **难度高**：
  - 需要重写核心算法逻辑
  - 需要引入新的接口（FIFO、handshake）
  - 需要验证新的控制流逻辑
  - 时间成本高

- ✅ **收益**：
  - Latency 预期降低 30-50%
  - Throughput 提升 2-3 倍
  - 时序安全性更高

---

## 推荐路线

### 立即执行（本周期）
**采用第 1 阶段保守优化**
- 风险低，确定可通过编译和时序
- 预期能获得 10-15% 的性能提升
- 足以提升竞赛得分

### 可选跟进（后续）
**在第 1 阶段验证后，考虑第 2 阶段架构演进**
- 如果第 1 阶段成果显著，投入第 2 阶段
- 预期获得 30-50% 的大幅提升
- 需要额外的测试和验证时间

---

## 文件修改计划

### 涉及文件
1. `/home/vivado/vitis/hlstrack2025-43967/data_compression/L1/include/hw/lz_compress.hpp`
   - 在 `lzCompress` 核心循环添加 pragma
   - 优化字典访问

2. `/home/vivado/vitis/hlstrack2025-43967/data_compression/L1/include/hw/lz_optional.hpp`
   - 相关支持函数优化

3. `/home/vivado/vitis/hlstrack2025-43967/data_compression/L1/tests/lz4_compress/hls_config.cfg`
   - 可选：调整时钟周期（如需要）

### 不涉及修改
- ✅ 测试文件（lz4_compress_test.cpp）
- ✅ 算法功能逻辑（输出必须与原始实现完全一致）
- ✅ 数据结构（输入/输出格式）

---

## 预期成果

### 第 1 阶段目标
| 指标 | 基准 | 优化后 | 说明 |
|-----|-----|--------|------|
| Estimated Clock | 13.220 ns | ≤ 13.0 ns | Slack > 0，时序安全 |
| Latency | 3390 cycles | 3200-3300 cycles | 轻微改进，主要是时钟周期优化 |
| Execution Time | 44815.8 ns | 41600-42900 ns | 综合提升 5-7% |
| 资源（LUT/FF） | 基线 | -5~-10% | 通过优化减少逻辑 |

### 第 2 阶段预期（仅参考）
| 指标 | 基准 | 优化后 | 说明 |
|-----|-----|--------|------|
| Latency | 3390 cycles | 1700-2000 cycles | 50% 降低 |
| Execution Time | 44815.8 ns | 22000-26000 ns | 40-50% 降低 |
| Throughput | 1 block/iter | 2-3 blocks/iter | 生成式流水线 |

---

## 执行步骤

1. **第 1 步**：分析当前代码，识别关键路径 ✓
2. **第 2 步**：应用保守优化（pragma + 算法调整）
3. **第 3 步**：编译验证（csim）
4. **第 4 步**：时序验证（csynth）
5. **第 5 步**：功能验证（cosim）
6. **第 6 步**：生成报告，提交评分

---

## 附注

本路线图基于以下假设：
- Vitis HLS 2024.2 编译器足够成熟，能够优化复杂的 pragma
- xc7z020 有足够的 BRAM 资源支持字典存储
- 15 ns 时钟周期是合理的目标（相比论文的 6.4 ns）

下一步：确认是否按第 1 阶段执行优化。

