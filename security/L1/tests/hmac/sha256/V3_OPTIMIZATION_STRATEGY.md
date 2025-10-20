# V3优化策略：科学优化法

## 📊 基于失败分析的修正策略

### **核心原则**

基于V2失败分析，V3采用以下科学原则：

1. ✅ **保持Pipeline II=1**：对于大循环（>20次迭代），维持流水线架构
2. ✅ **适度Unroll**：仅对小循环（<10次迭代）使用部分展开
3. ✅ **强制Inline**：小函数必须inline以便编译器优化调用循环
4. ✅ **合理约束**：给予足够的latency余量，避免过度约束

---

## 🔧 V3具体优化点

### **1. generateMsgSchedule() - 消息调度函数**

#### **修改点1：LOOP_SHA256_PREPARE_WT16 (16次迭代)**

```cpp
// V1版本：仅pipeline
#pragma HLS pipeline II = 1

// V3优化：pipeline + 部分展开（factor=2）
#pragma HLS pipeline II = 1
#pragma HLS unroll factor = 2
```

**理由**：16次迭代的循环可以承受factor=2的适度展开，在保持流水线的同时略微减少延迟

#### **修改点2：LOOP_SHA256_PREPARE_WT64 (64次迭代)**

```cpp
// V1版本：pipeline II=1 + 内部15次完全展开
#pragma HLS pipeline II = 1
for (unsigned char j = 0; j < 15; ++j) {
#pragma HLS UNROLL
    W[j] = W[j + 1];
}

// V3优化：维持原样（不做大循环完全展开）
#pragma HLS pipeline II = 1  // 保持流水线
```

**理由**：64次大循环必须保持pipeline II=1架构，完全展开会导致timing灾难（V2失败教训）

---

### **2. sha256_iter() - SHA256单次迭代函数**

```cpp
// V1版本：仅inline
#pragma HLS inline

// V3优化：inline + latency约束
#pragma HLS inline
#pragma HLS latency min = 0 max = 2
```

**理由**：

- **必须inline**：允许外层循环优化（V2的`inline off`错误）
- **latency max=2**：给予合理约束，控制单次迭代延迟在2个周期内

---

### **3. sha256Digest() - 64轮哈希计算**

```cpp
// V1版本：latency max=32
#pragma HLS latency max = 32

// V3优化：收紧约束至30
#pragma HLS latency max = 30
```

**理由**：从32收紧至30，适度压缩整体延迟，但仍保持合理余量

---

### **4. preProcessing() - 消息预处理**

```cpp
// V1版本：LOOP_SHA256_GEN_FULL_BLKS
#pragma HLS pipeline II = 8

// V3优化：降低II至6
#pragma HLS pipeline II = 6
```

**理由**：从II=8降至6，提高消息预处理的吞吐量，适度改进pipeline效率

---

## ⚠️ **NOT优化的地方**

### **不修改以下内容（保持V1成功配置）：**

1. ✅ **LOOP_SHA256_UPDATE_64_ROUNDS**：保持`pipeline II=1`（64轮主循环）
2. ✅ **sha256_iter()的inline**：必须inline（V2的inline off错误）
3. ✅ **FIFO深度**：保持V1的64深度+SRL实现
4. ✅ **Array Partition**：保持complete partition

---

## 📈 V3预期效果

### **优化预期：**

- 基线：V1 = 695 cycles
- 目标：V3 = 600-650 cycles（~10%改进）

### **改进机制：**

1. **WT16部分展开**：16次循环 × factor=2 → ~8-10周期改进
2. **sha256_iter latency约束**：64次迭代 × 每次少0.1周期 → ~6周期改进
3. **preProcessing II降低**：II 8→6 → 预处理阶段~20%吞吐提升
4. **sha256Digest约束收紧**：max 32→30 → 强制工具更激进优化

**总计预期改进：~30-50周期**

---

## ✅ V3优化验证流程

### **Step 1: C Synthesis**

```bash
cd /home/fermata/Development/FPGA/hlstrack2025/security/L1/tests/hmac/sha256
vitis_hls -f run_hls.tcl
```

### **Step 2: 检查Synthesis Report**

```bash
# 检查关键循环的II和Latency
grep -A5 "LOOP_SHA256" hls/hls/syn/report/csynth.rpt
```

**预期结果：**

- LOOP_SHA256_PREPARE_WT16: II=1, Latency ~8-10
- LOOP_SHA256_PREPARE_WT64: II=1, Latency ~64-68
- LOOP_SHA256_UPDATE_64_ROUNDS: II=1, Latency ~64-68
- LOOP_SHA256_GEN_FULL_BLKS: II=6

### **Step 3: Co-Simulation**

```bash
cd hls
vitis_hls -p hls -exec cosim_design -compiled_library_dir /opt/xilinx/vivado/2024.2/data/emulation/hw_em
```

**预期结果：**

- Latency应在600-650 cycles范围
- 功能正确（Pass）
- Timing满足3.33ns目标

---

## 🎯 V3 vs V2关键差异对比

| 优化点 | V2（失败） | V3（修正） | 原因 |
|--------|-----------|-----------|------|
| **WT64循环** | ❌ Complete Unroll | ✅ Pipeline II=1 | 64次完全展开 → timing灾难 |
| **sha256_iter** | ❌ inline off + pipeline | ✅ inline + latency constraint | inline off阻止循环优化 |
| **Latency约束** | ❌ max=16 | ✅ max=30 | 16太激进，无法实现 |
| **WT16循环** | ❌ Complete Unroll | ✅ Pipeline + unroll factor=2 | 适度展开vs完全展开 |
| **preProcessing II** | ❌ 未修改 | ✅ 8→6 | 适度改进吞吐 |

---

## 📝 总结

### **V3优化哲学：**
>
> **"温和改进 > 激进崩溃"**

- **科学方法**：基于V2失败根因分析的针对性改进
- **保守策略**：在V1成功基础上做适度优化
- **可验证性**：每个修改都有明确的性能预期和验证指标
- **可逆性**：如果V3失败，可以立即回滚到V1基线

### **关键教训：**

1. **Pipeline II=1 优于 Complete Unroll**（对大循环）
2. **inline是循环优化的前提**（V2的inline off错误）
3. **约束必须可实现**（V2的max=16不可能）
4. **增量改进 + 验证**（避免V2的批量失败）

---

## 🚀 下一步操作

1. ✅ 已应用V3优化至代码
2. ⏭️ 运行C Synthesis验证
3. ⏭️ 检查Synthesis Report
4. ⏭️ 运行Co-Simulation确认延迟改进

---

*Generated: V3 Optimization Strategy*
*Base: V1 (695 cycles) → Target: V3 (600-650 cycles)*
