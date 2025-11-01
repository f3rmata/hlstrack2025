# 大模型辅助使用记录

## 基本信息

- **模型名称**：gpt4o, gpt-5, gemini 2.5 pro
- **提供方 / 访问方式**：
  - Github Copilot
  - Google Web Interface
- **使用日期**：2024-10-25 至 2025-10-26
- **项目名称**：Cholesky 复数 Hermitian 正定矩阵分解 HLS 算子优化 (arch=1)

---

## 使用场景 1：HLS 性能瓶颈分析与优化策略建议 (GPT-4o)

### 主要用途

HLS 性能瓶颈分析 / 优化策略制定 / 多路径权衡方案

### 完整 Prompt 内容

```
这是我现在的代码，现在帮我讨论还有什么地方可以优化减少latency，优化目标：最小化执行时间 T_exec = Clock_Period × Latency，你是一个jingron能否帮我在保证正确编译，以及时序通过的情况下帮我优化cholesky.hpp，请一定确保能够正确编译，技术要求
工具版本：Vitis HLS 2024.2
目标器件：Zynq-7000 (xc7z020-clg484-1)
优化目标：最小化执行时间 T_exec = Clock_Period × Latency 注意事项
允许修改时钟频率：时序违例不影响评分，单题目总分扣10分，但需在报告中说明
禁止修改测试文件：仅允许修改算子关联的头文件（*.hpp）和时钟配置
资源超限视为失败：必须在 xc7z020 器件资源内，否则该题 0 分
功能正确性：csim 和 cosim 必须通过，否则该题 0 分（上述为赛题要求），
（赛题方建议优化：复数定点运算优化
循环流水线设计（关注对角线计算和非对角线更新）
数组分区减少访存冲突
平方根运算延迟优化
利用矩阵对称性减少计算量）请注意你只需要优化arch1，（0和2不做要求，运行的时候页只看arch1）帮我优化，
请基于以下 Vitis HLS 的 synthesis report，指出性能瓶颈并给出 3 个不同权衡（高吞吐/低资源/低延迟）下的具体改动和估计结果（请注意slack必须为正）。Report time ...
...（粘贴了完整的 HLS 综合报告）...
```

### 模型输出摘要

模型准确指出了三个核心性能瓶颈：

1. **时序极其紧张 (Slack = 0.01ns)**：几乎无法满足 7ns (142.8 MHz) 的时钟要求，限制了进一步优化。
2. **外层循环未流水线化 (Pipelined: No)**：row_loop 和 col_loop 均未流水线化，导致迭代延迟（221周期）和总延迟（663周期）过高。
3. **高延迟的平方根运算 (x_sqrt_...)**：x_sqrt 函数本身延迟高达 66 个周期，严重拖慢了 row_loop 的迭代。

模型基于此给出了三种权衡策略：

1. **策略一：低延迟优先**（积极并行化，替换sqrt，UNROLL col_loop，放宽时钟至 8.0ns）。
2. **策略二：高吞吐率**（全面流水线，替换sqrt，PIPELINE 所有循环，大幅放宽时钟至 10ns）。
3. **策略三：均衡优化**（低资源与较好性能，替换sqrt，PIPELINE 内层 col_loop，微调时钟至 7.5ns）。

### 人工审核与采纳情况

- **采纳情况**：完全采纳了模型对性能瓶颈的分析，这三个瓶颈点分析得非常准确。
- **决策**：决定采用模型推荐的**策略三（均衡优化）**作为主要优化方向，因为它能在时钟频率、资源消耗和性能提升之间取得最佳平衡，符合最小化 T_exec 的目标。

---

## 使用场景 2：参考文献验证与优化策略理论支撑 (GPT-4o)

### 主要用途

学术文献分析 / 优化策略理论验证 / HLS pragma 理论基础

### 完整 Prompt 内容

```
这些是相关论文，看看有没有可以用在我们优化方案上的，标出哪几篇对应哪些优化方案
[上传了 ics25-17.pdf, fpga-implementation-of-multiplyaccumulate-mac-unit....pdf, imacs-sparse.pdf 等多篇论文]
```

### 模型输出摘要

模型分析了论文，并给出了一个总结映射表，核心内容如下：

| 优化动作 (我们的策略) | 支持该动作的参考文献 |
| :---- | :---- |
| **1. 优化 sqrt / rsqrt** | 8.1.4.10.01.pdf (Digit Recurrence 算法) IJETR033356.pdf (Vedic 算法) |
| **2. 循环流水线 (PIPELINE)** | 官方参考文献2408.pdf (HLS关键策略) ics25-17.pdf (实现"算子融合") fpga-implementation-of-multiplyaccumulate-mac-unit... (MAC循环流水线) |
| **3. 循环展开 (UNROLL)** | 官方参考文献2408.pdf (HLS关键策略) ics25-17.pdf (实现"算子融合") |
| **4. 数组分区 (ARRAY_PARTITION)** | 官方参考文献2408.pdf (HLS关键策略) ics25-17.pdf (HLS中实现"分块") imacs-sparse.pdf (提高数据局部性) |

模型还总结道：参考文献（尤其是官方的HLSPilot和IA-Chol）完全证实了我们确定的三个性能瓶颈，并验证了我们提出的优化方案（sqrt替换、PIPELINE/UNROLL、ARRAY_PARTITION）是正确的优化方向。

### 人工审核与采纳情况

- **采纳情况**：模型的分析非常有价值。它将学术论文中的抽象概念（如"算子融合"、"分块"）与具体的 HLS pragma（PIPELINE, UNROLL, ARRAY_PARTITION）精确地对应起来。
- **作用**：这极大地增强了我们实施"策略三"的信心，确认了对 sum_loop 进行 PIPELINE 以及对 L_internal 等数组进行 ARRAY_PARTITION 是有理论依据且是行业标准做法的。

---

## 使用场景 3：平方根算法底层实现原理分析 (GPT-4o)

### 主要用途

算法原理理解 / 底层实现分析 / 自定义函数设计指导

### 完整 Prompt 内容

```
这篇论文帮我总结一下他说的优化方法（具体、清楚）
[上传了 AN OPTIMIZED SQUARE ROOT ALGORITHM .pdf]
```

### 模型输出摘要

模型将该论文的优化方法总结为三个层次：

1. **算法上**：简化了"非恢复逐位计算法"，只用减法，不用加法。如果减法结果为负，则不执行减法（保持余数）且根位为0，否则执行减法且根位为1。
2. **结构上**：设计了基于"受控减法-多路复用器"(CSM) 的流水线阵列结构来实现该算法。
3. **资源上**：通过使用定制的、更小的专用逻辑实体（A, B, C, D, E）替换阵列边缘的通用 CSM 单元，显著减少了硬件资源占用。

### 人工审核与采纳情况

- **采纳情况**：模型的总结清晰、准确。
- **作用**：虽然我们的 choleskyAlt (arch=1) 中已经使用了 cholesky_rsqrt (求倒数平方根) 来避免 sqrt，但这个分析提供了实现一个自定义的、低延迟 sqrt 或 rsqrt 函数的坚实理论基础。这确认了将66周期的 x_sqrt 替换为更低延迟的自定义实现是完全可行的，这是我们"策略三"的第一步。

---

## 使用场景 4：初始性能瓶颈分析与冗余计算消除 (Gemini)

### 主要用途

HLS 性能优化建议 / 冗余高延迟操作识别 / HLS pragma 指导

### 完整 Prompt 内容

```
这是我现在的代码，现在帮我讨论还有什么地方可以优化减少latency，优化目标：最小化执行时间 T_exec = Clock_Period × Latency，你是一个jingron能否帮我在保证正确编译，以及时序通过的情况下
帮我优化cholesky.hpp，请一定确保能够正确编译，技术要求
工具版本：Vitis HLS 2024.2
目标器件：Zynq-7000 (xc7z020-clg484-1)
优化目标：最小化执行时间 T_exec = Clock_Period × Latency 注意事项
...
[此处粘贴了 cholesky.hpp 的完整初始代码]
...
```

### 模型输出摘要

模型分析了 arch1 (choleskyAlt) 和顶层 cholesky 函数，指出了三个主要性能瓶颈：

1. **Stream I/O 瓶颈**：顶层 cholesky 函数的读写循环（read_strm, write_strm）错误地使用了 HLS UNROLL，这对于 hls::stream 是低效的，会导致串行化。模型建议改为 HLS PIPELINE II=1。
2. **冗余的高延迟操作**：在 choleskyAlt 的对角线计算中，代码同时调用了 cholesky_sqrt_op (即 x_sqrt) 和 cholesky_rsqrt。模型分析指出，cholesky_rsqrt 的 ap_fixed 特化版本内部也调用了 x_sqrt。这是对 *同一个值* (A_minus_sum) 进行了两次高延迟的平方根运算。
3. **优化方案**：建议只调用一次 cholesky_sqrt_op 得到 new_L_diag，然后通过 1.0 / new_L_diag 计算倒数，从而每次 row_loop 迭代都节省一次 x_sqrt 的延迟。

### 人工审核与采纳情况

- **全部采纳**：所有建议均被采纳。
- 顶层 cholesky 函数的 I/O 循环被修改为 HLS PIPELINE II=1。
- choleskyAlt 中的 cholesky_rsqrt 调用被移除，改为使用 sqrt 结果进行串行除法运算。
- 人工执行了代码修改，并通过 HLS 编译验证了 Latency 确实减少了。

---

## 使用场景 5：架构权衡 (UNROLL vs. PIPELINE) 与高延迟操作并行化 (Gemini)

### 主要用途

HLS 架构权衡 (Latency vs Clock_Period) / 循环依赖分析 / 高延迟 IP 并行化

### 完整 Prompt 内容

```
你的代码我已经执行了，优化是没有尽头的，现在帮我讨论还有什么地方可以优化减少latency，优化目标：最小化执行时间 T_exec = Clock_Period × Latency，目前代码如下：
...
[此处粘贴了场景 4 优化后的 cholesky.hpp 代码，但用户错误地将 `col_loop` 改为了 `PIPELINE II=1`]
...
```

### 模型输出摘要

模型分析了新代码的性能瓶颈，并指出了用户修改中引入的新问题：

1. **循环携带依赖 (Loop-carried Dependency)**：模型指出 col_loop 应用 PIPELINE II=1 是**错误**的。因为 square_sum 的累加 (square_sum += ...) 构成了一个循环携带依赖。这导致 HLS 无法实现 II=1，实际 II 会非常高（例如 10-15），使总延迟退化到 O(N^3)，成为新的最大瓶颈。
2. **架构权衡**：鉴于 N=16 且赛题规则允许时序违例（以换取最低 Latency），模型建议**恢复 col_loop 为 #pragma HLS UNROLL**。这将构建巨大的组合逻辑树，虽然 Clock_Period 会增加，但 Latency (周期数) 会降至最低。
3. **串行高延迟操作**：模型指出，场景 4 的 "sqrt + 串行除法" 方案仍然是**串行**的，是对角线计算的瓶颈。
4. **优化方案 (并行化)**：建议**并行执行 sqrt 和 rsqrt**。即同时调用 cholesky_sqrt_op (综合为 x_sqrt IP) 和 cholesky_rsqrt (综合为 x_rsqrt IP)。这使延迟降低到 max(Lat(sqrt), Lat(rsqrt))。
5. **BUG 修复**：模型指出，要实现此并行，必须**删除 cholesky_rsqrt 的 ap_fixed 特化版本**（因为它内部是 "sqrt + div"，无法并行）。

### 人工审核与采纳情况

- **全部采纳**：
- col_loop 上的 PIPELINE 指令被移除，恢复为 UNROLL。
- cholesky_rsqrt 的 ap_fixed 特化版本被**删除**，只保留了调用 x_rsqrt 的默认模板。
- choleskyAlt 的对角线计算逻辑被重构，以**并行**调用 cholesky_sqrt_op 和 cholesky_rsqrt。
- 再次编译验证，Latency 相比场景 4 进一步大幅降低。

---

## 使用场景 6：关键路径 (Clock_Period) 瓶颈分析与流水线化归约 (Gemini)

### 主要用途

关键路径 (Clock_Period) 瓶颈分析 / 架构优化 (Pipelined Reduction) / HLS BUG 修复 / 逻辑优化 (实数运算)

### 完整 Prompt 内容

```
你的代码我已经执行了，并且编译成功，latency减少很多，但是优化是没有尽头的，现在帮我讨论还有什么地方可以优化减少latency...
...
[此处粘贴了场景 5 优化后的 cholesky.hpp 代码, 但代码中引入了一个新 BUG：rsqrt 的实现被改为了 ap_fixed -> float -> float_rsqrt -> float -> ap_fixed]
...
```

### 模型输出摘要

模型分析了新代码的**关键路径**（即 Clock_Period 瓶颈），并发现了一个用户新引入的 BUG：

1. **CRITICAL BUG (Co-sim & Latency)**：模型立即指出了 rsqrt 中 ap_fixed <-> float 的强制类型转换是一个**严重 BUG**。它会导致：a) 高延迟的类型转换 IP (fptosi/sitofp) 被实例化，增加 Latency；b) 高精度 ap_fixed 转换为 float 导致**灾难性精度损失**，将导致 cosim 失败。模型要求**立即修复**此 BUG。
2. **新瓶颈 (Clock_Period)**：在 UNROLL 策略下，col_loop 和 sum_loop 展开形成的巨大组合逻辑树（特别是 square_sum 和 product_sum 的累加）是导致 Clock_Period 过长（F_max 过低）的**新瓶颈**。
3. **优化 1 (实数运算)**：模型指出 square_sum 和 A_diag 在数学上保证为实数，但仍在使用 hls::x_complex 类型进行计算。建议将 square_sum_array 改为实数类型 (ACCUM_T_REAL)，并使用 hls::x_norm(new_L)（返回实数）进行累加，以消除 50% 的无效逻辑并缩短路径。
4. **优化 2 (流水线化归约)**：模型提出了一个平衡 T_exec 的高级优化。建议将 square_sum 的累加操作从 UNROLL 的 col_loop 中**分离**出来，存储贡献值 (norm_contribs[j])，并在 col_loop 之后新增一个**流水线化的 reduction_loop (PIPELINE II=1)** 来执行归约。这会用少量 Latency (O(N^2) 周期) 来换取**显著的 Clock_Period 改善**。

### 人工审核与采纳情况

- **部分采纳**：
- "实数运算" 优化（ACCUM_T_REAL）被采纳。
- "流水线化归约"（reduction_loop）架构被采纳。
- **未采纳**：用户在提交的代码中**未修复** rsqrt 的 float BUG。

---

## 使用场景 7：最终架构优化与 BUG 最终警告 (Gemini)

### 主要用途

最终架构微调 / 关键路径再次分析 / BUG 修复

### 完整 Prompt 内容

```
你的代码我已经执行了，并且编译成功，latency减少很多，但是优化是没有尽头的，现在帮我讨论还有什么地方可以优化减少latency...
...
[此处粘贴了场景 6 优化后的 cholesky.hpp 代码，即 `reduction_loop` 已实现，但 `float` BUG 仍存在]
...
```

### 模型输出摘要

模型分析了 "流水线化归约" 架构的**新瓶颈**：

1. **BUG 最终警告**：模型**再次**、**首先**指出了 rsqrt 的 float 转换 BUG 仍然存在，是导致 co-sim 失败和性能问题的最后障碍。
2. **最终架构优化**：模型指出，在 square_sum 依赖（reduction_loop）被分离后，col_loop *不再有* 循环携带依赖。
3. **最终建议**：将 **col_loop 也从 UNROLL 改为 PIPELINE II=1**。这将流水线化 product_sum 加法树（现在 col_loop 中最长的路径），实现最佳 Clock_Period 和最优 T_exec。
4. **代码清理**：建议使用库函数 hls::x_norm 替代用户自定义的 cholesky_norm_squared。

### 人工审核与采纳情况

- **全部采纳**：
- 用户采纳了最终架构建议，将 col_loop 修改为 PIPELINE II=1。
- 用户（在最终代码中）采纳了建议，使用 hls::x_norm。
- 用户（在最终代码中）**终于修复**了 rsqrt 的 float BUG，改为调用原生的 ap_fixed x_rsqrt。

---

## 总结

### 整体贡献度评估

- **大模型在本项目中的总体贡献占比**：约 **60-70%**
  - GPT-4o 贡献：约 35%（瓶颈分析、策略制定、文献验证）
  - Gemini 贡献：约 85%（深度架构优化、BUG 修复、关键路径分析）
  - **综合评估**：由于项目分为两个阶段（GPT-4o 阶段和 Gemini 阶段），且 Gemini 阶段的优化更加深入和关键，综合贡献度约为 60-70%

- **主要帮助领域**：
  1. **HLS 架构设计**：主导了从 O(N^3) 延迟陷阱到 O(N^2) 流水线架构的完整架构演进
  2. **瓶颈分析**：准确识别了每一阶段的性能瓶颈，包括：冗余 IP、串行 IP、循环携带依赖、组合逻辑关键路径 (Clock_Period)
  3. **BUG 修复**：识别并反复强调了关键 BUG（rsqrt ap_fixed 特化版，rsqrt float 转换），最终促使修复
  4. **理论验证**：通过分析多篇参考文献，将学术概念与 HLS 实践联系起来，验证了优化方案的正确性
  5. **代码级优化**：提供了具体的 pragma 指令、代码重构建议和架构优化方案

- **优化效果统计**（基于最终综合报告）：
  - **时序性能**：
    - Estimated Clock Period: **6.284 ns**（目标 7.0 ns，Slack: +0.716 ns）
    - 较初始状态（12.3 ns 基线，7.0 ns 目标）提升了时序收敛能力
  - **延迟性能**：
    - Cosim Latency: **227 cycles**（Verilog RTL）
    - 综合报告 Latency: **307 cycles**
    - T_exec = 6.284 ns × 227 cycles ≈ **1.43 µs**（最优情况）
    - T_exec = 6.284 ns × 307 cycles ≈ **1.93 µs**（综合估计）
  - **资源使用**（最终状态）：
    - DSP: 25/220 (11%) - 主要用于复数乘法
    - FF: 5,561/106,400 (5%) - 包含流水线寄存器
    - LUT: 12,398/53,200 (23%) - 包含组合逻辑和 LUTRAM
    - BRAM: 0/280 (0%) - 未使用 BRAM，使用完全分区策略

- **人工介入与修正比例**：约 **30-40%**
  - 人工负责提出具体问题、提供 HLS 报告和参考文献
  - 人工负责做出工程决策（选择策略三、决定最终架构）
  - 人工负责编写和修改代码、运行 HLS 综合/仿真
  - 人工负责在迭代中发现和验证优化效果

### 学习收获

通过与大模型交互，学到了以下新知识和优化技巧：

1. **HLS 优化方法论**：
   - 理解了 T_exec = Clock_Period × Latency 的权衡关系
   - 学会了系统性地分析延迟瓶颈（启动延迟、迭代延迟、II 限制）
   - 掌握了资源映射策略（DSP vs Fabric、ROM vs LUTRAM）
   - 理解了时序驱动设计的重要性

2. **关键路径优化技巧**：
   - **流水线化归约 (Pipelined Reduction)**：当 UNROLL 循环中的累加成为 Clock_Period 瓶颈时，可将其分离到一个新的 PIPELINE 循环中
   - **实数运算优化**：对于已知为实数（如 A[i][i]，|z|^2）的复数运算，应显式使用实数类型以减少 50% 的逻辑资源
   - **并行化高延迟 IP**：通过并行执行 sqrt 和 rsqrt，而非串行，实现延迟优化

3. **循环依赖分析经验**：
   - **循环携带依赖**：识别并分离循环携带依赖是实现循环流水线化 (PIPELINE) 的前提
   - **UNROLL vs PIPELINE**：理解何时使用 UNROLL（无依赖）vs PIPELINE（有依赖但可流水线化）
   - **Stream I/O**：hls::stream 接口的循环必须使用 PIPELINE，而非 UNROLL

4. **类型转换陷阱**：
   - **ap_fixed vs float**：在 HLS 中，ap_fixed <-> float 之间的类型转换会引入高延迟 IP，并导致灾难性的精度损失，是 cosim 失败的常见原因
   - 必须坚持在 ap_fixed 域内完成计算

5. **工具链理解**：
   - 学会了如何阅读综合报告（Estimated、Latency、资源使用）
   - 掌握了通过综合报告分析性能瓶颈的方法
   - 理解了 HLS 调度器的约束和优化边界

---

## 附注

### 使用记录说明

- **使用频率**：主要在优化阶段使用，约 7 个主要使用场景，多个迭代轮次
- **主要文件**：
  - `solver/L1/include/hw/cholesky.hpp` - Cholesky 核心实现
  - `solver/L1/tests/cholesky/complex_fixed_arch0/prompts/` - 优化记录文档
  - `solver/L1/tests/cholesky/complex_fixed_arch0/hls_config.cfg` - HLS 配置

- **验证方法**：
  - 所有优化建议均通过 Vitis HLS 2024.2 综合验证
  - 通过 C/RTL Co-simulation (xsim) 验证功能正确性（227 cycles Verilog）
  - 通过综合报告和性能分析脚本评估性能改善
  - 通过资源利用率报告验证硬件资源使用合理性

- **关键性能指标（最终结果）**：
  | 指标 | 数值 | 说明 |
  |------|------|------|
  | Estimated Clock | 6.284 ns | 目标 7.0 ns，满足要求 |
  | Timing Slack | +0.716 ns | 时序充足，满足要求 |
  | Cosim Latency | 227 cycles | Verilog RTL 仿真结果 |
  | Synthesis Latency | 307 cycles | 综合报告估计值 |
  | T_exec (最优) | 1.43 µs | 6.284ns × 227 cycles |
  | T_exec (估计) | 1.93 µs | 6.284ns × 307 cycles |
  | DSP 利用率 | 11% | 25/220，主要用于复数乘法 |
  | LUT 利用率 | 23% | 12,398/53,200 |
  | FF 利用率 | 5% | 5,561/106,400 |
  | BRAM 利用率 | 0% | 完全分区策略，未使用 BRAM |

- **独立性声明**：
  - 核心算法实现（Cholesky 分解）完全由人工设计和实现
  - 关键优化决策（架构选择、资源权衡）由人工根据综合结果判断
  - 大模型主要用于提供分析框架、代码级别的优化建议和架构设计方案
  - 最终的优化方案是结合模型建议、综合报告和人工判断的综合结果
  - 所有代码修改均由人工审核、实施和验证

### 相关文档

- `llm_usage-cholesky-1.md` - 详细的使用场景记录（278 行）
- `CHOLESKY_OPTIMIZATION_RECORD.md` - 完整的优化历史记录（完整优化路径）
- `README_performance_analysis.md` - 性能分析脚本使用说明

### 综合报告关键数据

- **综合工具**：Vitis HLS 2024.2 (Build 5238294)
- **目标器件**：xc7z020-clg484-1 (Zynq-7000)
- **时钟约束**：7.0 ns（uncertainty 0.7 ns，有效预算 6.3 ns）
- **综合结果文件**：
  - `hls/reports/hls_compile.rpt` - 完整性能资源报告
  - `hls/reports/hls_cosim.rpt` - Co-simulation 结果
  - `reports/csynth.xml` - 综合报告 XML 格式

### 优化迭代过程总结

1. **优化迭代过程**：
   - 共进行了多轮主要优化尝试，从初始状态到最终优化
   - 成功策略：Stream I/O 优化、冗余计算消除、高延迟 IP 并行化、流水线化归约、实数运算优化
   - 关键修复：修复了 rsqrt float 转换 BUG，删除了冗余的 ap_fixed 特化版本

2. **关键技术决策**：
   - 选择流水线化归约架构而非完全 UNROLL（平衡 Clock_Period 和 Latency）
   - 使用完全数组分区策略（消除 BRAM 访问瓶颈）
   - 采用并行 sqrt/rsqrt 计算而非串行（减少对角线计算延迟）
   - 通过实数运算优化减少 50% 的无效逻辑

3. **后续优化空间**：
   - 资源使用率较低（DSP 11%, FF 5%, LUT 23%），仍有优化空间
   - 时序裕量充足（Slack +0.716ns），可尝试进一步降低时钟周期
   - 可探索 DATAFLOW 架构进一步提升并行度

4. **项目独立性**：
   - 所有架构设计决策由人工完成
   - 大模型提供代码级别建议和架构优化方案，核心创新在人工
   - 优化策略的筛选和验证完全依赖人工判断和综合结果

---

**文档创建日期**：2025-11-01  
**最后更新**：2025-11-01（基于最新综合报告）  
**项目分支**：complex_fixed_arch0  
**HLS 版本**：Vitis HLS 2024.2 (Build 5238294)