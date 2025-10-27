set moduleName kernel_cholesky_0
set isTopModule 1
set isCombinational 0
set isDatapathOnly 0
set isPipelined 0
set pipeline_type none
set FunctionProtocol ap_ctrl_hs
set isOneStateSeq 0
set ProfileFlag 0
set StallSigGenFlag 0
set isEnableWaveformDebug 1
set hasInterrupt 0
set DLRegFirstOffset 0
set DLRegItemOffset 0
set svuvm_can_support 1
set cdfgNum 6
set C_modelName {kernel_cholesky_0}
set C_modelType { int 32 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ matrixAStrm int 32 regular {fifo 0 volatile }  }
	{ matrixLStrm int 32 regular {fifo 1 volatile }  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "matrixAStrm", "interface" : "fifo", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "matrixLStrm", "interface" : "fifo", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "ap_return", "interface" : "wire", "bitwidth" : 32} ]}
# RTL Port declarations: 
set portNum 13
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ matrixAStrm_dout sc_in sc_lv 32 signal 0 } 
	{ matrixAStrm_empty_n sc_in sc_logic 1 signal 0 } 
	{ matrixAStrm_read sc_out sc_logic 1 signal 0 } 
	{ matrixLStrm_din sc_out sc_lv 32 signal 1 } 
	{ matrixLStrm_full_n sc_in sc_logic 1 signal 1 } 
	{ matrixLStrm_write sc_out sc_logic 1 signal 1 } 
	{ ap_return sc_out sc_lv 32 signal -1 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "matrixAStrm_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "matrixAStrm", "role": "dout" }} , 
 	{ "name": "matrixAStrm_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixAStrm", "role": "empty_n" }} , 
 	{ "name": "matrixAStrm_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixAStrm", "role": "read" }} , 
 	{ "name": "matrixLStrm_din", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "matrixLStrm", "role": "din" }} , 
 	{ "name": "matrixLStrm_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixLStrm", "role": "full_n" }} , 
 	{ "name": "matrixLStrm_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixLStrm", "role": "write" }} , 
 	{ "name": "ap_return", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "ap_return", "role": "default" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "3", "43"],
		"CDFG" : "kernel_cholesky_0",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "242", "EstimateLatencyMax" : "350",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixAStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_kernel_cholesky_0_Pipeline_read_strm_VITIS_LOOP_583_1_fu_160", "Port" : "matrixAStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "matrixLStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "43", "SubInstance" : "grp_kernel_cholesky_0_Pipeline_write_strm_VITIS_LOOP_596_2_fu_218", "Port" : "matrixLStrm", "Inst_start_state" : "5", "Inst_end_state" : "6"}]}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_kernel_cholesky_0_Pipeline_read_strm_VITIS_LOOP_583_1_fu_160", "Parent" : "0", "Child" : ["2"],
		"CDFG" : "kernel_cholesky_0_Pipeline_read_strm_VITIS_LOOP_583_1",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11", "EstimateLatencyMax" : "11",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "matrixAStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "matrixAStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "p_0_0_0_0_i47_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_0_0_0_0_i44_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_0_0_0_0_i41_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_1_0_0_0_i36_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_0_0_0_0_i33_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_1_0_0_0_i30_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_0_0_0_0_i27_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_1_0_0_0_i24_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_0_0_0_0_i21_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_1_0_0_0_i20_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_0_0_0_0_i17_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_1_0_0_0_i14_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_0_0_0_0_i11_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_1_0_0_0_i8_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_0_0_0_0_i5_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "read_strm_VITIS_LOOP_583_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "2", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_kernel_cholesky_0_Pipeline_read_strm_VITIS_LOOP_583_1_fu_160.flow_control_loop_pipe_sequential_init_U", "Parent" : "1"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181", "Parent" : "0", "Child" : ["4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40", "41", "42"],
		"CDFG" : "choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "214", "EstimateLatencyMax" : "322",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "A_re_0_0_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "A_re_0_1_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "A_re_0_2_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "A_re_1_0_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "A_re_1_1_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "A_re_1_2_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "A_re_2_0_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "A_re_2_1_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "A_re_2_2_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "A_im_0_0_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "A_im_0_1_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "A_im_0_2_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "A_im_1_0_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "A_im_1_1_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "A_im_1_2_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "L_re_0_0", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "L_re_0_1", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "L_re_0_2", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "L_re_1_0", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "L_re_1_1", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "L_re_1_2", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "L_re_2_0", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "L_re_2_1", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "L_re_2_2", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "L_im_0_0", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "L_im_0_1", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "L_im_0_2", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "L_im_1_0", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "L_im_1_1", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "L_im_1_2", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "L_im_2_0", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "L_im_2_1", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "L_im_2_2", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "sum_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "88", "FirstState" : "ap_ST_fsm_state4", "LastState" : ["ap_ST_fsm_state8"], "QuitState" : ["ap_ST_fsm_state4"], "PreState" : ["ap_ST_fsm_state3"], "PostState" : ["ap_ST_fsm_state9"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "col_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "88", "FirstState" : "ap_ST_fsm_state3", "LastState" : ["ap_ST_fsm_state19"], "QuitState" : ["ap_ST_fsm_state3"], "PreState" : ["ap_ST_fsm_state2"], "PostState" : ["ap_ST_fsm_state20"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "row_loop", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "88", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state88"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "4", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.fpext_32ns_64_2_no_dsp_1_U17", "Parent" : "3"},
	{"ID" : "5", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.frsqrt_32ns_32ns_32_15_full_dsp_1_U18", "Parent" : "3"},
	{"ID" : "6", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.dsqrt_64ns_64ns_64_57_no_dsp_1_U19", "Parent" : "3"},
	{"ID" : "7", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.mul_35s_33s_68_3_1_U20", "Parent" : "3"},
	{"ID" : "8", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.mul_35s_33s_68_3_1_U21", "Parent" : "3"},
	{"ID" : "9", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.sparsemux_7_2_35_1_1_U22", "Parent" : "3"},
	{"ID" : "10", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.sparsemux_7_2_35_1_1_U23", "Parent" : "3"},
	{"ID" : "11", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.sparsemux_7_2_16_1_1_U24", "Parent" : "3"},
	{"ID" : "12", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.sparsemux_7_2_16_1_1_U25", "Parent" : "3"},
	{"ID" : "13", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.sparsemux_7_2_16_1_1_U26", "Parent" : "3"},
	{"ID" : "14", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.sparsemux_7_2_16_1_1_U27", "Parent" : "3"},
	{"ID" : "15", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.sparsemux_7_2_16_1_1_U28", "Parent" : "3"},
	{"ID" : "16", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.sparsemux_7_2_16_1_1_U29", "Parent" : "3"},
	{"ID" : "17", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.sparsemux_7_2_16_1_1_U30", "Parent" : "3"},
	{"ID" : "18", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.sparsemux_7_2_16_1_1_U31", "Parent" : "3"},
	{"ID" : "19", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.mul_16s_16s_32_1_1_U32", "Parent" : "3"},
	{"ID" : "20", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.mul_16s_16s_32_1_1_U33", "Parent" : "3"},
	{"ID" : "21", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.mul_16s_16s_32_1_1_U34", "Parent" : "3"},
	{"ID" : "22", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.mul_16s_16s_32_1_1_U35", "Parent" : "3"},
	{"ID" : "23", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.mul_16s_16s_32_1_1_U36", "Parent" : "3"},
	{"ID" : "24", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.mul_16s_16s_32_1_1_U37", "Parent" : "3"},
	{"ID" : "25", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.mul_16s_16s_32_1_1_U38", "Parent" : "3"},
	{"ID" : "26", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.mul_16s_16s_32_1_1_U39", "Parent" : "3"},
	{"ID" : "27", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.ctlz_17_17_1_1_U40", "Parent" : "3"},
	{"ID" : "28", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.ctlz_33_33_1_1_U41", "Parent" : "3"},
	{"ID" : "29", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.bitselect_1ns_54ns_32s_1_1_1_U42", "Parent" : "3"},
	{"ID" : "30", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.bitselect_1ns_54ns_32s_1_1_1_U43", "Parent" : "3"},
	{"ID" : "31", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.bitselect_1ns_54ns_32s_1_1_1_U44", "Parent" : "3"},
	{"ID" : "32", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.bitselect_1ns_54ns_32s_1_1_1_U45", "Parent" : "3"},
	{"ID" : "33", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.sparsemux_7_2_17_1_1_U46", "Parent" : "3"},
	{"ID" : "34", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.sparsemux_7_2_1_1_1_U47", "Parent" : "3"},
	{"ID" : "35", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.sparsemux_7_2_1_1_1_U48", "Parent" : "3"},
	{"ID" : "36", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.sparsemux_7_2_1_1_1_U49", "Parent" : "3"},
	{"ID" : "37", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.sparsemux_7_2_17_1_1_U50", "Parent" : "3"},
	{"ID" : "38", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.sparsemux_7_2_33_1_1_U51", "Parent" : "3"},
	{"ID" : "39", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.sparsemux_7_2_1_1_1_U52", "Parent" : "3"},
	{"ID" : "40", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.sparsemux_7_2_1_1_1_U53", "Parent" : "3"},
	{"ID" : "41", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.sparsemux_7_2_1_1_1_U54", "Parent" : "3"},
	{"ID" : "42", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s_fu_181.sparsemux_7_2_33_1_1_U55", "Parent" : "3"},
	{"ID" : "43", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_kernel_cholesky_0_Pipeline_write_strm_VITIS_LOOP_596_2_fu_218", "Parent" : "0", "Child" : ["44", "45", "46", "47", "48", "49", "50", "51", "52"],
		"CDFG" : "kernel_cholesky_0_Pipeline_write_strm_VITIS_LOOP_596_2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "12", "EstimateLatencyMax" : "12",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "L_re_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "L_re_1_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "L_re_2_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "zext_ln575", "Type" : "None", "Direction" : "I"},
			{"Name" : "L_re_4_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "L_re_5_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "zext_ln575_1", "Type" : "None", "Direction" : "I"},
			{"Name" : "zext_ln575_2", "Type" : "None", "Direction" : "I"},
			{"Name" : "L_re_8_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "L_im_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "L_im_1_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "L_im_2_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "zext_ln575_3", "Type" : "None", "Direction" : "I"},
			{"Name" : "L_im_4_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "L_im_5_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "L_im_6_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "L_im_7_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "L_im_8_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "matrixLStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "matrixLStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "write_strm_VITIS_LOOP_596_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter2", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter2", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "44", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_kernel_cholesky_0_Pipeline_write_strm_VITIS_LOOP_596_2_fu_218.sparsemux_7_2_16_1_1_U102", "Parent" : "43"},
	{"ID" : "45", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_kernel_cholesky_0_Pipeline_write_strm_VITIS_LOOP_596_2_fu_218.sparsemux_7_2_16_1_1_U103", "Parent" : "43"},
	{"ID" : "46", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_kernel_cholesky_0_Pipeline_write_strm_VITIS_LOOP_596_2_fu_218.sparsemux_7_2_16_1_1_U104", "Parent" : "43"},
	{"ID" : "47", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_kernel_cholesky_0_Pipeline_write_strm_VITIS_LOOP_596_2_fu_218.sparsemux_7_2_16_1_1_U105", "Parent" : "43"},
	{"ID" : "48", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_kernel_cholesky_0_Pipeline_write_strm_VITIS_LOOP_596_2_fu_218.sparsemux_7_2_16_1_1_U106", "Parent" : "43"},
	{"ID" : "49", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_kernel_cholesky_0_Pipeline_write_strm_VITIS_LOOP_596_2_fu_218.sparsemux_7_2_16_1_1_U107", "Parent" : "43"},
	{"ID" : "50", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_kernel_cholesky_0_Pipeline_write_strm_VITIS_LOOP_596_2_fu_218.sparsemux_7_2_1_1_1_x_U108", "Parent" : "43"},
	{"ID" : "51", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_kernel_cholesky_0_Pipeline_write_strm_VITIS_LOOP_596_2_fu_218.sparsemux_7_2_16_1_1_U109", "Parent" : "43"},
	{"ID" : "52", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_kernel_cholesky_0_Pipeline_write_strm_VITIS_LOOP_596_2_fu_218.flow_control_loop_pipe_sequential_init_U", "Parent" : "43"}]}


set ArgLastReadFirstWriteLatency {
	kernel_cholesky_0 {
		matrixAStrm {Type I LastRead 1 FirstWrite -1}
		matrixLStrm {Type O LastRead -1 FirstWrite 2}}
	kernel_cholesky_0_Pipeline_read_strm_VITIS_LOOP_583_1 {
		matrixAStrm {Type I LastRead 1 FirstWrite -1}
		p_0_0_0_0_i47_out {Type O LastRead -1 FirstWrite 0}
		p_0_0_0_0_i44_out {Type O LastRead -1 FirstWrite 0}
		p_0_0_0_0_i41_out {Type O LastRead -1 FirstWrite 0}
		p_1_0_0_0_i36_out {Type O LastRead -1 FirstWrite 0}
		p_0_0_0_0_i33_out {Type O LastRead -1 FirstWrite 0}
		p_1_0_0_0_i30_out {Type O LastRead -1 FirstWrite 0}
		p_0_0_0_0_i27_out {Type O LastRead -1 FirstWrite 0}
		p_1_0_0_0_i24_out {Type O LastRead -1 FirstWrite 0}
		p_0_0_0_0_i21_out {Type O LastRead -1 FirstWrite 0}
		p_1_0_0_0_i20_out {Type O LastRead -1 FirstWrite 0}
		p_0_0_0_0_i17_out {Type O LastRead -1 FirstWrite 0}
		p_1_0_0_0_i14_out {Type O LastRead -1 FirstWrite 0}
		p_0_0_0_0_i11_out {Type O LastRead -1 FirstWrite 0}
		p_1_0_0_0_i8_out {Type O LastRead -1 FirstWrite 0}
		p_0_0_0_0_i5_out {Type O LastRead -1 FirstWrite 0}}
	choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s {
		A_re_0_0_val {Type I LastRead 0 FirstWrite -1}
		A_re_0_1_val {Type I LastRead 0 FirstWrite -1}
		A_re_0_2_val {Type I LastRead 0 FirstWrite -1}
		A_re_1_0_val {Type I LastRead 0 FirstWrite -1}
		A_re_1_1_val {Type I LastRead 0 FirstWrite -1}
		A_re_1_2_val {Type I LastRead 0 FirstWrite -1}
		A_re_2_0_val {Type I LastRead 0 FirstWrite -1}
		A_re_2_1_val {Type I LastRead 0 FirstWrite -1}
		A_re_2_2_val {Type I LastRead 0 FirstWrite -1}
		A_im_0_0_val {Type I LastRead 0 FirstWrite -1}
		A_im_0_1_val {Type I LastRead 0 FirstWrite -1}
		A_im_0_2_val {Type I LastRead 0 FirstWrite -1}
		A_im_1_0_val {Type I LastRead 0 FirstWrite -1}
		A_im_1_1_val {Type I LastRead 0 FirstWrite -1}
		A_im_1_2_val {Type I LastRead 0 FirstWrite -1}
		L_re_0_0 {Type O LastRead -1 FirstWrite 13}
		L_re_0_1 {Type O LastRead -1 FirstWrite 13}
		L_re_0_2 {Type O LastRead -1 FirstWrite 13}
		L_re_1_0 {Type O LastRead -1 FirstWrite 1}
		L_re_1_1 {Type O LastRead -1 FirstWrite 13}
		L_re_1_2 {Type O LastRead -1 FirstWrite 13}
		L_re_2_0 {Type O LastRead -1 FirstWrite 1}
		L_re_2_1 {Type O LastRead -1 FirstWrite 1}
		L_re_2_2 {Type O LastRead -1 FirstWrite 71}
		L_im_0_0 {Type O LastRead -1 FirstWrite 13}
		L_im_0_1 {Type O LastRead -1 FirstWrite 13}
		L_im_0_2 {Type O LastRead -1 FirstWrite 13}
		L_im_1_0 {Type O LastRead -1 FirstWrite 1}
		L_im_1_1 {Type O LastRead -1 FirstWrite 13}
		L_im_1_2 {Type O LastRead -1 FirstWrite 13}
		L_im_2_0 {Type O LastRead -1 FirstWrite 1}
		L_im_2_1 {Type O LastRead -1 FirstWrite 1}
		L_im_2_2 {Type O LastRead -1 FirstWrite 71}}
	kernel_cholesky_0_Pipeline_write_strm_VITIS_LOOP_596_2 {
		L_re_load {Type I LastRead 0 FirstWrite -1}
		L_re_1_load {Type I LastRead 0 FirstWrite -1}
		L_re_2_load {Type I LastRead 0 FirstWrite -1}
		zext_ln575 {Type I LastRead 0 FirstWrite -1}
		L_re_4_load {Type I LastRead 0 FirstWrite -1}
		L_re_5_load {Type I LastRead 0 FirstWrite -1}
		zext_ln575_1 {Type I LastRead 0 FirstWrite -1}
		zext_ln575_2 {Type I LastRead 0 FirstWrite -1}
		L_re_8_load {Type I LastRead 0 FirstWrite -1}
		L_im_load {Type I LastRead 0 FirstWrite -1}
		L_im_1_load {Type I LastRead 0 FirstWrite -1}
		L_im_2_load {Type I LastRead 0 FirstWrite -1}
		zext_ln575_3 {Type I LastRead 0 FirstWrite -1}
		L_im_4_load {Type I LastRead 0 FirstWrite -1}
		L_im_5_load {Type I LastRead 0 FirstWrite -1}
		L_im_6_load {Type I LastRead 0 FirstWrite -1}
		L_im_7_load {Type I LastRead 0 FirstWrite -1}
		L_im_8_load {Type I LastRead 0 FirstWrite -1}
		matrixLStrm {Type O LastRead -1 FirstWrite 2}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "242", "Max" : "350"}
	, {"Name" : "Interval", "Min" : "243", "Max" : "351"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	matrixAStrm { ap_fifo {  { matrixAStrm_dout fifo_data_in 0 32 }  { matrixAStrm_empty_n fifo_status 0 1 }  { matrixAStrm_read fifo_port_we 1 1 } } }
	matrixLStrm { ap_fifo {  { matrixLStrm_din fifo_data_in 1 32 }  { matrixLStrm_full_n fifo_status 0 1 }  { matrixLStrm_write fifo_port_we 1 1 } } }
}

set maxi_interface_dict [dict create]

# RTL port scheduling information:
set fifoSchedulingInfoList { 
	matrixAStrm { fifo_read 1 no_conditional }
	matrixLStrm { fifo_write 1 no_conditional }
}

# RTL bus port read request latency information:
set busReadReqLatencyList { 
}

# RTL bus port write response latency information:
set busWriteResLatencyList { 
}

# RTL array port load latency information:
set memoryLoadLatencyList { 
}
