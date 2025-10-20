# 大模型辅助使用记录

## 基本信息

- **模型名称**：例如以下开源/可验证模型
  - **OpenAI 系列**：gpt-5， gpt-5 codex
  - **Anthropic 系列**：claude sonnet 4.5
- **提供方 / 访问方式**：
  - GitHub Copilot API
- **使用日期**：2025-10-19
- **项目名称**：HMAC SHA256 L1 算子优化

---

## 了解项目代码架构

### 主要用途

编写相关文档，提供代码架构的理解

### 完整 Prompt 内容

```text
你是一个对Xilinx Vitis HLS工具十分熟练的AI助手。你的任务是根据提供的代码介绍一下他的实现方案和总体架构，并回答以下问题：
1. 他的实现方案和通用的实现算法有什么不同？
2. 对于SHA256的HLS硬件实现，你有什么相关的优化建议？
```

### 模型输出摘要
<!-- 简述模型给出的主要结论、建议或代码修改方案 -->

Workspace: Collecting workspace information实现方案概览  

- HMAC 顶层通过 `xf::security::internal::hmacDataflow` 将密钥和消息流拆分成「密钥预处理→内层哈希→外层哈希」三个子流，利用 `#pragma HLS dataflow` 和多级 FIFO 实现流水化处理，支持可复用的哈希封装 `F<dataW,lW,hshW>::hash`。  
- SHA-256/224 内核在 `xf::security::internal::sha256_top` 中同样采用 dataflow，将预处理、消息扩展和压缩三个阶段拆分为 `preProcessing`、`generateMsgSchedule` 与 `sha256Digest`，并通过 `dup_strm` 复制块计数，保证各阶段流内同步。

与通用软件算法的差异  

- 端序处理在硬件流入口完成，多次显式字节翻转以适配 HLS 小端表示，而不是在压缩函数内按需转换。  
- 消息调度使用 16 字槽滑窗（循环移位数组）减少 BRAM 访问，是对公式 $W_t=\sigma_1(W_{t-2})+W_{t-7}+\sigma_0(W_{t-15})+W_{t-16}$ 的硬件重写。  
- 哈希迭代区分 SHA-224/256，只在输出阶段裁剪工作寄存器，避免重复实现。  
- HMAC 分支根据 `keyLen` 决定是否先做哈希压缩，较通用实现额外优化了密钥长度≤块长的直通路径。

SHA256 HLS 优化建议  

- 在 `preProcessing` 的 II=16 循环中利用双口 BRAM 缩短读路径，并考虑将字节翻转下沉到输入打包阶段以减少逻辑。  
- 在 `generateMsgSchedule` 中对常量 $\sigma_0,\sigma_1$ 的旋转实现使用 LUT 预取或 `ap_uint<32>` 的 `bitrotate` 内在函数，可降低组合深度。  
- 适当增大 `w_strm` 与块计数流的 FIFO 深度，缓解 dataflow 分区之间的背压，配合 `#pragma HLS bind_op` 将加法链映射到 DSP，实现目标时钟。  
- 移除 `_XF_SECURITY_PRINT` 调试开关在综合路径的影响，或用条件编译阻断，减小资源。

### 人工审核与采纳情况

---

## 代码优化实施

### 主要用途

分析baseline实现中存在的时序问题，分析可能的优化方案

### 完整 Prompt 内容

```text
请帮助我根据vitis hls报告内容，帮助我分析当前baseline实现中存在的时序问题，以及可能的优化方案
```

### 模型输出摘要

### 人工审核与采纳情况

---

## 总结

### 整体贡献度评估

### 学习收获

通过与大模型交互,学到的关键知识:

---

## 附注

- 请确保填写真实、完整的使用记录
- 如未使用大模型辅助，请在此文件中注明"本项目未使用大模型辅助"
- 评审方将参考此记录了解项目的独立性与创新性
