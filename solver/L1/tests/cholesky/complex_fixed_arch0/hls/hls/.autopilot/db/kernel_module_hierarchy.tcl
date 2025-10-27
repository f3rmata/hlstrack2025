set ModuleHierarchy {[{
"Name" : "kernel_cholesky_0","ID" : "0","Type" : "sequential",
"SubInsts" : [
	{"Name" : "grp_kernel_cholesky_0_Pipeline_read_strm_VITIS_LOOP_583_1_fu_160","ID" : "1","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "read_strm_VITIS_LOOP_583_1","ID" : "2","Type" : "pipeline"},]},
	{"Name" : "grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181","ID" : "3","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "row_loop","ID" : "4","Type" : "no",
		"SubLoops" : [
		{"Name" : "col_loop","ID" : "5","Type" : "no",
			"SubLoops" : [
			{"Name" : "sum_loop","ID" : "6","Type" : "no"},]},]},]},
	{"Name" : "grp_kernel_cholesky_0_Pipeline_write_strm_VITIS_LOOP_596_2_fu_218","ID" : "7","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "write_strm_VITIS_LOOP_596_2","ID" : "8","Type" : "pipeline"},]},]
}]}