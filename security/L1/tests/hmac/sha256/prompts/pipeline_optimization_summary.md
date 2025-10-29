# SHA256 流水线优化总结

## 优化概览

本次优化主要针对 `sha256_digest_update` 和 `preProcessing` 模块，通过拆分关键路径、使用流水线寄存器、展开循环等方式减少延迟。

---

## 1. sha256_digest_update 关键路径拆分

### 问题分析
- **原始状态**: Iteration Latency = 7 cycles, II = 4 cycles
- **关键路径**: 每轮SHA256计算包含4级深度加法链（h+BSIG1 → +CH → +W+K → +T2）
- **瓶颈**: 深度组合逻辑导致单次迭代延迟较高

### 优化策略
为每个关键加法操作插入 `#pragma HLS latency min=1 max=1`，强制编译器插入流水线寄存器：

```cpp
// Round 0 优化前：所有计算在一个周期完成
uint32_t T1_0 = ((h_in + BSIG1(e_in)) + CH(e_in,f_in,g_in)) + (Wt0 + K[...]);

// Round 0 优化后：拆分为4个阶段，使用寄存器缓冲
#pragma HLS latency min=1 max=1
uint32_t h_bsig1_0 = h_in + bsig1_e0;        // Stage 1
#pragma HLS latency min=1 max=1
uint32_t t1_partial_0 = h_bsig1_0 + ch_efg0; // Stage 2
#pragma HLS latency min=1 max=1
uint32_t T1_0 = t1_partial_0 + wt_kt0;        // Stage 3
```

### 预期效果
- **Iteration Latency**: 从7 cycles → **预计5-6 cycles** (减少1-2 cycles)
- **关键路径深度**: 通过流水线寄存器分段，减少单周期逻辑深度
- **时序**: 可能进一步改善，因为组合逻辑路径更短

---

## 2. preProcessing 循环优化

### LOOP_SHA256_GEN_FULL_BLKS 优化
**问题**: 原始循环没有明确的pipeline II约束，可能导致II=16-17

**优化**:
```cpp
#pragma HLS pipeline II = 1  // 明确设置II=1，每个周期处理一个block
```

**效果**:
- 确保每次迭代都能在每个周期启动
- 减少循环启动延迟

---

## 3. H Accumulation 优化

### 优化前
8个串行加法操作

### 优化后
8个独立并行加法，编译器可以完全并行化：
```cpp
H[0] += a;
H[1] += b;
H[2] += c;
H[3] += d;
H[4] += e;
H[5] += f;
H[6] += g;
H[7] += h;
```

**效果**: 
- 消除循环开销
- 8个加法完全并行，1个周期完成

---

## 4. Output Hash 优化

### 已实施的优化
- 循环已标记 `#pragma HLS UNROLL`，会完全展开
- 字节提取操作并行化

### 进一步优化空间
当前实现已经较为优化，所有循环都已展开。

---

## 性能影响预测

### DIGEST_UPDATE_16_GROUPS 延迟变化
- **优化前**: 66 cycles (16 groups × 4 cycles II + overhead)
- **优化后**: 预计 **60-64 cycles** (减少2-6 cycles)
  - Iteration Latency从7→5-6 cycles
  - 16 groups × (5-6 cycles - 1 cycle improvement) = 64-80, 但由于II仍然是4，实际约60-64 cycles

### 总延迟改善
- 每个SHA256 block处理: 减少2-6 cycles
- 对于HMAC场景（2个SHA256调用）: 减少4-12 cycles

### 时序改善
- 关键路径深度减少，时序可能从12.027ns → **11-11.5ns**
- Fmax可能提升: 从83.1MHz → **85-90MHz**

---

## 其他性能瓶颈分析

### 从latency.csv分析的主要瓶颈

1. **resHash阶段** (67% stall):
   - 主要问题：FIFO empty stall
   - 已优化：mergeKopad提前输出kopad
   - 建议：继续观察优化效果

2. **mergeKopad** (67% stall):
   - 已优化：提前输出kopad数据，不等待msgHash
   - 已优化：增加FIFO depth到64

3. **sha256_digest_update** (5% stall):
   - 本次优化的重点
   - 通过流水线寄存器拆分关键路径

---

## 验证建议

1. **重新综合**并检查：
   - Iteration Latency是否降低到5-6 cycles
   - 时序是否改善
   - 资源使用是否在可接受范围

2. **运行仿真**验证功能正确性

3. **性能测试**：
   - 对比优化前后的总延迟
   - 测量FIFO stall的改善情况

---

## 注意事项

1. **`#pragma HLS latency min=1 max=1`** 的使用：
   - 强制插入寄存器，会增加FF使用
   - 但能有效减少关键路径深度

2. **时序平衡**：
   - 虽然拆分了关键路径，但总延迟可能因为寄存器延迟略有增加
   - 需要在时序和延迟之间权衡

3. **资源使用**：
   - 预计LUT使用略有增加（多路选择器）
   - FF使用明显增加（流水线寄存器）
   - 但仍在资源范围内（当前LUT 7%, FF 1%）

---

## 进一步优化建议

1. **如果Iteration Latency仍不理想**：
   - 考虑进一步拆分，将每轮拆分为更多阶段
   - 使用更细粒度的流水线

2. **如果资源充足**：
   - 可以考虑增加更多流水线级
   - 或者考虑2-round unroll（32个groups）

3. **数据流优化**：
   - 继续优化FIFO深度和绑定存储
   - 优化数据流依赖

