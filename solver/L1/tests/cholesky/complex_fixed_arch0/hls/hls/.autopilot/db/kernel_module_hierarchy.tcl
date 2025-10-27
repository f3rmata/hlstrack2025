set ModuleHierarchy {[{
"Name" : "kernel_cholesky_0","ID" : "0","Type" : "sequential",
"SubInsts" : [
	{"Name" : "grp_kernel_cholesky_0_Pipeline_read_strm_VITIS_LOOP_583_1_fu_136","ID" : "1","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "read_strm_VITIS_LOOP_583_1","ID" : "2","Type" : "pipeline"},]},
	{"Name" : "grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_151","ID" : "3","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "row_loop","ID" : "4","Type" : "pipeline",
		"SubInsts" : [
		{"Name" : "grp_cholesky_prod_sum_mult_ap_fixed_ap_fixed_ap_fixed_34_2_4_0_0_s_fu_606","ID" : "5","Type" : "pipeline"},
		{"Name" : "grp_operator_mul_assign_fu_613","ID" : "6","Type" : "pipeline"},
		{"Name" : "grp_x_sqrt_17_2_4_0_0_s_fu_621","ID" : "7","Type" : "pipeline"},]},]},
	{"Name" : "grp_kernel_cholesky_0_Pipeline_write_strm_VITIS_LOOP_596_2_fu_182","ID" : "8","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "write_strm_VITIS_LOOP_596_2","ID" : "9","Type" : "pipeline"},]},]
}]}