# HLSPilot 项目分析与复用指南

## 📋 项目概述

HLSPilot是首个基于LLM的自动HLS代码生成和优化框架，用于从顺序C/C++代码生成高性能的硬件加速器代码。该框架利用LLM学习HLS设计策略和工具使用，构建了从性能分析、内核识别、自动HLS代码生成、设计空间探索到HW/SW协同设计的完整工作流。

## 🎯 核心工作流程

```
1. 代码分析 (gprof profiling) → HW/SW分区
   ↓
2. 任务流水线化 (Task Pipeline) → 拆分子任务实现并行
   ↓
3. 任务优化 (Task Optimization) → 应用HLS Pragma优化
   ↓
4. 设计空间探索 (DSE) → 参数调优
```

## 🔑 关键组件分析

### 1. Prompt 系统 (`src/prompt/prompt.py`)

#### 1.1 系统提示词模板

```python
SYSTEM_PROMPT = """
You are an FPGA engineer and you are designing an accelerator using HLS.
Here is a software code for {ALGO_NAME}, which serially implements the {FUNCTION_DESCRIPTION}. 
Your goal is to optimize this code to make it work more efficiently on FPGA.
"""
```

#### 1.2 Pragma知识库 (16种HLS优化指令)

完整的Pragma文档包括：

- **ALLOCATION**: 限制硬件资源实例数量
- **RESOURCE**: 指定特定库资源(cores)实现变量
- **INLINE**: 控制函数内联行为
- **FUNCTION_INSTANTIATE**: 优化函数实例化
- **STREAM**: 将数组实现为流式接口(FIFO)
- **PIPELINE**: 流水线化函数/循环，降低II
- **OCCURRENCE**: 指定低频执行区域
- **UNROLL**: 循环展开
- **DEPENDENCE**: 控制循环依赖
- **LOOP_FLATTEN**: 嵌套循环扁平化
- **LOOP_MERGE**: 合并连续循环
- **LOOP_TRIPCOUNT**: 手动指定循环迭代次数
- **ARRAY_MAP**: 合并小数组为大数组
- **ARRAY_PARTITION**: 数组分区
- **ARRAY_RESHAPE**: 数组重塑
- **DATA_PACK**: 结构体打包

每个Pragma包含：

- **功能概述** (Function Overview)
- **应用场景** (Application Scenes)
- **参数描述** (Parameter Description)
- **使用示例** (Usage Examples with code)

### 2. 任务流水线化 (`src/task_pipeline/`)

#### 2.1 核心策略 (TASK_PIPELINE_STRATEGY_PROMPT_4)

**4种循环拆分粒度**：

**策略1: 每次迭代作为一个阶段**

```cpp
// 示例: 归并排序
// Before:
for (int width = 1; width < SIZE; width = 2 * width) {
    for (int i1 = 0; i1 < SIZE; i1 = i1 + 2 * width) {
        merge(A, i1, i2, i3, temp);
    }
}

// After: 不同宽度的归并作为独立stage
for (int stage = 1; stage < STAGES - 1; stage++) {
    merge_arrays(temp[stage - 1], width, temp[stage]);
    width *= 2;
}
```

**策略2: 前半部分/后半部分作为不同阶段**

```cpp
// 示例: 直方图统计
// Before: 单循环顺序处理
void histogram(int in[INPUT_SIZE], int hist[VALUE_SIZE]) {
    for (int i = 0; i < INPUT_SIZE; i++) {
        hist[in[i]]++;
    }
}

// After: 分段并行处理 + reduce
void histogram_parallel(int in1[N/2], int in2[N/2], int hist[N]) {
    int hist1[N], hist2[N];
    histogram_map(in1, hist1);  // 并行阶段1
    histogram_map(in2, hist2);  // 并行阶段2
    histogram_reduce(hist1, hist2, hist);  // 归约阶段
}
```

**策略3: 每层循环作为一个阶段**

```cpp
// 示例: BFS算法
// Before: 嵌套循环
for (int i = 0; i < vertex_num; i++) {
    if (depth[i] == level) {
        start = rpao[i];
        end = rpao[i + 1];
        for (int j = start; j < end; j++) {
            // 处理邻居
        }
    }
}

// After: 拆分为多个stage，使用hls::stream连接
void read_frontier_vertex(...) { /* loop1的前半部分 */ }
void read_rpao(...) { /* loop1的后半部分 */ }
void traverse(...) { /* loop2独立处理 */ }
```

**策略4: 多层循环协同组成一个阶段**

```cpp
// 示例: 图像卷积
// Loop1+2: 读取像素 (stage 1)
for(int line = 0; line < img_height; ++line) {
    for(int pixel = 0; pixel < img_width; ++pixel) {
        // Loop3+4: 计算卷积 (stage 2)
        for(int m = 0; m < coeff_size; ++m) {
            for(int n = 0; n < coeff_size; ++n) {
                sum += inFrame[ii][jj] * coeff[m][n];
            }
        }
    }
}
```

#### 2.2 实现要点

```python
def gen_task_pipeline_prompt(algo_name, func_description):
    _SYSTEM_PROMPT = SYSTEM_PROMPT.replace("{ALGO_NAME}", algo_name)
    _SYSTEM_PROMPT = _SYSTEM_PROMPT.replace("{FUNCTION_DESCRIPTION}", func_description)
    
    # 读取源代码
    code_path = f"{benchmark_dir}/{algo_name}/{algo_name}.cpp"
    with open(code_path, "r") as code_file:
        CODE = "\n" + code_file.read()
    
    # 组合完整prompt
    PROMPT = _SYSTEM_PROMPT + TASK_PIPELINE_PROMPT + CODE
    PROMPT += TASK_PIPELINE_STRATEGY_PROMPT_4  # 添加策略提示
    
    return PROMPT
```

### 3. 任务优化 (`src/task_opt/`)

#### 3.1 两阶段优化流程

**阶段1: 选择合适的Pragma**

```python
OPT_CHOICE_PROMPT = """
Different pragmas are suitable for different scenarios.
The following are pragma descriptions:
{PRAGMA_DESCRIPTION}

The following code is one stage of the algorithm:
{STAGE_CODE_CONTENT}

Select suitable optimization options from: [ALLOCATION, RESOURCE, INLINE, ...]
Return format: [option_1, option_2, ..., option_n]
"""
```

**阶段2: 应用Pragma到代码**

```python
APPLY_OPT_PROMPT = """
The following code is one stage:
{STAGE_CODE_CONTENT}

Apply the following pragmas:
{OPT_LIST}

Parameter descriptions and examples:
{PRAGMA_DEMO}

Return the optimized code only.
"""
```

#### 3.2 优化选项列表

```python
opt_options = [
    "ALLOCATION", "RESOURCE", "INLINE", "FUNCTION_INSTANTIATE",
    "STREAM", "PIPELINE", "OCCURRENCE", "UNROLL",
    "DEPENDENCE", "LOOP_FLATTEN", "LOOP_MERGE", "LOOP_TRIPCOUNT",
    "ARRAY_MAP", "ARRAY_PARTITION", "ARRAY_RESHAPE", "DATA_PACK"
]
```

### 4. 设计空间探索 (DSE)

#### 4.1 DSE工具输入格式

**标注代码示例**：

```cpp
void Filter2DKernel(...) {
L1: read_coefs: for (int i=0; i< 288; i++) {  // 标签L1
        coef_stream.write(coeffs[i]);        
    }
    
L2: read_image: for (int n = 0; n < height*stride; n++) {
        pixel_stream.write(src[n]);
    }
    
L3: U8 LineBuffer[FILTER_V_SIZE-1][MAX_IMAGE_WIDTH];  // 数组标签L3
}
```

**kernel_info.txt格式**：

```
Filter2DKernel                        # Top function名称
L1,loop,288                          # 循环: tripcount
L2,loop,2073600
L3,array,LineBuffer,1,14,2,1920      # 数组: 维度信息
```

#### 4.2 支持的优化指令

- Loop Pipeline (II调整)
- Loop Unroll (factor调整)
- Array Partition (type, factor, dim调整)

## 🔧 复用到比赛项目的策略

### 针对SHA-256优化

#### 1. 应用Task Pipeline策略

```
当前架构分析:
├── preProcessing (27%) → 可拆分为 load_msg + expand_msg
├── sha256Digest (7%)  → 维持dataflow结构
└── generateMsgSchedule (7%) → 拆分为 init_W + compute_W[0-15] + compute_W[16-63]
```

**拆分提示词**:

```
The SHA-256 algorithm can be split into stages:
1. Message loading: Read input blocks into W[0:15]
2. Message expansion: Compute W[16:63] using ring buffer
3. Round iterations: 64 rounds with independent T1/T2 computation
4. Hash update: Add working variables to hash state

Apply strategy 3 (each loop layer as stage) for message schedule.
Use hls::stream to connect stages with FIFO depth=16.
```

#### 2. 应用关键Pragma

**PIPELINE优化**:

```cpp
// generateMsgSchedule函数
void generateMsgSchedule(hls::stream<ap_uint<32>>& msg_stream, 
                        ap_uint<32> W[64]) {
    // 移除latency约束，允许自由调度
    // #pragma HLS latency max=65  // 删除此行
    
L1: for (int t = 0; t < 16; t++) {
        #pragma HLS PIPELINE II=1
        W[t] = msg_stream.read();
    }
    
L2: for (int t = 16; t < 64; t++) {
        #pragma HLS PIPELINE II=1
        #pragma HLS DEPENDENCE variable=W inter false
        // Ring buffer索引: W[(t-2)%16], W[(t-7)%16], ...
        W[t % 16] = sigma1(W[(t-2) % 16]) + W[(t-7) % 16] 
                  + sigma0(W[(t-15) % 16]) + W[t % 16];
    }
}
```

**ARRAY_PARTITION优化**:

```cpp
void sha256_iter(...) {
    ap_uint<32> W[16];  // 改为16-word ring buffer
    #pragma HLS ARRAY_PARTITION variable=W complete
    
    // 完全分区支持并行访问W[(t-x)%16]
}
```

**RESOURCE/BIND_OP优化** (针对关键路径):

```cpp
// 将33+位加法映射到DSP
#pragma HLS BIND_OP variable=T1_stage3 op=add impl=dsp
ap_uint<33> T1_stage3 = T1_stage2 + K[t];

#pragma HLS BIND_OP variable=T1_stage4 op=add impl=dsp
ap_uint<34> T1_stage4 = T1_stage3 + W[t % 16];
```

### 针对LZ4 Compress优化

#### 1. Task Pipeline拆分

```
L1算法结构:
├── lz4Core
│   ├── read_input_stream     (Load stage)
│   ├── find_match           (Compute: hash table lookup)
│   ├── encode_literals      (Compute: literal encoding)
│   ├── encode_match         (Compute: match encoding)
│   └── write_output_stream  (Store stage)
```

**提示词模板**:

```
Split LZ4 compression into Load-Compute-Store pattern:
- Load: Read input bytes, build hash table (BRAM with DEPENDENCE pragma)
- Compute: Parallel match finding (PIPELINE II=1, UNROLL hash search)
- Store: Encode tokens and output compressed stream

Use STREAM pragma for input/output arrays to enable FIFO communication.
```

#### 2. 优化Pragma组合

```cpp
void lz4_compress(...) {
    #pragma HLS DATAFLOW
    
    // Hash table with dual-port access
    ap_uint<16> hash_table[HASH_SIZE];
    #pragma HLS RESOURCE variable=hash_table core=RAM_2P
    #pragma HLS ARRAY_PARTITION variable=hash_table block factor=8
    
    // Match finding pipeline
L1: for (int pos = 0; pos < input_size; pos++) {
        #pragma HLS PIPELINE II=1
        #pragma HLS DEPENDENCE variable=hash_table inter false
        
        // 并行计算hash和查找
        ap_uint<24> hash = compute_hash(input[pos:pos+3]);
        int match_pos = hash_table[hash];
        // ...
    }
}
```

### 针对Cholesky优化

#### 1. 识别可并行化的循环

```cpp
// Cholesky分解的三角循环结构
void cholesky_kernel(complex_fixed A[N][N]) {
L1: for (int k = 0; k < N; k++) {
        // 对角元素计算 (无法并行)
        A[k][k] = sqrt(A[k][k]);
        
L2:     for (int i = k+1; i < N; i++) {
            #pragma HLS PIPELINE II=1
            // 列更新 (可并行)
            A[i][k] = A[i][k] / A[k][k];
        }
        
L3:     for (int j = k+1; j < N; j++) {
            #pragma HLS PIPELINE
L4:         for (int i = j; i < N; i++) {
                #pragma HLS UNROLL factor=4
                // 矩阵更新 (可部分并行)
                A[i][j] -= A[i][k] * conj(A[j][k]);
            }
        }
    }
}
```

#### 2. 复数运算优化

```cpp
// 使用RESOURCE指定乘法器类型
#pragma HLS RESOURCE variable=mult_result op=mul impl=dsp latency=3

// 数组分区支持并行访问
#pragma HLS ARRAY_PARTITION variable=A cyclic factor=4 dim=1
#pragma HLS ARRAY_PARTITION variable=A cyclic factor=4 dim=2
```

## 📊 Prompt工程最佳实践

### 1. 分层次提供上下文

```
Level 1: 算法名称和功能描述 (SYSTEM_PROMPT)
Level 2: 优化策略指导 (TASK_PIPELINE_STRATEGY)
Level 3: 具体代码和约束 (CODE + pragma知识)
Level 4: 示例参考 (DEMO code)
```

### 2. Few-Shot Learning模式

```python
# HLSPilot的示例驱动方法
PRAGMA_DEMO = """
Parameter Description: ...
Usage Examples:
1. [场景1描述]
```cpp
[示例代码1]
```

2. [场景2描述]

```cpp
[示例代码2]
```

"""

```

### 3. 约束明确化
```python
# 清晰的规则列表
"""
Please remember the following rules:
1. Split the code according to the above guidelines
2. Represent each stage with a function
3. Do not modify the interface of the top-level function
4. Divide the code as thoroughly as possible
"""
```

## 🚀 实施计划

### Phase 1: 基础设施搭建

1. 创建`prompts/`目录存储提示词模板
2. 提取HLSPilot的Pragma知识库到独立文件
3. 创建`analyze_performance.sh`脚本的增强版本

### Phase 2: 针对三个问题定制Prompt

1. **SHA-256**: 关注timing优化，DSP映射，ring buffer
2. **LZ4**: 关注BRAM优化，hash table，dataflow
3. **Cholesky**: 关注复数运算，矩阵分块，循环优化

### Phase 3: 迭代优化流程

```
1. 使用task_pipeline prompt拆分函数
   ↓
2. 使用task_opt prompt应用pragma
   ↓
3. 运行vitis_hls综合
   ↓
4. 分析报告 (Estimated Clock, Latency)
   ↓
5. 基于报告调整prompt或手动微调
   ↓
6. 循环直到满足约束
```

## 💡 关键经验总结

### 从HLSPilot学到的

1. **知识注入很重要**: 16种Pragma的详细文档使LLM能做出informed decisions
2. **分阶段优化**: 先结构重构(task pipeline)，再局部优化(pragma)
3. **示例驱动**: 每个策略都有多个具体代码示例
4. **约束清晰**: 明确告诉LLM什么能做、什么不能做
5. **输出格式化**: 使用代码块标记```cpp```便于提取

### 适配比赛的注意事项

1. **保持测试文件不变**: prompt中强调"Do not modify test.cpp"
2. **资源约束**: 添加FPGA资源限制到prompt (LUT<53200, DSP<220等)
3. **时钟约束**: 提及timing slack计算公式
4. **功能正确性**: 强调"output must match baseline"

## 📝 TODO

- [ ] 创建SHA-256专用prompt模板
- [ ] 创建LZ4专用prompt模板
- [ ] 创建Cholesky专用prompt模板
- [ ] 编写自动化脚本调用GitHub Copilot API
- [ ] 集成到CI/CD流程
- [ ] 文档化LLM交互历史 (prompts/llm_usage.md)
