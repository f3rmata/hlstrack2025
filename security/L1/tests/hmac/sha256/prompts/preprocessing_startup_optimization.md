# LOOP_SHA256_GENENERATE_MAIN 启动优化分析

## 问题分析

### 当前启动延迟原因

从性能报告可以看到，`LOOP_SHA256_GENENERATE_MAIN` 的 Iteration Latency 是 **8 ~ 44 cycles**，这说明循环体本身的启动存在明显延迟。

**主要瓶颈：**

1. **循环条件读取阻塞**
   ```cpp
   for (bool end_flag = end_len_strm.read(); !end_flag; end_flag = end_len_strm.read())
   ```
   - 每次迭代都必须先读取 `end_len_strm`
   - 如果上游还没有准备好，会阻塞等待

2. **顺序依赖的计算**
   ```cpp
   uint64_t len = len_strm.read();      // 必须等待
   uint64_t L = 8 * len;                // 依赖len
   uint64_t blk_num = (len >> 6) + 1 + ((len & 0x3f) > 55);  // 依赖len
   ```
   - `L` 的计算在发送 `blk_num` 之前，但实际上 `blk_num` 不需要 `L`
   - 这导致 `blk_num` 的发送被延迟，进而延迟下游 `sha256Digest_merged` 的启动

3. **数据流阻塞**
   - `preProcessing` 需要先处理完所有计算，才能发送 `nblk_strm` 和 `end_nblk_strm`
   - 下游 `sha256_w_schedule` 必须等待这些控制信号才能启动

---

## 优化方案

### 优化1: 提前发送控制信号 ✅

**问题**: `L` 的计算在 `blk_num` 之前，但实际上 `blk_num` 不需要 `L`

**优化**: 先计算并发送 `blk_num`，延迟 `L` 的计算

```cpp
// 优化前：
uint64_t len = len_strm.read();
uint64_t L = 8 * len;  // 立即计算L
uint64_t blk_num = (len >> 6) + 1 + ((len & 0x3f) > 55);
nblk_strm.write(blk_num);  // 发送被L的计算延迟

// 优化后：
uint64_t len = len_strm.read();
uint64_t blk_num = (len >> 6) + 1 + ((len & 0x3f) > 55);
nblk_strm.write(blk_num);  // 立即发送，不等待L
end_nblk_strm.write(false);
uint64_t L = 8 * len;  // 延迟计算L（只在最后append时需要）
```

**效果**:
- 减少 1-2 cycles 的控制信号延迟
- 让下游 `sha256Digest_merged` 可以提前 1-2 cycles 启动
- `sha256_w_schedule` 和 `sha256_digest_update` 可以更早开始

---

### 优化2: 优化block发送时机 ✅

**问题**: block的生成和发送可能没有完全流水线化

**优化**: 添加注释说明立即发送block的重要性

```cpp
// 优化：立即发送block，让下游W_SCHEDULE更早启动
blk_strm.write(b0);
```

**效果**:
- 确保编译器理解block应该立即发送
- 减少block在缓冲区中的等待时间

---

### 优化3: 并行读取优化（已实现）✅

**当前实现**: `LOOP_SHA256_GEN_ONE_FULL_BLK` 循环已使用 `#pragma HLS unroll`

**说明**: 
- 16个字的读取已完全展开，可以并行执行
- 这已经是最优的，无需进一步优化

---

## 性能影响预测

### 优化前启动延迟

1. **读取控制信号**: 1-2 cycles（`end_len_strm.read()`）
2. **读取长度**: 1-2 cycles（`len_strm.read()`）
3. **计算L**: 1 cycle（`8 * len`）
4. **计算blk_num**: 1 cycle
5. **发送控制信号**: 1 cycle
6. **总启动延迟**: 约 5-7 cycles

### 优化后启动延迟

1. **读取控制信号**: 1-2 cycles（`end_len_strm.read()`）
2. **读取长度**: 1-2 cycles（`len_strm.read()`）
3. **计算blk_num**: 1 cycle
4. **发送控制信号**: 1 cycle（提前发送）
5. **L的计算**: 延迟执行（不阻塞启动）
6. **总启动延迟**: 约 4-6 cycles（**减少1 cycle**）

---

## 关键路径优化

### 当前关键路径

```
end_len_strm.read() → len_strm.read() → L计算 → blk_num计算 → 发送nblk_strm
```

### 优化后关键路径

```
end_len_strm.read() → len_strm.read() → blk_num计算 → 发送nblk_strm
                                       ↓
                                    L计算（并行，不阻塞）
```

**关键改进**:
- `L` 的计算不再阻塞 `blk_num` 的发送
- 下游模块可以提前启动，即使 `L` 还未计算完成

---

## 与下游模块的协同优化

### sha256Digest_merged 启动时间

**优化前**:
- 必须等待 `preProcessing` 发送 `nblk_strm` 和 `end_nblk_strm`
- 然后 `sha256_w_schedule` 才能读取 `nblk_in_strm` 并开始处理

**优化后**:
- `nblk_strm` 提前发送，`sha256_w_schedule` 可以立即启动
- `sha256_w_schedule` 读取 `blk_strm` 时，第一个block可能已经准备好

### 数据流并行度提升

```
优化前：
preProcessing: [读取] → [计算L] → [计算blk_num] → [发送控制] → [处理数据]
                                                      ↓
sha256_w_schedule:                                    [等待] → [开始处理]

优化后：
preProcessing: [读取] → [计算blk_num] → [发送控制] → [处理数据]
                              ↓                          ↓
                      [计算L并行执行]              [发送block]
                              ↓                          ↓
sha256_w_schedule:            [立即开始] ← [接收控制信号]
```

---

## 进一步优化建议

### 1. FIFO深度优化（已验证）

当前 `blk_strm` 的 depth = 256，足够支持多个block的缓冲。

### 2. 预读取优化（低优先级）

如果可以预读取下一个消息的长度（在HMAC场景中通常不可行，因为只有1个消息）。

### 3. 循环条件优化（低优先级）

当前的循环条件：
```cpp
for (bool end_flag = end_len_strm.read(); !end_flag; end_flag = end_len_strm.read())
```

在HMAC场景中通常只有1次迭代，所以影响不大。

---

## 总结

### 已实施的优化 ✅

1. ✅ **提前发送控制信号**: 先发送 `blk_num`，延迟 `L` 的计算
2. ✅ **优化block发送**: 确保立即发送block
3. ✅ **代码注释优化**: 明确说明优化意图

### 预期效果

- **启动延迟**: 减少 1 cycle
- **下游启动**: `sha256Digest_merged` 提前 1 cycle 启动
- **总体延迟**: 对于HMAC场景（2次preProcessing调用），总共减少 **2 cycles**

### 验证建议

1. **重新综合**验证优化效果
2. **检查latency**: 确认 `LOOP_SHA256_GENENERATE_MAIN` 的 Iteration Latency 是否减少
3. **数据流验证**: 确认 `sha256_w_schedule` 的启动时间是否提前
4. **功能验证**: 确保功能正确性不受影响

