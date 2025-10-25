# Vitis HLS Competition - AI Agent Instructions

## Project Context

This is a **Vitis HLS L1 algorithm optimization competition** targeting Zynq-7000 (xc7z020-clg484-1). The goal is to minimize `T_exec = Estimated_Clock_Period × Cosim_Latency` while maintaining functional correctness.

### Three Competition Problems
1. **SHA-256**: `security/L1/tests/sha224_256/sha256/`
2. **LZ4 Compress**: `data_compression/L1/tests/lz4_compress/`
3. **Cholesky (Complex)**: `solver/L1/tests/cholesky/complex_fixed_arch0/`

## Critical Architecture Patterns

### Two-Track Build System
Each test has **dual configuration paths** (choose one, **NOT both**):
- **Legacy**: `run_hls.tcl` (used with `vitis_hls -f run_hls.tcl`)
- **Modern** ✅: `hls_config.cfg` (used with `vitis_hls --config hls_config.cfg`)

⚠️ **The active config is determined by how you invoke Vitis HLS**, not by which file exists. Check `hls/hls/config.cmdline` to see which was actually used.

### Clock Configuration Rules
- Modify clock period in the **active config file** (not both)
- Clock uncertainty is **fixed at 10%** of target period (cannot modify)
- Slack formula: `Slack = (Target × 0.9) - Estimated`
- Timing violations ≤ 0 deduct **10 points** per problem but still score

### Evaluation Metrics
```
T_exec = Estimated_Clock_Period × Cosim_Latency
Score = 100 × (T_baseline - T_student) / (T_baseline - T_best) - timing_penalty
```

## HLS Optimization Strategy

### L1 Dataflow Architecture (in `L1/include/xf_security/`, `L1/include/hw/`, etc.)
- Top function uses `#pragma HLS DATAFLOW` to pipeline major stages
- Stream FIFOs (`hls::stream`) connect producers/consumers
- **Only modify `.hpp` headers** in algorithm implementations (never test files)

### Critical Path Reduction Techniques
1. **Balance adder trees**: Split multi-operand additions across pipeline stages
2. **DSP mapping**: Use `#pragma HLS BIND_OP variable=X op=add impl=dsp` for 33+ bit additions
3. **Array partitioning**: `#pragma HLS ARRAY_PARTITION variable=W complete` for parallel access
4. **Loop pipelining**: `#pragma HLS PIPELINE II=1` for throughput
5. **Dependence directives**: `#pragma HLS DEPENDENCE variable=X inter false` when safe

### SHA-256 Specific Optimizations (Example)
- Message schedule uses **modulo-indexed ring buffer** (16-word window, not shift array)
- Round function arithmetic staged into 5-8 DSP adders (see `sha256_iter`)
- `generateMsgSchedule` must avoid latency constraints (`#latency max=65` removed)

## Development Workflow

### Running Synthesis & Simulation
```bash
cd security/L1/tests/hmac/sha256  # or other test path
vitis_hls --config hls_config.cfg  # preferred method
# OR: vitis_hls -f run_hls.tcl
```

### Performance Analysis Script
After synthesis/cosim, run:
```bash
./analyze_performance.sh  # auto-extracts Estimated, Latency, T_exec
```

### Report Locations
- **C Synthesis**: `hls/hls/syn/report/*_csynth.rpt` (Timing Summary, resources)
- **Co-simulation**: `hls/reports/hls_cosim.rpt` (latency cycles)
- **Bind operations**: `hls/reports/hls_compile.rpt` (operator mapping)

## Submission Requirements

### Directory Structure (preserve exactly)
```
security/L1/tests/<problem>/
├── hls_config.cfg          # Clock config (modern)
├── run_hls.tcl             # Clock config (legacy)
├── test.cpp                # DO NOT MODIFY
├── reports/                # csim.log, cosim.log, csynth.rpt
└── prompts/llm_usage.md    # LLM interaction logs
```

### Allowed Modifications
✅ `L1/include/**/*.hpp` (algorithm headers)  
✅ Clock period in `hls_config.cfg` or `run_hls.tcl`  
❌ Test files (`test*.cpp`)  
❌ Algorithm functional logic (output must match baseline)  

### Resource Constraints
Must fit in xc7z020:
- LUT: 53,200
- FF: 106,400
- BRAM_18K: 280
- DSP: 220

## Pragmas & Patterns to Avoid

### Anti-Patterns
- `#pragma HLS latency max=N` in tight loops (removes scheduling freedom)
- Long combinational chains (split with registers)
- Nested loops without `PIPELINE` or `UNROLL`
- Reading streams multiple times (use local copy)

### Performance Analysis
Check `csynth_design_size.rpt` for module instruction counts to identify hotspots:
- `preProcessing`: typically 27% of logic
- `sha256Digest`: 7% core iteration
- `generateMsgSchedule`: 7% message expansion

## Testing & Validation

### Functional Verification
```bash
# In test directory after synthesis
make run CSIM=1 CSYNTH=1 COSIM=1 VIVADO_SYN=0
```

### Check Reports
```bash
grep "PASS\|FAIL" hls/reports/hls_cosim.rpt
awk '/Estimated/{print $3}' hls/hls/syn/report/*_csynth.rpt
```

## Competition Scoring Weights
- **Performance** (latency reduction): 40%
- **Correctness** (csim/cosim pass, timing, resources): 30%
- **LLM usage documentation**: 20%
- **Code quality & report**: 10%
- **Completion bonus**: +5% (2 problems), +10% (3 problems)

## Tool Versions
- Vitis HLS: 2024.2
- Target: xc7z020-clg484-1

## Key Files to Reference
- Scoring rules: `命题式基础赛道初赛评分细则.md`
- Report template: `命题式基础赛道报告模板.md`
- Performance analysis: `security/L1/tests/hmac/sha256/PERFORMANCE_ANALYSIS.md` (example)
