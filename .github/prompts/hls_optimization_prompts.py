"""
HLS优化提示词库 - 基于HLSPilot提取并适配比赛要求
用于GitHub Copilot辅助HLS代码优化

使用方法:
    from hls_optimization_prompts import HLSPromptBuilder

    builder = HLSPromptBuilder("SHA-256", "hash algorithm")
    prompt = builder.build_task_pipeline_prompt(code_content)
"""

from typing import List, Dict, Optional


class HLSPromptBuilder:
    """HLS优化提示词构建器"""

    # 比赛特定约束
    COMPETITION_CONSTRAINTS = """
## Competition Constraints (Vitis HLS 2024.2, xc7z020-clg484-1)

### Resource Limits:
- LUT: 53,200
- FF: 106,400
- BRAM_18K: 280
- DSP: 220

### Timing Requirements:
- Clock uncertainty = 10% of target period (FIXED, cannot modify)
- Slack = (Target × 0.9) - Estimated_Clock_Period
- Timing violations ≤ 0 result in -10 point penalty but still score

### Evaluation Metric:
- T_exec = Estimated_Clock_Period × Cosim_Latency
- Score = 100 × (T_baseline - T_student) / (T_baseline - T_best) - timing_penalty

### Critical Rules:
1. ✅ ONLY modify L1/include/**/*.hpp files (algorithm headers)
2. ✅ Adjust clock period in hls_config.cfg or run_hls.tcl
3. ❌ NEVER modify test.cpp or test*.cpp files
4. ❌ Functional correctness MUST match baseline (csim/cosim must PASS)
5. ❌ Do NOT change algorithm logic, only add pragmas and optimize structure
"""

    # 系统角色提示
    SYSTEM_PROMPT = """You are an expert FPGA engineer optimizing HLS code for a Vitis HLS competition.

Target: {ALGO_NAME} - {FUNCTION_DESCRIPTION}
Device: Zynq-7000 (xc7z020-clg484-1), Vitis HLS 2024.2

Your goal: Minimize T_exec = Estimated_Clock_Period × Cosim_Latency while maintaining functional correctness.
"""

    # Pragma知识库 (精简版，包含最关键的优化指令)
    PRAGMA_KNOWLEDGE = {
        "DATAFLOW": {
            "description": "Enable task-level pipelining between functions/loops at the same hierarchical level",
            "use_cases": [
                "When algorithm can be split into producer-consumer stages",
                "Top-level function with multiple sub-functions connected by hls::stream",
                "Enable parallel execution of independent stages",
            ],
            "example": """
void top_function(...) {
    #pragma HLS DATAFLOW
    
    hls::stream<data_t> stream1, stream2;
    
    stage1(..., stream1);  // Producer
    stage2(stream1, stream2);  // Middle stage
    stage3(stream2, ...);  // Consumer
}""",
        },
        "PIPELINE": {
            "description": "Reduce initiation interval (II) of loops/functions for higher throughput",
            "use_cases": [
                "Loops with independent iterations",
                "When you want to process new input every N cycles (II=N)",
                "Critical for achieving high performance in iterative algorithms",
            ],
            "parameters": "II=<int> (default 1), rewind, enable_flush",
            "example": """
// SHA-256 round iteration
for (int t = 0; t < 64; t++) {
    #pragma HLS PIPELINE II=1
    // Compute T1, T2, update working variables
}""",
        },
        "UNROLL": {
            "description": "Create multiple copies of loop body for parallel execution",
            "use_cases": [
                "Small loops with constant bounds",
                "When array accesses can be parallelized",
                "Trade area for latency reduction",
            ],
            "parameters": "factor=<N>, region, skip_exit_check",
            "example": """
// Parallel adder tree
for(int i = 0; i < 8; i++) {
    #pragma HLS UNROLL
    sum += data[i];
}""",
        },
        "ARRAY_PARTITION": {
            "description": "Split array into smaller arrays/registers for parallel access",
            "use_cases": [
                "When multiple array elements accessed simultaneously",
                "Ring buffers with modulo indexing (e.g., W[t%16] in SHA-256)",
                "Enable higher memory bandwidth",
            ],
            "parameters": "variable=<name>, type=<block|cyclic|complete>, factor=<N>, dim=<int>",
            "example": """
// SHA-256 message schedule ring buffer
ap_uint<32> W[16];
#pragma HLS ARRAY_PARTITION variable=W complete
// Now W[(t-2)%16], W[(t-7)%16] can be accessed in parallel""",
        },
        "DEPENDENCE": {
            "description": "Override conservative dependency analysis to enable pipelining",
            "use_cases": [
                "When tool incorrectly detects loop-carried dependencies",
                "Ring buffers with modulo indexing (no actual dependency)",
                "Allow lower II when dependencies are false",
            ],
            "parameters": "variable=<var>, <inter|intra>, <RAW|WAR|WAW>, <true|false>",
            "example": """
for (int t = 16; t < 64; t++) {
    #pragma HLS PIPELINE II=1
    #pragma HLS DEPENDENCE variable=W inter false
    W[t % 16] = sigma1(W[(t-2) % 16]) + W[(t-7) % 16] + ...;
}""",
        },
        "BIND_OP": {
            "description": "Force specific operations to use DSP blocks or LUTs",
            "use_cases": [
                "33+ bit additions causing timing issues (map to DSP)",
                "Balance critical path by adding pipeline stages",
                "Reduce LUT usage by utilizing DSPs",
            ],
            "parameters": "variable=<var>, op=<add|mul|...>, impl=<dsp|fabric>, latency=<N>",
            "example": """
// Map wide adder to DSP for better timing
#pragma HLS BIND_OP variable=T1_sum op=add impl=dsp latency=2
ap_uint<34> T1_sum = Sigma1(e) + Ch(e,f,g) + h + K[t] + W[t];""",
        },
        "INLINE": {
            "description": "Control function inlining for optimization vs. compile time tradeoff",
            "use_cases": [
                "inline: Remove function hierarchy for better optimization",
                "inline off: Prevent small utility functions from being inlined",
                "Critical for dataflow optimization",
            ],
            "parameters": "off, region, recursive",
            "example": """
// Inline all sigma/Ch/Maj functions for better scheduling
ap_uint<32> Sigma0(ap_uint<32> x) {
    #pragma HLS INLINE
    return ROTR(x, 2) ^ ROTR(x, 13) ^ ROTR(x, 22);
}""",
        },
        "STREAM": {
            "description": "Implement arrays as FIFOs for producer-consumer communication",
            "use_cases": [
                "Data passed between dataflow stages",
                "Sequential access patterns (no random access needed)",
                "Reduce BRAM usage when only need buffering",
            ],
            "parameters": "variable=<var>, depth=<int>, dim=<int>, off",
            "example": """
hls::stream<ap_uint<512>> msg_stream;
#pragma HLS STREAM variable=msg_stream depth=4

// Producer writes, consumer reads in order""",
        },
        "RESOURCE": {
            "description": "Specify implementation resource (RAM type, DSP, etc.)",
            "use_cases": [
                "Control RAM implementation (RAM_1P, RAM_2P, RAM_T2P)",
                "Dual-port RAM for parallel read/write (e.g., hash tables)",
                "Add latency to operations for timing closure",
            ],
            "parameters": "variable=<var>, core=<core_name>, latency=<int>",
            "example": """
// LZ4 hash table with dual-port RAM
ap_uint<16> hash_table[HASH_SIZE];
#pragma HLS RESOURCE variable=hash_table core=RAM_2P""",
        },
        "LOOP_FLATTEN": {
            "description": "Merge nested loops into single loop for better optimization",
            "use_cases": [
                "Perfect/semi-perfect nested loops",
                "Reduce loop overhead",
                "Enable better pipelining of innermost operations",
            ],
            "parameters": "off (to prevent flattening)",
            "example": """
for (int i = 0; i < M; i++) {
    for (int j = 0; j < N; j++) {
        #pragma HLS LOOP_FLATTEN
        // Becomes single loop of M*N iterations
        result[i][j] = A[i] * B[j];
    }
}""",
        },
    }

    # 任务流水线化策略
    TASK_PIPELINE_STRATEGIES = """
## Task Pipelining Strategies (Apply DATAFLOW)

### Strategy 1: Load-Compute-Store Pattern
Split algorithm into 3 stages:
```cpp
void load_stage(input, hls::stream<T> &s1) { /* Read data */ }
void compute_stage(hls::stream<T> &s1, hls::stream<T> &s2) { /* Process */ }
void store_stage(hls::stream<T> &s2, output) { /* Write results */ }

void top(...) {
    #pragma HLS DATAFLOW
    hls::stream<T> stream1, stream2;
    load_stage(..., stream1);
    compute_stage(stream1, stream2);
    store_stage(stream2, ...);
}
```

### Strategy 2: Loop Layer Separation
Each loop nest layer becomes a stage:
```cpp
// BEFORE: Nested loops
for (int i = 0; i < N; i++) {
    for (int j = 0; j < M; j++) {
        // Process
    }
}

// AFTER: Split into stages
void outer_loop(..., hls::stream<idx_t> &idx_stream) {
    for (int i = 0; i < N; i++) {
        idx_stream.write(i);
    }
}

void inner_loop(hls::stream<idx_t> &idx_stream, ...) {
    while (!idx_stream.empty()) {
        int i = idx_stream.read();
        for (int j = 0; j < M; j++) {
            #pragma HLS PIPELINE II=1
            // Process
        }
    }
}
```

### Strategy 3: Parallel Split (Divide & Conquer)
Split data into independent chunks:
```cpp
// BEFORE: Sequential processing
for (int i = 0; i < SIZE; i++) {
    hist[data[i]]++;
}

// AFTER: Parallel map + reduce
void map_half1(data[0:SIZE/2], hist1) { /* Process first half */ }
void map_half2(data[SIZE/2:SIZE], hist2) { /* Process second half */ }
void reduce(hist1, hist2, hist) { /* Merge results */ }
```

### Strategy 4: Ring Buffer with Modulo Indexing
For sliding window algorithms:
```cpp
// SHA-256 message schedule (16-word window)
void generateMsgSchedule(...) {
    ap_uint<32> W[16];  // Ring buffer (not W[64])
    #pragma HLS ARRAY_PARTITION variable=W complete
    
    for (int t = 0; t < 16; t++) {
        #pragma HLS PIPELINE II=1
        W[t] = msg[t];
    }
    
    for (int t = 16; t < 64; t++) {
        #pragma HLS PIPELINE II=1
        #pragma HLS DEPENDENCE variable=W inter false
        // Modulo indexing: W[t%16] overwrites oldest entry
        W[t % 16] = sigma1(W[(t-2) % 16]) + W[(t-7) % 16] 
                  + sigma0(W[(t-15) % 16]) + W[t % 16];
    }
}
```

### Critical Rules:
1. Use hls::stream<T> for inter-stage communication (not arrays)
2. Set appropriate FIFO depth (#pragma HLS STREAM depth=N)
3. Never read from stream multiple times (copy to local variable first)
4. Maintain top-level function interface unchanged
"""

    # 问题特定优化策略
    PROBLEM_SPECIFIC_HINTS = {
        "SHA-256": """
### SHA-256 Specific Optimizations

#### Critical Path Analysis:
1. **Message Schedule (generateMsgSchedule)**:
   - Current bottleneck: 16-word array with false dependencies
   - Solution: Use ring buffer W[16] with modulo indexing
   - Remove `#pragma HLS latency max=65` (too restrictive)
   - Add `#pragma HLS DEPENDENCE variable=W inter false`
   
2. **Round Function (sha256_iter)**:
   - T1 = Σ1(e) + Ch(e,f,g) + h + K[t] + W[t]  (5 operands, critical path)
   - T2 = Σ0(a) + Maj(a,b,c)  (3 operands)
   - Solution: Stage adders across 2-3 cycles using BIND_OP to DSP
   
3. **Rotation/Shift Operations**:
   - ROTR, SHR are cheap (wire routing)
   - Inline all Sigma0/Sigma1/Ch/Maj functions
   
#### Pragma Checklist:
```cpp
// In generateMsgSchedule:
ap_uint<32> W[16];  // Ring buffer
#pragma HLS ARRAY_PARTITION variable=W complete
#pragma HLS DEPENDENCE variable=W inter false

// In sha256_iter round loop:
#pragma HLS PIPELINE II=1

// For wide adders (33+ bits):
#pragma HLS BIND_OP variable=T1_sum op=add impl=dsp latency=2

// Inline all utility functions:
#pragma HLS INLINE  // in Sigma0, Sigma1, Ch, Maj
```

#### Expected Performance:
- Target Clock: 3.0-3.5 ns
- Latency: Minimize by removing unnecessary latency constraints
- II: Achieve II=1 for all pipelined loops
""",
        "LZ4": """
### LZ4 Compress Specific Optimizations

#### Algorithm Structure:
1. **Hash Table Lookup**:
   - Dual-port RAM for parallel read/write
   - False dependencies on hash_table array
   - Rolling hash computation (can be pipelined)

2. **Match Finding**:
   - Compare current position with hash table result
   - Extend match length (data-dependent loop)
   
3. **Encoding**:
   - Literal length + match length encoding
   - Token byte + literal bytes + offset + match bytes

#### Pragma Checklist:
```cpp
// Hash table with dual-port access
ap_uint<16> hash_table[HASH_SIZE];
#pragma HLS RESOURCE variable=hash_table core=RAM_2P
#pragma HLS DEPENDENCE variable=hash_table inter false

// Input/output as streams
#pragma HLS STREAM variable=input_stream depth=64
#pragma HLS STREAM variable=output_stream depth=64

// Main compression loop
for (int pos = 0; pos < input_size; pos++) {
    #pragma HLS PIPELINE II=1
    #pragma HLS LOOP_TRIPCOUNT min=1024 max=65536
    
    // Parallel hash computation and lookup
    ap_uint<24> hash = (data[pos] << 16) ^ (data[pos+1] << 8) ^ data[pos+2];
    int match_pos = hash_table[hash];
    hash_table[hash] = pos;  // Update for next iteration
}

// Array partitioning for input buffer
#pragma HLS ARRAY_PARTITION variable=input_buffer cyclic factor=4
```

#### Expected Performance:
- Target Clock: 3.0-4.0 ns
- Throughput: 1 byte per cycle (II=1)
- BRAM usage: Hash table + input/output buffers
""",
        "Cholesky": """
### Cholesky (Complex Fixed-point) Specific Optimizations

#### Algorithm Structure:
Triangular loop with 3 stages:
1. Diagonal element: A[k][k] = sqrt(A[k][k])
2. Column update: A[i][k] = A[i][k] / A[k][k]  (parallel)
3. Matrix update: A[i][j] -= A[i][k] * conj(A[j][k])  (parallel)

#### Complex Arithmetic Optimization:
```cpp
// Complex multiply: (a+bi)(c-di) = (ac+bd) + (bc-ad)i
// Uses 4 real multiplications, 2 additions
#pragma HLS BIND_OP variable=real_mult op=mul impl=dsp
#pragma HLS BIND_OP variable=imag_mult op=mul impl=dsp
```

#### Pragma Checklist:
```cpp
// Matrix array partitioning
complex_fixed A[N][N];
#pragma HLS ARRAY_PARTITION variable=A cyclic factor=4 dim=1
#pragma HLS ARRAY_PARTITION variable=A cyclic factor=4 dim=2

// Outer k loop (cannot pipeline, has dependencies)
for (int k = 0; k < N; k++) {
    
    // Column update (can pipeline)
    for (int i = k+1; i < N; i++) {
        #pragma HLS PIPELINE II=2  // Complex division takes 2 cycles
        A[i][k] = A[i][k] / A[k][k];
    }
    
    // Matrix update (inner loop unroll)
    for (int j = k+1; j < N; j++) {
        #pragma HLS PIPELINE II=1
        for (int i = j; i < N; i++) {
            #pragma HLS UNROLL factor=4
            // 4 complex operations in parallel
            A[i][j] -= A[i][k] * conj(A[j][k]);
        }
    }
}

// Inline complex utility functions
complex_fixed conj(complex_fixed x) {
    #pragma HLS INLINE
    return complex_fixed(x.real(), -x.imag());
}
```

#### Expected Performance:
- Target Clock: 3.5-4.5 ns (complex ops are slower)
- Loop II: 1-2 cycles depending on operation
- Resource: High DSP usage (complex multiplications)
""",
    }

    def __init__(
        self, algo_name: str, func_description: str, problem_type: Optional[str] = None
    ):
        """
        初始化提示词构建器

        Args:
            algo_name: 算法名称 (e.g., "SHA-256", "LZ4", "Cholesky")
            func_description: 功能描述 (e.g., "cryptographic hash function")
            problem_type: 问题类型，用于加载特定优化提示 (可选)
        """
        self.algo_name = algo_name
        self.func_description = func_description
        self.problem_type = problem_type or algo_name

    def build_system_prompt(self) -> str:
        """构建系统角色提示"""
        return (
            self.SYSTEM_PROMPT.format(
                ALGO_NAME=self.algo_name, FUNCTION_DESCRIPTION=self.func_description
            )
            + "\n"
            + self.COMPETITION_CONSTRAINTS
        )

    def build_task_pipeline_prompt(
        self, code: str, include_strategies: bool = True
    ) -> str:
        """
        构建任务流水线化提示词

        Args:
            code: 待优化的源代码
            include_strategies: 是否包含流水线化策略示例
        """
        prompt = self.build_system_prompt()
        prompt += "\n\n## Task: Split the following code into pipelined stages\n\n"
        prompt += (
            "The current code executes sequentially. Your goal is to split it into "
        )
        prompt += "multiple stages that can execute concurrently using HLS DATAFLOW pragma.\n\n"

        if include_strategies:
            prompt += self.TASK_PIPELINE_STRATEGIES

        if self.problem_type in self.PROBLEM_SPECIFIC_HINTS:
            prompt += "\n\n" + self.PROBLEM_SPECIFIC_HINTS[self.problem_type]

        prompt += "\n\n## Source Code:\n\n```cpp\n" + code + "\n```\n\n"

        prompt += """## Requirements:
1. Split into producer-consumer stages connected by hls::stream
2. Apply #pragma HLS DATAFLOW to top function
3. Each stage should be a separate function
4. Preserve the original function interface (do not change parameters)
5. Add appropriate STREAM depth pragmas
6. Return COMPLETE optimized code (not pseudocode)

## Output Format:
```cpp
// Your optimized code here
```
"""
        return prompt

    def build_pragma_optimization_prompt(
        self, code: str, target_pragmas: Optional[List[str]] = None
    ) -> str:
        """
        构建Pragma优化提示词

        Args:
            code: 待优化的代码
            target_pragmas: 目标Pragma列表 (如果为None则让LLM自动选择)
        """
        prompt = self.build_system_prompt()
        prompt += "\n\n## Task: Apply HLS pragmas to optimize the code\n\n"

        # 添加Pragma知识
        prompt += "## Available HLS Pragmas:\n\n"
        if target_pragmas:
            for pragma in target_pragmas:
                if pragma in self.PRAGMA_KNOWLEDGE:
                    info = self.PRAGMA_KNOWLEDGE[pragma]
                    prompt += f"### {pragma}\n"
                    prompt += f"**Description**: {info['description']}\n\n"
                    prompt += "**Use Cases**:\n"
                    for use_case in info["use_cases"]:
                        prompt += f"- {use_case}\n"
                    prompt += f"\n**Example**:\n```cpp\n{info['example']}\n```\n\n"
        else:
            prompt += (
                "(You can choose from: "
                + ", ".join(self.PRAGMA_KNOWLEDGE.keys())
                + ")\n\n"
            )

        if self.problem_type in self.PROBLEM_SPECIFIC_HINTS:
            prompt += "\n" + self.PROBLEM_SPECIFIC_HINTS[self.problem_type]

        prompt += "\n\n## Source Code:\n\n```cpp\n" + code + "\n```\n\n"

        prompt += """## Requirements:
1. Add appropriate HLS pragmas to optimize performance
2. Focus on reducing critical path (clock period) and latency
3. Consider resource constraints (LUT, DSP, BRAM)
4. DO NOT change the algorithm logic or function interfaces
5. Add comments explaining why each pragma is used
6. Return COMPLETE code with pragmas

## Output Format:
```cpp
// Your optimized code with pragmas
```
"""
        return prompt

    def build_analysis_prompt(self, synthesis_report: str) -> str:
        """
        构建综合报告分析提示词

        Args:
            synthesis_report: Vitis HLS综合报告内容
        """
        prompt = f"""## HLS Synthesis Report Analysis

You are analyzing a Vitis HLS synthesis report for {self.algo_name}.

### Evaluation Metrics:
- T_exec = Estimated_Clock_Period × Cosim_Latency
- Goal: Minimize T_exec while meeting timing (Slack ≥ 0)

### Resource Constraints:
- LUT < 53,200
- DSP < 220
- BRAM < 280

### Synthesis Report:
```
{synthesis_report}
```

### Analysis Tasks:
1. Extract key metrics:
   - Estimated Clock Period (ns)
   - Target Clock Period (ns)
   - Worst Negative Slack (WNS)
   - Latency (min/max cycles)
   - Interval (II)
   - Resource usage (LUT, FF, DSP, BRAM)

2. Identify bottlenecks:
   - Which loops have II > 1? Why?
   - Which modules consume most resources?
   - Is timing met? If not, what's the critical path?

3. Suggest optimizations:
   - Specific pragmas to reduce critical path
   - Loop transformations to improve II
   - Resource optimizations (BRAM vs LUTRAM, DSP mapping)

### Output Format:
```
## Metrics
- Estimated Clock: X.XX ns
- Target Clock: X.XX ns
- Slack: X.XX ns (PASS/FAIL)
- Latency: XXX cycles
- T_exec: X.XX × XXX = XXXX.XX

## Resources
- LUT: XXX / 53200 (X.X%)
- DSP: XX / 220 (X.X%)
- BRAM: XX / 280 (X.X%)

## Bottlenecks
1. [Function/Loop Name]: II=X, reason
2. ...

## Recommendations
1. [Specific pragma] in [location] to [achieve goal]
2. ...
```
"""
        return prompt

    def get_pragma_reference(self, pragma_name: str) -> str:
        """获取特定Pragma的参考文档"""
        if pragma_name in self.PRAGMA_KNOWLEDGE:
            info = self.PRAGMA_KNOWLEDGE[pragma_name]
            ref = f"# {pragma_name} Pragma Reference\n\n"
            ref += f"**Description**: {info['description']}\n\n"
            ref += "## Use Cases\n"
            for use_case in info["use_cases"]:
                ref += f"- {use_case}\n"
            if "parameters" in info:
                ref += f"\n## Parameters\n{info['parameters']}\n"
            ref += f"\n## Example\n```cpp\n{info['example']}\n```\n"
            return ref
        return f"Pragma {pragma_name} not found in knowledge base."


# 示例使用
if __name__ == "__main__":
    # SHA-256优化
    builder = HLSPromptBuilder("SHA-256", "cryptographic hash function", "SHA-256")

    sample_code = """
void generateMsgSchedule(ap_uint<32> W[64], const ap_uint<512> block) {
    for (int t = 0; t < 16; t++) {
        W[t] = block.range(511 - t*32, 480 - t*32);
    }
    
    for (int t = 16; t < 64; t++) {
        W[t] = sigma1(W[t-2]) + W[t-7] + sigma0(W[t-15]) + W[t-16];
    }
}
"""

    # 生成任务流水线化提示
    pipeline_prompt = builder.build_task_pipeline_prompt(sample_code)
    print("=== Task Pipeline Prompt ===")
    print(pipeline_prompt[:500] + "...\n")

    # 生成Pragma优化提示
    pragma_prompt = builder.build_pragma_optimization_prompt(
        sample_code,
        target_pragmas=["PIPELINE", "ARRAY_PARTITION", "DEPENDENCE", "BIND_OP"],
    )
    print("=== Pragma Optimization Prompt ===")
    print(pragma_prompt[:500] + "...\n")

    # 获取特定Pragma参考
    print("=== ARRAY_PARTITION Reference ===")
    print(builder.get_pragma_reference("ARRAY_PARTITION"))
