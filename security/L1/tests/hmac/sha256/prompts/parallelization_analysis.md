# W_SCHEDULE 和 DIGEST_UPDATE 并行化优化分析

## 当前架构分析

### W_SCHEDULE_MAIN 架构

**性能指标：**
- **总延迟**: 71 cycles (W_SCHEDULE_MAIN外层循环)
- **W_SCHEDULE_64_ROUNDS延迟**: 65 cycles
- **II**: 1 cycle（每个周期输出1个W值）
- **Iteration Latency**: 3 cycles
- **流水线**: 已优化，II=1非常高效

**数据流：**
```
每个block: 读取blk → 64轮循环 → 输出64个W值
W[0..15]: 直接从blk.M读取（无依赖）
W[16..63]: 需要前15个W值的计算（有依赖）
```

**关键依赖：**
- t >= 16时：W[t] = SSIG1(W[t-2]) + W[t-7] + SSIG0(W[t-15]) + W[t-16]
- 依赖链：W[t-16], W[t-15], W[t-7], W[t-2] → W[t]
- **当前实现已经很好地利用了流水线，II=1说明依赖已被克服**

---

### DIGEST_UPDATE_MAIN 架构

**性能指标：**
- **总延迟**: 72 cycles (DIGEST_UPDATE_MAIN外层循环)
- **DIGEST_UPDATE_16_GROUPS延迟**: 66 cycles
- **II**: 4 cycles（每4个周期处理一个group，每组4个W值）
- **Iteration Latency**: 7 cycles（已通过流水线寄存器优化）

**数据流：**
```
每个block: 初始化H[8] → 16个groups循环 → H accumulation → 输出hash
每个group: 读取4个W值(Wt0,Wt1,Wt2,Wt3) → 4轮SHA256计算 → 更新状态
```

**关键依赖：**
- 每个group需要4个连续的W值：W[t], W[t+1], W[t+2], W[t+3]
- 不同group之间强依赖：上一个group的输出状态是下一个group的输入
- **这种数据依赖导致II=4，无法进一步减少**

---

## 瓶颈分析

### 1. 串行依赖瓶颈

**当前问题：**
- DIGEST_UPDATE_NBLK 等待 `blk_num` 后才开始处理
- 即使W_SCHEDULE已经开始输出W值，DIGEST_UPDATE也要等待控制信号
- DIGEST_UPDATE_NBLK循环必须在接收到blk_num后才初始化H[8]

**延迟链：**
```
W_SCHEDULE读取blk_num → 发送nblk_out_strm → DIGEST_UPDATE读取blk_num → 
初始化H[8] → 开始处理第一个group → 需要等待前4个W值
```

**总延迟**: 约1-2 cycles（读取blk_num的延迟）

---

### 2. 数据流启动延迟

**当前数据流：**
```
Block0: W_SCHEDULE[0..63]全部生成 → DIGEST_UPDATE开始处理
        (65 cycles)                 (66 cycles)
```

**理想数据流（完全并行）：**
```
Block0: W_SCHEDULE[0..63]生成的同时，DIGEST_UPDATE处理[0..63]
        W[0]生成 → Group0可以开始 → W[4]生成 → Group1可以开始 ...
        (重叠执行)
```

**当前FIFO深度**: 256（wt_strm），足够支持重叠执行

---

### 3. 多Block并行度

**当前架构（HMAC场景，通常1个block）：**
- W_SCHEDULE_MAIN: 71 cycles
- DIGEST_UPDATE_MAIN: 72 cycles
- 如果完全并行，总延迟应该是 max(71, 72) = 72 cycles
- **但实际可能存在启动延迟**

---

## 优化方案

### 方案1: 优化DIGEST_UPDATE的启动机制（高优先级）

**问题**: DIGEST_UPDATE_NBLK等待blk_num后才初始化H[8]

**优化**: 提前初始化H[8]，不依赖blk_num

```cpp
DIGEST_UPDATE_MAIN:
    for (bool end_flag = end_nblk_strm.read(); !end_flag; end_flag = end_nblk_strm.read()) {
        // 优化：立即初始化H[8]，不等待blk_num
        uint32_t H[8];
#pragma HLS array_partition variable = H complete
        
        if (h_width == 224) {
            H[0] = 0xc1059ed8UL;
            // ... 初始化所有H
        } else {
            H[0] = 0x6a09e667UL;
            // ... 初始化所有H
        }

        // 现在读取blk_num（H已经初始化好）
        uint64_t blk_num = nblk_strm.read();
        
        DIGEST_UPDATE_NBLK:
            for (uint64_t n = 0; n < blk_num; ++n) {
                // 直接使用已初始化的H，开始处理
```

**预期效果**: 减少1-2 cycles启动延迟

---

### 方案2: 优化W_SCHEDULE的t<16路径（中优先级）

**当前**: t<16时直接读取blk.M[t]，已经很快

**进一步优化**: 可以并行读取所有16个值（虽然当前unroll可能已经做到）

```cpp
// 可以尝试：提前读取blk.M并并行输出前16个W值
// 但受限于stream接口，这可能不会带来显著收益
```

---

### 方案3: 增加W_SCHEDULE的并行度（中优先级）

**当前**: W[16..63]的计算是串行的，虽然有流水线II=1

**优化空间**: 
- 虽然依赖链存在，但可以尝试：
  1. 预计算部分常量（SSIG0/SSIG1的计算可以并行）
  2. 使用流水线寄存器进一步拆分关键路径

**注意**: 当前II=1已经很优秀，优化空间有限

---

### 方案4: 优化DIGEST_UPDATE的II（关键）

**问题**: II=4是瓶颈，但受数据依赖限制无法减少

**可能的优化**: 
1. 进一步拆分关键路径（已有latency pragma）
2. 考虑8-round或2-round unroll的权衡

**结论**: 保持4-round unroll，继续优化关键路径拆分

---

### 方案5: 多Block流水线优化（低优先级，HMAC场景通常只有1个block）

**当前**: 如果有多个block，是串行处理的

**优化**: 
- 如果资源允许，可以考虑：
  1. 预读取下一个block
  2. 并行处理多个block（需要更多资源）

**注意**: HMAC场景通常只有1个block，这个优化收益有限

---

## 推荐优化实施顺序

### 优先级1: 优化DIGEST_UPDATE启动机制 ✅
- **影响**: 减少1-2 cycles延迟
- **实现难度**: 低
- **资源影响**: 无

### 优先级2: 进一步优化DIGEST_UPDATE关键路径拆分 ✅
- **影响**: 可能减少1-2 cycles iteration latency
- **实现难度**: 中（已有latency pragma）
- **资源影响**: 增加FF使用（流水线寄存器）

### 优先级3: 优化W_SCHEDULE的初始化
- **影响**: 减少几cycles启动延迟
- **实现难度**: 低
- **资源影响**: 无

### 优先级4: 数据流重叠验证
- **验证**: wt_strm depth=256是否足够支持完全重叠
- **影响**: 确保W_SCHEDULE和DIGEST_UPDATE真正并行

---

## 预期性能提升

### 优化后延迟预测

**优化前：**
- W_SCHEDULE_MAIN: 71 cycles
- DIGEST_UPDATE_MAIN: 72 cycles
- **总延迟**: 约72 cycles（如果完全并行）

**优化后（应用优先级1-3）：**
- W_SCHEDULE_MAIN: 69-70 cycles（减少1-2 cycles启动延迟）
- DIGEST_UPDATE_MAIN: 68-70 cycles（减少2-4 cycles）
- **总延迟**: 约69-70 cycles（**减少2-3 cycles**）

### 对于HMAC场景（2次SHA256调用）
- 每次减少2-3 cycles
- 总共减少 **4-6 cycles**

---

## 并行度分析

### 当前并行度

**W_SCHEDULE和DIGEST_UPDATE：**
- ✅ 已在dataflow中，理论上可以并行
- ✅ wt_strm depth=256，足够缓冲
- ⚠️ 实际可能存在启动延迟

### 理论最大并行度

**W_SCHEDULE:**
- II=1，每个周期输出1个W值
- **吞吐**: 1 W值/周期

**DIGEST_UPDATE:**
- II=4，每4个周期处理1个group（4个W值）
- **吞吐**: 1 W值/周期（4个W值/4周期）
- **与W_SCHEDULE匹配！**

**结论**: 吞吐率匹配，理论上可以完全重叠执行

---

## 关键发现

1. **吞吐率匹配**: W_SCHEDULE和DIGEST_UPDATE的吞吐率都是1 W值/周期，理论上可以完全并行
2. **FIFO深度足够**: depth=256远大于64（一个block的W值数量）
3. **主要瓶颈**: 启动延迟和控制信号依赖
4. **优化空间**: 主要在于减少启动延迟，而非并行度本身

