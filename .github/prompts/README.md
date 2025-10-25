# HLS优化提示词库使用指南

本目录包含用于GitHub Copilot辅助HLS代码优化的提示词生成工具。

## 📁 文件结构

```
.github/prompts/
├── README.md                          # 本文件
├── hls_optimization_prompts.py        # 提示词生成器核心库
└── hls.prompt.md                      # 通用HLS优化提示词

.github/scripts/
└── optimize_with_copilot.py           # 自动化优化脚本
```

## 🚀 快速开始

### 1. 安装依赖

```bash
# 无需额外依赖，使用Python 3.7+标准库
python3 --version  # 确认Python版本
```

### 2. 使用方式

#### 方式A: 交互式优化（推荐）

```bash
cd /home/fermata/Development/FPGA/hlstrack2025

# SHA-256优化
python3 .github/scripts/optimize_with_copilot.py --problem sha256

# LZ4优化
python3 .github/scripts/optimize_with_copilot.py --problem lz4

# Cholesky优化
python3 .github/scripts/optimize_with_copilot.py --problem cholesky
```

交互式菜单会引导你：

1. 生成任务流水线化提示
2. 生成Pragma优化提示
3. 分析综合报告
4. 查看Pragma参考文档

#### 方式B: 命令行直接生成

**生成任务流水线化提示**：

```bash
python3 .github/scripts/optimize_with_copilot.py \
    --problem sha256 \
    --stage pipeline \
    --output .github/prompts/sha256_pipeline.md
```

**生成Pragma优化提示（针对特定函数）**：

```bash
python3 .github/scripts/optimize_with_copilot.py \
    --problem sha256 \
    --stage pragma \
    --function generateMsgSchedule \
    --pragmas PIPELINE,ARRAY_PARTITION,DEPENDENCE \
    --output .github/prompts/sha256_pragma_msg_schedule.md
```

**分析综合报告**：

```bash
# 自动查找报告
python3 .github/scripts/optimize_with_copilot.py \
    --problem sha256 \
    --stage analysis

# 指定报告路径
python3 .github/scripts/optimize_with_copilot.py \
    --problem sha256 \
    --stage analysis \
    --report security/L1/tests/sha224_256/sha256/hls/hls/syn/report/csynth.rpt
```

#### 方式C: 在Python代码中使用

```python
from hls_optimization_prompts import HLSPromptBuilder

# 创建构建器
builder = HLSPromptBuilder("SHA-256", "cryptographic hash function")

# 读取源代码
with open("security/L1/include/xf_security/sha256.hpp") as f:
    code = f.read()

# 生成任务流水线化提示
pipeline_prompt = builder.build_task_pipeline_prompt(code)

# 生成Pragma优化提示
pragma_prompt = builder.build_pragma_optimization_prompt(
    code, 
    target_pragmas=["PIPELINE", "ARRAY_PARTITION", "DEPENDENCE"]
)

# 保存提示词
with open("my_prompt.md", "w") as f:
    f.write(pipeline_prompt)
```

## 📚 核心功能

### 1. HLSPromptBuilder 类

提供三个核心方法：

#### `build_task_pipeline_prompt(code, include_strategies=True)`

生成任务流水线化优化提示，包括：

- 4种流水线化策略示例
- 问题特定的优化提示（SHA-256/LZ4/Cholesky）
- DATAFLOW pragma使用指南

**示例输出结构**：

```
系统提示 (角色定义 + 比赛约束)
  ↓
任务说明 (拆分为dataflow stages)
  ↓
流水线化策略 (4种拆分模式 + 代码示例)
  ↓
问题特定提示 (如SHA-256的ring buffer优化)
  ↓
源代码
  ↓
输出要求 (完整代码 + stream连接)
```

#### `build_pragma_optimization_prompt(code, target_pragmas=None)`

生成Pragma优化提示，包括：

- 10种关键Pragma的详细文档
- 每个Pragma的使用场景、参数、示例
- 问题特定的优化检查清单

**支持的Pragmas**：

- `DATAFLOW` - 任务级流水线
- `PIPELINE` - 循环/函数流水线
- `UNROLL` - 循环展开
- `ARRAY_PARTITION` - 数组分区
- `DEPENDENCE` - 依赖控制
- `BIND_OP` - 操作绑定到DSP/LUT
- `INLINE` - 函数内联
- `STREAM` - 数组流式化
- `RESOURCE` - 资源指定
- `LOOP_FLATTEN` - 循环扁平化

#### `build_analysis_prompt(synthesis_report)`

生成综合报告分析提示，自动提取：

- 关键性能指标（时钟周期、延迟、II）
- 资源使用情况（LUT/DSP/BRAM）
- 时序违例（Slack）
- 瓶颈识别与优化建议

### 2. 问题特定优化知识

针对三个比赛问题的专门优化策略：

#### SHA-256

- Ring buffer消息调度（W[16]而非W[64]）
- DSP映射的宽加法器（33+位）
- 移除过度约束的latency pragma
- Sigma/Ch/Maj函数内联

#### LZ4 Compress

- 双端口RAM的hash table
- 假依赖消除（hash_table数组）
- 流式输入/输出接口
- 滚动hash计算流水线化

#### Cholesky

- 复数运算DSP映射
- 矩阵循环分区（cyclic factor=4）
- 三角循环的部分展开
- 列更新与矩阵更新并行化

## 🔍 使用GitHub Copilot的最佳实践

### 1. 在VS Code中使用生成的提示

1. **生成提示词文件**：

   ```bash
   python3 .github/scripts/optimize_with_copilot.py --problem sha256 --stage pipeline -o prompt.md
   ```

2. **打开目标源文件**：

   ```bash
   code security/L1/include/xf_security/sha256.hpp
   ```

3. **使用Copilot Chat**：
   - 打开Copilot Chat侧边栏（Ctrl+Shift+I）
   - 复制`prompt.md`的内容到Chat
   - 或使用`@workspace`引用文件：`@workspace 请根据prompt.md优化当前文件`

4. **审查并应用建议**：
   - Copilot会生成优化后的代码
   - 仔细审查每个pragma的位置和参数
   - 逐步应用并测试每个改动

### 2. 迭代优化流程

```
┌─────────────────────────────────────────┐
│ 1. 生成任务流水线化提示                │
│    python optimize_with_copilot.py      │
│    --problem sha256 --stage pipeline    │
└──────────────┬──────────────────────────┘
               ↓
┌─────────────────────────────────────────┐
│ 2. 在Copilot中应用提示，拆分函数       │
│    添加hls::stream连接各stage          │
└──────────────┬──────────────────────────┘
               ↓
┌─────────────────────────────────────────┐
│ 3. 运行HLS综合                          │
│    cd security/L1/tests/sha224_256/sha256│
│    vitis_hls --config hls_config.cfg    │
└──────────────┬──────────────────────────┘
               ↓
┌─────────────────────────────────────────┐
│ 4. 分析综合报告                         │
│    python optimize_with_copilot.py      │
│    --problem sha256 --stage analysis    │
└──────────────┬──────────────────────────┘
               ↓
┌─────────────────────────────────────────┐
│ 5. 生成Pragma优化提示（针对瓶颈）     │
│    --function generateMsgSchedule       │
│    --pragmas PIPELINE,DEPENDENCE        │
└──────────────┬──────────────────────────┘
               ↓
┌─────────────────────────────────────────┐
│ 6. 在Copilot中应用pragma，微调参数    │
└──────────────┬──────────────────────────┘
               ↓
┌─────────────────────────────────────────┐
│ 7. 重新综合并验证                       │
│    make run CSIM=1 CSYNTH=1 COSIM=1     │
└──────────────┬──────────────────────────┘
               ↓
         满足要求？ ──No──> 返回步骤4
               │
              Yes
               ↓
         提交优化结果
```

### 3. 提示词工程技巧

**DO**：

- ✅ 提供完整的上下文（算法描述、约束、示例）
- ✅ 使用具体的代码示例而非抽象描述
- ✅ 明确输出格式（完整代码 vs 伪代码）
- ✅ 分阶段优化（先结构后细节）
- ✅ 引用问题特定的优化清单

**DON'T**：

- ❌ 一次性要求太多改动（分步骤进行）
- ❌ 假设Copilot了解FPGA约束（明确说明）
- ❌ 接受所有建议而不验证（人工审查很重要）
- ❌ 忽略功能正确性（必须通过csim/cosim）

## 📊 预期结果示例

### SHA-256优化前后对比

**优化前**：

```cpp
void generateMsgSchedule(ap_uint<32> W[64], ...) {
    #pragma HLS latency max=65  // 过于严格
    for (int t = 16; t < 64; t++) {
        W[t] = sigma1(W[t-2]) + W[t-7] + ...;  // 假依赖
    }
}
```

**Copilot优化后**：

```cpp
void generateMsgSchedule(hls::stream<ap_uint<32>>& msg_stream, 
                        ap_uint<32> W[16]) {  // Ring buffer
    #pragma HLS ARRAY_PARTITION variable=W complete
    
    for (int t = 0; t < 16; t++) {
        #pragma HLS PIPELINE II=1
        W[t] = msg_stream.read();
    }
    
    for (int t = 16; t < 64; t++) {
        #pragma HLS PIPELINE II=1
        #pragma HLS DEPENDENCE variable=W inter false  // 消除假依赖
        W[t % 16] = sigma1(W[(t-2) % 16]) + W[(t-7) % 16] + ...;
    }
}
```

**改进**：

- Clock Period: 4.5ns → 3.2ns (↓29%)
- Latency: 850 cycles → 680 cycles (↓20%)
- T_exec: 3825 → 2176 (↓43% 🎯)

## 🛠️ 高级用法

### 1. 自定义Pragma知识库

编辑`hls_optimization_prompts.py`中的`PRAGMA_KNOWLEDGE`字典：

```python
PRAGMA_KNOWLEDGE = {
    "MY_PRAGMA": {
        "description": "...",
        "use_cases": ["场景1", "场景2"],
        "parameters": "param1=<val>, param2=<val>",
        "example": """
```cpp
#pragma HLS MY_PRAGMA param1=value
```

"""
    }
}

```

### 2. 添加新问题类型

在`optimize_with_copilot.py`中的`PROBLEM_CONFIG`添加：

```python
PROBLEM_CONFIG = {
    "my_problem": {
        "name": "My Algorithm",
        "description": "algorithm description",
        "test_path": "path/to/test",
        "header_path": "path/to/header.hpp",
        "key_functions": ["func1", "func2"]
    }
}
```

在`hls_optimization_prompts.py`的`PROBLEM_SPECIFIC_HINTS`添加优化提示。

### 3. 批量处理多个函数

```bash
for func in generateMsgSchedule sha256_iter preProcessing; do
    python3 .github/scripts/optimize_with_copilot.py \
        --problem sha256 \
        --stage pragma \
        --function $func \
        --output prompts/sha256_${func}_pragma.md
done
```

## 📝 日志记录

为了满足比赛要求，建议记录所有LLM交互：

```bash
# 创建prompts目录记录
mkdir -p security/L1/tests/sha224_256/sha256/prompts

# 保存每次优化的提示词和结果
python3 .github/scripts/optimize_with_copilot.py \
    --problem sha256 \
    --stage pragma \
    --output security/L1/tests/sha224_256/sha256/prompts/iteration1_pragma.md

# 手动记录Copilot的输出到llm_usage.md
```

## 🔗 相关资源

- [HLSPilot原始项目](../../../HLSPilot/)
- [比赛评分细则](../../../命题式基础赛道初赛评分细则.md)
- [Vitis HLS用户指南](https://docs.xilinx.com/r/en-US/ug1399-vitis-hls)
- [GitHub Copilot文档](https://docs.github.com/en/copilot)

## 💡 常见问题

**Q: Copilot生成的代码不能直接编译？**
A: 这是正常的。Copilot提供的是优化思路，需要人工审查并调整到符合项目的具体API和数据类型。

**Q: 如何判断哪些pragma应该应用？**
A: 使用分析模式查看综合报告，识别高II的循环、资源瓶颈、时序违例，然后针对性地应用pragma。

**Q: 优化后功能不正确怎么办？**
A: 立即回退改动！逐步应用每个pragma并在每步运行`make run CSIM=1`验证功能。

**Q: 生成的提示词太长了？**
A: 可以设置`include_strategies=False`关闭策略示例，或只针对特定函数生成提示。

## 🤝 贡献

欢迎改进本工具集！可以：

- 添加更多Pragma文档
- 完善问题特定的优化策略
- 提供实际优化案例
- 改进提示词模板

---

**Happy Optimizing! 🚀**
