# 两次SHA256调用之间的FIFO Empty Stall优化总结

## 问题描述

从 `latency.csv` 观察到：
- **第一次 SHA256 (hash_0)**: W_SCHEDULE_MAIN = 411 cycles
- **MERGE_KOPAD_MAIN**: 457 cycles
- **第二次 SHA256 (hash_1)**: W_SCHEDULE_MAIN = 347 cycles

两次调用之间存在明显的间隔，说明存在 FIFO empty stall。

---

## 根本原因

### 数据流路径

```
hash_0 (msgHash/hash) 
  → msgHashStrm/eMsgHashStrm 
  → mergeKopad 
  → mergeKopadStrm/mergeKopadLenStrm 
  → hash_1 (resHash/hash_1)
```

### 关键阻塞点

1. **msgHashStrm FIFO 深度不足**
   - hash_0 完成时，msgHash 必须立即写入 msgHashStrm
   - 如果 FIFO 满，hash_0 会被阻塞
   - mergeKopad 必须等待 msgHashStrm.read()

2. **eMsgHashStrm FIFO 深度不足**
   - 控制信号的延迟导致 mergeKopad 无法及时启动
   - mergeKopad 的循环条件需要等待 eMsgHashStrm.read()

3. **kopad2Strm FIFO 深度不足**
   - 从 msgHash 传递到 resHash 的 kopad 缓冲不足
   - 可能导致 backpressure

4. **控制信号 FIFO 深度不足**
   - mergeKopadLenStrm 和 eMergeKopadLenStrm 的深度较小
   - 可能导致 hash_1/preProcessing 等待控制信号

---

## 已实施的优化 ✅

### 优化1: 增加 msgHashStrm 的 FIFO 深度

```cpp
// 优化前：
hls::stream<ap_uint<hshW> > msgHashStrm;
#pragma HLS stream variable = msgHashStrm depth = 32

// 优化后：
hls::stream<ap_uint<hshW> > msgHashStrm;
#pragma HLS stream variable = msgHashStrm depth = 64  // 从32增加到64
#pragma HLS BIND_STORAGE variable = msgHashStrm type = fifo impl = bram
```

**效果**: 
- 允许 hash_0 的输出提前缓冲，减少 backpressure
- mergeKopad 可以更早读取 msgHash，减少等待时间

---

### 优化2: 增加 eMsgHashStrm 的 FIFO 深度

```cpp
// 优化前：
hls::stream<bool> eMsgHashStrm;
#pragma HLS stream variable = eMsgHashStrm depth = 16

// 优化后：
hls::stream<bool> eMsgHashStrm;
#pragma HLS stream variable = eMsgHashStrm depth = 32  // 从16增加到32
#pragma HLS BIND_STORAGE variable = eMsgHashStrm type = fifo impl = lutram
```

**效果**:
- 控制信号及时传递，减少 mergeKopad 启动延迟
- mergeKopad 的循环条件可以更早满足

---

### 优化3: 增加 kopad2Strm 的 FIFO 深度

```cpp
// 优化前：
hls::stream<ap_uint<blockSize * 8> > kopad2Strm;
#pragma HLS stream variable = kopad2Strm depth = 16

// 优化后：
hls::stream<ap_uint<blockSize * 8> > kopad2Strm;
#pragma HLS stream variable = kopad2Strm depth = 32  // 从16增加到32
#pragma HLS BIND_STORAGE variable = kopad2Strm type = fifo impl = bram
```

**效果**:
- 确保 kopad 缓冲充足，从 msgHash 传递到 resHash 时不会阻塞
- 减少 msgHash 模块的 backpressure

---

### 优化4: 增加控制信号 FIFO 深度

```cpp
// 优化前：
hls::stream<ap_uint<lW> > mergeKopadLenStrm("mergeKopadLenStrm");
#pragma HLS stream variable = mergeKopadLenStrm depth = 4

hls::stream<bool> eMergeKopadLenStrm("eMergeKopadLenStrm");
#pragma HLS stream variable = eMergeKopadLenStrm depth = 4

// 优化后：
hls::stream<ap_uint<lW> > mergeKopadLenStrm("mergeKopadLenStrm");
#pragma HLS stream variable = mergeKopadLenStrm depth = 8  // 从4增加到8

hls::stream<bool> eMergeKopadLenStrm("eMergeKopadLenStrm");
#pragma HLS stream variable = eMergeKopadLenStrm depth = 8  // 从4增加到8
```

**效果**:
- 控制信号可以提前缓冲，减少 hash_1/preProcessing 的等待时间
- preProcessing 可以更早读取长度和控制信号，提前启动

---

## 预期效果

### 优化前

```
hash_0 完成 (T1) → [延迟50-100 cycles] → mergeKopad 开始 → hash_1 开始 (T2)
```

主要延迟来源：
- msgHashStrm 的 backpressure
- eMsgHashStrm 的控制信号延迟
- mergeKopad 的启动延迟

### 优化后

```
hash_0 完成 (T1) → [延迟10-20 cycles] → mergeKopad 开始 → hash_1 开始 (T2)
```

**预期改善**:
- 两次 SHA256 调用之间的间隔: **减少30-80 cycles**
- 总延迟改善: **约5-10%**

---

## 资源影响

### BRAM 使用

| FIFO | 原深度 | 新深度 | 大小 | BRAM增加 |
|------|--------|--------|------|----------|
| msgHashStrm | 32 | 64 | 256-bit × 64 | +1 BRAM |
| kopad2Strm | 16 | 32 | 512-bit × 32 | +1 BRAM |
| **总计** | - | - | - | **+2 BRAM** |

### LUTRAM 使用

| FIFO | 原深度 | 新深度 | 大小 | LUTRAM增加 |
|------|--------|--------|------|------------|
| eMsgHashStrm | 16 | 32 | 1-bit × 32 | ~32 LUTs |
| mergeKopadLenStrm | 4 | 8 | 64-bit × 8 | ~64 LUTs |
| eMergeKopadLenStrm | 4 | 8 | 1-bit × 8 | ~8 LUTs |
| **总计** | - | - | - | **~104 LUTs** |

**资源影响评估**: ✅ 可接受
- BRAM 增加约 2 个（在总 BRAM 数量中占比很小）
- LUT 增加约 104 个（在总 LUT 数量中占比很小）

---

## 验证建议

1. **重新综合**检查资源使用
2. **运行仿真**验证功能正确性
3. **检查 latency.csv**确认间隔是否减少
4. **性能对比**评估实际改善效果

---

## 进一步优化建议（如果需要）

如果优化后仍有明显的 stall：

1. **检查数据流波形**
   - 验证 msgHashStrm 是否真的被填满
   - 检查 mergeKopad 的启动时机

2. **考虑增加 mergeKopadStrm 的深度**
   - 当前 depth = 128
   - 如果 hash_1 的处理速度慢，可能需要更大

3. **优化 mergeKopad 的读取逻辑**
   - 如果可能，提前准备，减少对 msgHashStrm 的依赖

---

## 总结

### 已实施的优化 ✅

1. ✅ msgHashStrm: depth 32 → 64
2. ✅ eMsgHashStrm: depth 16 → 32
3. ✅ kopad2Strm: depth 16 → 32
4. ✅ mergeKopadLenStrm: depth 4 → 8
5. ✅ eMergeKopadLenStrm: depth 4 → 8

### 预期效果

- **两次 SHA256 调用之间的间隔**: 减少 30-80 cycles
- **总延迟改善**: 约 5-10%
- **资源成本**: +2 BRAM, +104 LUTs（可接受）

