# HLS优化速查表 (Quick Reference)

## 🎯 优化目标

```
T_exec = Estimated_Clock_Period × Cosim_Latency

目标: 最小化 T_exec
约束: Slack ≥ 0 (时序满足)
      LUT < 53200, DSP < 220, BRAM < 280
```

## 🔧 10个最重要的Pragma

### 1. DATAFLOW - 任务级流水线 ⭐⭐⭐⭐⭐

```cpp
void top() {
    #pragma HLS DATAFLOW
    hls::stream<T> s1, s2;
    stage1(..., s1);
    stage2(s1, s2);
    stage3(s2, ...);
}
```

**何时使用**: 算法可拆分为producer-consumer stages  
**效果**: 不同stage并行执行，大幅降低latency

### 2. PIPELINE - 循环流水线 ⭐⭐⭐⭐⭐

```cpp
for (int i = 0; i < N; i++) {
    #pragma HLS PIPELINE II=1
    // 处理逻辑
}
```

**何时使用**: 循环迭代独立，想每周期处理一个迭代  
**效果**: II=1 → N个迭代仅需N+k个周期（k为pipeline深度）

### 3. ARRAY_PARTITION - 数组分区 ⭐⭐⭐⭐

```cpp
ap_uint<32> W[16];
#pragma HLS ARRAY_PARTITION variable=W complete  // 全部分区为寄存器
// 或
#pragma HLS ARRAY_PARTITION variable=A cyclic factor=4 dim=1  // 循环分区
```

**何时使用**: 需要并行访问多个数组元素（如W[t%16], W[(t-2)%16]同时访问）  
**效果**: 消除读写端口限制，提高并行度

### 4. DEPENDENCE - 依赖控制 ⭐⭐⭐⭐

```cpp
for (int t = 16; t < 64; t++) {
    #pragma HLS PIPELINE II=1
    #pragma HLS DEPENDENCE variable=W inter false
    W[t % 16] = ... W[(t-2) % 16] ...;  // 模索引，实际无跨迭代依赖
}
```

**何时使用**: 工具误判存在loop-carried dependency  
**效果**: 允许更低的II，甚至II=1

### 5. BIND_OP - 操作绑定 ⭐⭐⭐⭐

```cpp
#pragma HLS BIND_OP variable=sum op=add impl=dsp latency=2
ap_uint<34> sum = a + b + c + d + e;  // 33+位加法
```

**何时使用**: 宽位宽加法/乘法导致timing violation  
**效果**: 映射到DSP → 更好的时序，但增加延迟

### 6. INLINE - 函数内联 ⭐⭐⭐

```cpp
ap_uint<32> Sigma0(ap_uint<32> x) {
    #pragma HLS INLINE
    return ROTR(x,2) ^ ROTR(x,13) ^ ROTR(x,22);
}
```

**何时使用**: 小函数被频繁调用，或需要更好的跨函数优化  
**效果**: 消除函数调用开销，允许跨函数优化

### 7. UNROLL - 循环展开 ⭐⭐⭐

```cpp
for (int i = 0; i < 8; i++) {
    #pragma HLS UNROLL factor=4  // 部分展开
    sum += data[i];
}
```

**何时使用**: 小循环需要并行执行  
**效果**: 用面积换延迟，factor=4 → 4个迭代并行

### 8. STREAM - 流式接口 ⭐⭐⭐

```cpp
hls::stream<ap_uint<512>> data_stream;
#pragma HLS STREAM variable=data_stream depth=16
```

**何时使用**: producer-consumer之间传递数据，顺序访问  
**效果**: 使用FIFO代替RAM，降低资源使用

### 9. RESOURCE - 资源指定 ⭐⭐

```cpp
ap_uint<16> hash_table[4096];
#pragma HLS RESOURCE variable=hash_table core=RAM_2P  // 双端口RAM
```

**何时使用**: 需要同时读写数组（如hash table）  
**效果**: RAM_2P允许1读1写同时进行

### 10. LOOP_FLATTEN - 循环扁平化 ⭐⭐

```cpp
for (int i = 0; i < M; i++) {
    for (int j = 0; j < N; j++) {
        #pragma HLS LOOP_FLATTEN
        // 处理
    }
}
```

**何时使用**: 完美嵌套循环，内层循环简单  
**效果**: 减少循环开销，变为单层M×N迭代

## 📋 优化检查清单

### SHA-256

- [ ] `generateMsgSchedule`: 使用W[16] ring buffer而非W[64]
- [ ] `generateMsgSchedule`: 添加`DEPENDENCE inter false`
- [ ] `sha256_iter`: 宽加法器（T1计算）使用`BIND_OP impl=dsp`
- [ ] Sigma0/Sigma1/Ch/Maj: 添加`INLINE`
- [ ] 移除`latency max=65`约束
- [ ] W数组: `ARRAY_PARTITION complete`

### LZ4 Compress

- [ ] hash_table: `RESOURCE core=RAM_2P`
- [ ] hash_table: `DEPENDENCE inter false`
- [ ] input/output: 使用`hls::stream`
- [ ] 主压缩循环: `PIPELINE II=1`
- [ ] input_buffer: `ARRAY_PARTITION cyclic factor=4`
- [ ] `LOOP_TRIPCOUNT` 设置合理范围

### Cholesky

- [ ] 矩阵A: `ARRAY_PARTITION cyclic factor=4 dim=1,2`
- [ ] 列更新循环: `PIPELINE II=2` (复数除法)
- [ ] 矩阵更新内循环: `UNROLL factor=4`
- [ ] 复数乘法: `BIND_OP op=mul impl=dsp`
- [ ] conj函数: `INLINE`
- [ ] 外层k循环: 不能pipeline（有真依赖）

## 🚫 常见陷阱

### ❌ 不要做的事

1. **过度约束延迟**

   ```cpp
   #pragma HLS latency max=65  // ❌ 太严格，限制了优化空间
   ```

2. **忘记消除假依赖**

   ```cpp
   for (int t = 16; t < 64; t++) {
       W[t % 16] = ... W[(t-2) % 16] ...;  // ❌ 工具认为有依赖
   }
   // ✅ 添加: #pragma HLS DEPENDENCE variable=W inter false
   ```

3. **多次读取stream**

   ```cpp
   if (stream.read() > 0)  // ❌ 第一次读
       result = stream.read();  // ❌ 第二次读（已经不同的值了！）
   
   // ✅ 正确做法:
   data_t value = stream.read();
   if (value > 0)
       result = value;
   ```

4. **忘记分区数组就UNROLL循环**

   ```cpp
   for (int i = 0; i < 8; i++) {
       #pragma HLS UNROLL  // ❌ 数组只有1个读端口！
       sum += data[i];
   }
   
   // ✅ 先分区:
   #pragma HLS ARRAY_PARTITION variable=data complete
   for (int i = 0; i < 8; i++) {
       #pragma HLS UNROLL
       sum += data[i];
   }
   ```

5. **在有真依赖的循环上强制PIPELINE II=1**

   ```cpp
   for (int i = 1; i < N; i++) {
       #pragma HLS PIPELINE II=1  // ❌ A[i]依赖A[i-1]
       A[i] = A[i-1] + B[i];
   }
   // 实际II会是2或更高，工具会报warning
   ```

## 📊 性能分析速查

### 从综合报告提取指标

```bash
# 查看时钟周期
grep "Estimated" hls/hls/syn/report/*_csynth.rpt

# 查看延迟
grep -A 5 "Latency Summary" hls/hls/syn/report/*_csynth.rpt

# 查看II
grep -A 20 "Loop:" hls/hls/syn/report/*_csynth.rpt | grep "II"

# 查看资源
grep -A 10 "Utilization Estimates" hls/hls/syn/report/*_csynth.rpt
```

### 理解II (Initiation Interval)

- **II=1**: ✅ 理想情况，每周期开始新迭代
- **II=2**: ⚠️ 每2周期开始新迭代（可能有轻微依赖）
- **II=5+**: ❌ 严重瓶颈（检查依赖、资源冲突）

### 时序分析

```
Slack = (Target × 0.9) - Estimated

Slack > 0  ✅ 时序满足
Slack = 0  ⚠️ 临界
Slack < 0  ❌ 时序违例（-10分惩罚但仍计分）
```

## 🔄 优化迭代流程

```
1. 基线测试
   ├─ make run CSIM=1 CSYNTH=1 COSIM=1
   └─ 记录: T_exec_baseline

2. 结构优化 (Dataflow拆分)
   ├─ 识别producer-consumer stages
   ├─ 添加hls::stream连接
   └─ 添加#pragma HLS DATAFLOW

3. 循环优化 (Pipeline + Partition)
   ├─ PIPELINE II=1 到所有可能的循环
   ├─ ARRAY_PARTITION并行访问的数组
   └─ DEPENDENCE消除假依赖

4. 时序优化 (如果Slack < 0)
   ├─ BIND_OP宽加法器到DSP
   ├─ 增加pipeline stage (提高latency换时序)
   └─ 调整时钟周期

5. 资源优化 (如果超限)
   ├─ 减少UNROLL factor
   ├─ 部分PARTITION代替complete
   └─ INLINE off某些大函数

6. 验证
   ├─ make run CSIM=1 COSIM=1
   ├─ 检查功能正确性
   └─ 计算T_exec改进

7. 迭代
   └─ 重复3-6直到满意
```

## 📞 快速命令

```bash
# 生成pipeline提示
python3 .github/scripts/optimize_with_copilot.py -p sha256 -s pipeline

# 生成pragma提示（特定函数）
python3 .github/scripts/optimize_with_copilot.py -p sha256 -s pragma \
    --function generateMsgSchedule --pragmas PIPELINE,ARRAY_PARTITION,DEPENDENCE

# 分析综合报告
python3 .github/scripts/optimize_with_copilot.py -p sha256 -s analysis

# 查看pragma文档
python3 -c "
from hls_optimization_prompts import HLSPromptBuilder
b = HLSPromptBuilder('', '')
print(b.get_pragma_reference('ARRAY_PARTITION'))
"

# 运行HLS综合
cd security/L1/tests/sha224_256/sha256
vitis_hls --config hls_config.cfg

# 查看性能
./analyze_performance.sh
```

---

**记住**: 优化是迭代过程，每次改动小步验证，保持功能正确性！🎯
