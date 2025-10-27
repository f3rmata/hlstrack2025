set SynModuleInfo {
  {SRCNAME kernel_cholesky_0_Pipeline_read_strm_VITIS_LOOP_583_1 MODELNAME kernel_cholesky_0_Pipeline_read_strm_VITIS_LOOP_583_1 RTLNAME kernel_cholesky_0_kernel_cholesky_0_Pipeline_read_strm_VITIS_LOOP_583_1
    SUBMODULES {
      {MODELNAME kernel_cholesky_0_flow_control_loop_pipe_sequential_init RTLNAME kernel_cholesky_0_flow_control_loop_pipe_sequential_init BINDTYPE interface TYPE internal_upc_flow_control INSTNAME kernel_cholesky_0_flow_control_loop_pipe_sequential_init_U}
    }
  }
  {SRCNAME cholesky_prod_sum_mult<ap_fixed,ap_fixed,ap_fixed<34,2,4,0,0>> MODELNAME cholesky_prod_sum_mult_ap_fixed_ap_fixed_ap_fixed_34_2_4_0_0_s RTLNAME kernel_cholesky_0_cholesky_prod_sum_mult_ap_fixed_ap_fixed_ap_fixed_34_2_4_0_0_s
    SUBMODULES {
      {MODELNAME kernel_cholesky_0_mul_32s_33s_65_3_1 RTLNAME kernel_cholesky_0_mul_32s_33s_65_3_1 BINDTYPE op TYPE mul IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME operator*= MODELNAME operator_mul_assign RTLNAME kernel_cholesky_0_operator_mul_assign
    SUBMODULES {
      {MODELNAME kernel_cholesky_0_mul_16s_16s_32_1_1 RTLNAME kernel_cholesky_0_mul_16s_16s_32_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME {x_sqrt<17, 2, 4, 0, 0>} MODELNAME x_sqrt_17_2_4_0_0_s RTLNAME kernel_cholesky_0_x_sqrt_17_2_4_0_0_s
    SUBMODULES {
      {MODELNAME kernel_cholesky_0_dsqrt_64ns_64ns_64_57_no_dsp_0 RTLNAME kernel_cholesky_0_dsqrt_64ns_64ns_64_57_no_dsp_0 BINDTYPE op TYPE dsqrt IMPL fabric LATENCY 56 ALLOW_PRAGMA 1}
      {MODELNAME kernel_cholesky_0_ctlz_17_17_1_0 RTLNAME kernel_cholesky_0_ctlz_17_17_1_0 BINDTYPE op TYPE ctlz IMPL auto}
      {MODELNAME kernel_cholesky_0_bitselect_1ns_54ns_32s_1_1_0 RTLNAME kernel_cholesky_0_bitselect_1ns_54ns_32s_1_1_0 BINDTYPE op TYPE bitselect IMPL auto}
      {MODELNAME kernel_cholesky_0_sparsemux_7_2_17_1_0 RTLNAME kernel_cholesky_0_sparsemux_7_2_17_1_0 BINDTYPE op TYPE sparsemux IMPL onehotencoding_realdef}
      {MODELNAME kernel_cholesky_0_sparsemux_7_2_1_1_0 RTLNAME kernel_cholesky_0_sparsemux_7_2_1_1_0 BINDTYPE op TYPE sparsemux IMPL onehotencoding_realdef}
      {MODELNAME kernel_cholesky_0_sparsemux_9_3_17_1_0 RTLNAME kernel_cholesky_0_sparsemux_9_3_17_1_0 BINDTYPE op TYPE sparsemux IMPL onehotencoding_realdef}
    }
  }
  {SRCNAME {choleskyAlt<false,3,choleskyTraits,x_complex,x_complex<ap_fixed >>} MODELNAME choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s RTLNAME kernel_cholesky_0_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s
    SUBMODULES {
      {MODELNAME kernel_cholesky_0_fpext_32ns_64_2_no_dsp_1 RTLNAME kernel_cholesky_0_fpext_32ns_64_2_no_dsp_1 BINDTYPE op TYPE fpext IMPL auto LATENCY 1 ALLOW_PRAGMA 1}
      {MODELNAME kernel_cholesky_0_frsqrt_32ns_32ns_32_15_full_dsp_1 RTLNAME kernel_cholesky_0_frsqrt_32ns_32ns_32_15_full_dsp_1 BINDTYPE op TYPE frsqrt IMPL fulldsp LATENCY 14 ALLOW_PRAGMA 1}
      {MODELNAME kernel_cholesky_0_ctlz_33_33_1_1 RTLNAME kernel_cholesky_0_ctlz_33_33_1_1 BINDTYPE op TYPE ctlz IMPL auto}
      {MODELNAME kernel_cholesky_0_sparsemux_7_2_33_1_1 RTLNAME kernel_cholesky_0_sparsemux_7_2_33_1_1 BINDTYPE op TYPE sparsemux IMPL onehotencoding_realdef}
    }
  }
  {SRCNAME kernel_cholesky_0_Pipeline_write_strm_VITIS_LOOP_596_2 MODELNAME kernel_cholesky_0_Pipeline_write_strm_VITIS_LOOP_596_2 RTLNAME kernel_cholesky_0_kernel_cholesky_0_Pipeline_write_strm_VITIS_LOOP_596_2
    SUBMODULES {
      {MODELNAME kernel_cholesky_0_sparsemux_7_2_16_1_1 RTLNAME kernel_cholesky_0_sparsemux_7_2_16_1_1 BINDTYPE op TYPE sparsemux IMPL onehotencoding_realdef}
      {MODELNAME kernel_cholesky_0_sparsemux_7_2_1_1_1 RTLNAME kernel_cholesky_0_sparsemux_7_2_1_1_1 BINDTYPE op TYPE sparsemux IMPL onehotencoding_realdef}
    }
  }
  {SRCNAME kernel_cholesky_0 MODELNAME kernel_cholesky_0 RTLNAME kernel_cholesky_0 IS_TOP 1}
}
