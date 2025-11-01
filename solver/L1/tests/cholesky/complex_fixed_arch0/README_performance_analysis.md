# Cholesky 性能分析脚本使用说明

## 概述
`analyze_cholesky_performance.sh` 是为 Cholesky 分解算子创建的性能分析脚本，参考了 HMAC SHA256 和 LZ4 压缩器的分析脚本。

## 功能特性
- **时钟分析**: 提取目标时钟、估计时钟周期、计算时序裕量
- **延迟分析**: 从 CoSim 报告中提取实际延迟信息
- **执行时间计算**: 计算总执行时间 (T_exec = 时钟周期 × 延迟)
- **资源利用率**: 显示 DSP、FF、LUT 的使用情况
- **算法特性**: 分析 Cholesky 分解的复杂度特点
- **优化建议**: 提供时序和延迟优化建议
- **评分预估**: 基于假设基线计算竞赛得分

## 使用方法
```bash
# 在 cholesky 测试目录中运行
cd solver/L1/tests/cholesky/complex_fixed_arch0
./analyze_cholesky_performance.sh
```

## 依赖文件
脚本需要以下文件存在：
- `hls/reports/hls_compile.rpt` - HLS 综合报告
- `hls/reports/hls_cosim.rpt` - CoSim 仿真报告

## 输出示例
脚本会输出详细的性能分析报告，包括：
1. 时钟约束信息
2. 延迟信息  
3. 执行时间计算
4. 资源利用率
5. Cholesky 算法特性分析
6. 优化空间分析
7. 下一步行动建议
8. 竞赛评分预估

## 关键指标
- **Estimated Clock Period**: 2.149 ns
- **CoSim Latency**: 227 cycles
- **T_exec**: 487.823 ns
- **Slack**: 4.151 ns (时序满足)
- **资源使用**: DSP 25(11%), FF 5561(5%), LUT 12398(23%)

## 优化建议
- 当前时序裕量充裕，可尝试降低时钟周期
- 重点关注复数乘法器和开方运算的优化
- 考虑定点数优化和数据流并行性

## 注意事项
- 脚本中的基线数据 (T_baseline, T_best) 是假设值，需要根据实际竞赛数据调整
- 目标时钟周期 (7.0 ns) 是假设值，需要根据实际配置调整
- 评分计算仅供参考，实际得分需要官方基线数据
