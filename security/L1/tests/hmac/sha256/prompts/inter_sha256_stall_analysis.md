# 两次SHA256调用之间的FIFO Empty Stall分析

## 问题现象

从 `latency.csv` 可以看到：
- **第一次 SHA256 (hash_0)**: W_SCHEDULE_MAIN = 411 cycles, DIGEST_UPDATE_MAIN = 412 cycles
- **第二次 SHA256 (hash_1)**: W_SCHEDULE_MAIN = 347 cycles, DIGEST_UPDATE_MAIN = 348 cycles

两次调用之间有明显的时间间隔，说明存在 FIFO empty stall。

---

## 数据流分析

### HMAC数据流路径

```
kpad → msgHash → resHash
       ↓          ↓
      hash_0    hash_1
      
msgHash流程:
1. mergeKipad: 合并 kipad + msg → mergeKipadStrm
2. hash (hash_0): SHA256(kipad || msg) → msgHashStrm

resHash流程:
1. mergeKopad: 合并 kopad + msgHash → mergeKopadStrm
2. hash_1: SHA256(kopad || msgHash) → hshStrm
```

### 关键阻塞点

#### 阻塞点1: mergeKopad 等待 msgHashStrm ✅ (已优化但可能不够)

```cpp
MERGE_KOPAD_MAIN:
    while (!eMsgHashStrm.read()) {  // 必须等待 eMsgHashStrm
        eMergeKopadLenStrm.write(false);
        mergeKopadLenStrm.write(...);
        
        // 已优化：先读取kopad并输出
        ap_uint<blockSize * 8> kopad = kopadStrm.read();
        
        // 循环1：输出kopad (16 words)
        SEND_KOPAD: for (int i = 0; i < 16; i++) {
            mergeKopadStrm.write(...);  // 可以先发送kopad
        }
        
        // 阻塞：必须等待msgHash完成
        ap_uint<hshW> msgHash = msgHashStrm.read();  // ⚠️ 这里会阻塞
        
        // 循环2：输出hash (8 words)
        SEND_HASH: for (int i = 0; i < 8; i++) {
            mergeKopadStrm.write(...);
        }
    }
```

**问题**: 
- 虽然可以先发送 kopad (16 words)，但后面的 msgHash (8 words) 必须等待
- hash_1 的 preProcessing 可以开始，但 W_SCHEDULE 需要完整的 block，而 block 的后8个字被阻塞

#### 阻塞点2: hash_1 的 W_SCHEDULE 等待完整 block

```cpp
// hash_1/preProcessing 发送 nblk_strm 和 end_nblk_strm
// hash_1/sha256_w_schedule 读取 nblk_strm
// 但 sha256_w_schedule 需要完整的 SHA256Block (16 words = 64 bytes)

// 当前 mergeKopad 只发送了 16 个 words (kopad)
// 还需要 8 个 words (msgHash) 才能组成完整的 block
// 这8个words被阻塞在 msgHashStrm.read()
```

#### 阻塞点3: 控制信号延迟

虽然 `eMergeKopadLenStrm` 和 `mergeKopadLenStrm` 可以提前发送，但：
- `preProcessing` 可以开始，发送 `nblk_strm`
- `sha256_w_schedule` 可以开始，但需要等待 `blk_strm` 数据
- `blk_strm` 需要等待 `mergeKopadStrm` 的完整数据

---

## 优化方案

### 方案1: 进一步提前 msgHash 的准备（如果可能）⚠️

**思路**: 如果可以在 msgHash 完成之前就开始准备，但这受限于算法逻辑，msgHash 必须完全计算完成。

**可行性**: ⚠️ 低 - msgHash 是完整的256-bit哈希，必须等待 hash_0 完成

---

### 方案2: 增加 FIFO 深度和优化数据流 ✅

**当前状态**:
```cpp
hls::stream<ap_uint<dataW> > mergeKopadStrm("mergeKopadStrm");
#pragma HLS stream variable = mergeKopadStrm depth = 128  // 当前已经是128
```

**优化**: 
- 检查 `msgHashStrm` 的深度
- 确保 `kopadStrm` (kopad2Strm) 的深度足够
- 优化控制信号的 FIFO 深度

---

### 方案3: 优化 mergeKopad 的读取顺序 ✅ (关键优化)

**问题**: 当前必须先读取 `eMsgHashStrm.read()` 才能开始循环，这会阻塞整个流程。

**优化思路**: 
1. 提前检查 kopad 是否准备好
2. 如果可能，并行读取 kopad 和 eMsgHashStrm

但实际问题是：必须等待 `msgHashStrm` 才能完成 mergeKopad。

---

### 方案4: 优化 hash_1 的内部流水线 ✅ (推荐)

**关键洞察**: 虽然 mergeKopad 需要等待 msgHash，但 hash_1 的内部可以优化：

1. **preProcessing**: 已经可以提前发送 `nblk_strm`（因为长度是固定的：blockSize + hshW/8）
2. **W_SCHEDULE**: 可以先准备，等待 block 数据
3. **DIGEST_UPDATE**: 在收到 nblk_strm 后可以初始化 H[8]，等待 W 值

**优化**: 确保所有控制信号都提前发送，减少数据到达后的启动延迟。

---

### 方案5: 检查 msgHashStrm 的 FIFO 配置 ⚠️

```cpp
hls::stream<ap_uint<hshW> > msgHashStrm;
#pragma HLS stream variable = msgHashStrm depth = 32
```

**问题**: depth=32 可能不够，导致 hash_0 的输出被阻塞，进而阻塞 mergeKopad。

**优化**: 增加 depth，或使用 BRAM（当前已经是 BRAM，但depth可能需要更大）

---

## 根本原因分析

### 时序分析

```
时间轴:
T0: hash_0 开始 (msgHash/hash)
T1: hash_0 完成，输出 msgHash (约 411 cycles)
T2: mergeKopad 收到 eMsgHashStrm=false
T3: mergeKopad 输出 kopad (16 words) - 可以提前
T4: mergeKopad 等待 msgHashStrm.read() - ⚠️ 阻塞点
T5: msgHashStrm 有数据，mergeKopad 读取
T6: mergeKopad 输出 msgHash (8 words)
T7: hash_1/preProcessing 收到完整数据，开始处理
T8: hash_1/W_SCHEDULE 开始 (约 T7 + 启动延迟)
```

**关键问题**: T4 处的阻塞 - mergeKopad 必须等待 msgHashStrm。

但实际上，hash_0 在 T1 已经完成并输出 msgHash，为什么还会有延迟？

可能的原因：
1. **msgHashStrm 的 FIFO 深度不够**，导致数据无法及时传输
2. **控制信号 eMsgHashStrm 的延迟**，导致 mergeKopad 无法及时启动
3. **mergeKopad 的循环条件读取延迟**

---

## 推荐优化方案

### 优先级1: 增加 msgHashStrm 和 eMsgHashStrm 的 FIFO 深度 ✅

```cpp
// 在 hmacDataflow 中
hls::stream<ap_uint<hshW> > msgHashStrm;
#pragma HLS stream variable = msgHashStrm depth = 64  // 从32增加到64
#pragma HLS BIND_STORAGE variable = msgHashStrm type = fifo impl = bram

hls::stream<bool> eMsgHashStrm;
#pragma HLS stream variable = eMsgHashStrm depth = 32  // 从16增加到32
#pragma HLS BIND_STORAGE variable = eMsgHashStrm type = fifo impl = lutram
```

### 优先级2: 优化 mergeKopad 的循环启动 ✅

当前：
```cpp
while (!eMsgHashStrm.read()) {  // 必须等待并读取 eMsgHashStrm
```

优化建议：
- 确保 eMsgHashStrm 提前发送（已在msgHash中优化）
- 增加 eMsgHashStrm 的 FIFO depth，减少等待时间

### 优先级3: 验证 kopad2Strm 的 FIFO 配置 ✅

```cpp
hls::stream<ap_uint<blockSize * 8> > kopad2Strm;
#pragma HLS stream variable = kopad2Strm depth = 16  // 检查是否足够
#pragma HLS BIND_STORAGE variable = kopad2Strm type = fifo impl = bram
```

kopad2Strm 需要缓冲从 msgHash 传递过来的 kopad，确保深度足够。

---

## 预期效果

### 优化前
- hash_0 完成到 hash_1 开始: ~50-100 cycles 间隔（估算）
- 总延迟: 411 + 间隙 + 347 = ~800+ cycles

### 优化后（应用优先级1-3）
- hash_0 完成到 hash_1 开始: ~10-20 cycles 间隔
- 总延迟: 411 + 间隙 + 347 = ~770 cycles（**减少约30 cycles**）

---

## 实施建议

1. **立即实施**: 增加 msgHashStrm 和 eMsgHashStrm 的 FIFO depth
2. **验证**: 重新综合并检查 latency.csv 中的间隔是否减少
3. **进一步优化**: 如果还有间隙，检查数据流的其他阻塞点

