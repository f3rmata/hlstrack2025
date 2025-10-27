set moduleName kernel_cholesky_0_Pipeline_write_strm_VITIS_LOOP_596_2
set isTopModule 0
set isCombinational 0
set isDatapathOnly 0
set isPipelined 1
set pipeline_type loop_auto_rewind
set FunctionProtocol ap_ctrl_hs
set isOneStateSeq 0
set ProfileFlag 0
set StallSigGenFlag 0
set isEnableWaveformDebug 1
set hasInterrupt 0
set DLRegFirstOffset 0
set DLRegItemOffset 0
set svuvm_can_support 1
set cdfgNum 9
set C_modelName {kernel_cholesky_0_Pipeline_write_strm_VITIS_LOOP_596_2}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ L_re_load int 16 regular  }
	{ L_re_1_load int 16 regular  }
	{ L_re_2_load int 16 regular  }
	{ zext_ln575 int 1 regular  }
	{ L_re_4_load int 16 regular  }
	{ L_re_5_load int 16 regular  }
	{ zext_ln575_1 int 1 regular  }
	{ zext_ln575_2 int 1 regular  }
	{ L_re_8_load int 16 regular  }
	{ zext_ln575_3 int 1 regular  }
	{ L_im_1_load int 16 regular  }
	{ L_im_2_load int 16 regular  }
	{ zext_ln575_4 int 1 regular  }
	{ zext_ln575_5 int 1 regular  }
	{ L_im_5_load int 16 regular  }
	{ L_im_6_load int 1 regular  }
	{ L_im_7_load int 1 regular  }
	{ L_im_8_load int 1 regular  }
	{ matrixLStrm int 32 regular {fifo 1 volatile }  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "L_re_load", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "L_re_1_load", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "L_re_2_load", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln575", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "L_re_4_load", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "L_re_5_load", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln575_1", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln575_2", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "L_re_8_load", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln575_3", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "L_im_1_load", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "L_im_2_load", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln575_4", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln575_5", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "L_im_5_load", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "L_im_6_load", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "L_im_7_load", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "L_im_8_load", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "matrixLStrm", "interface" : "fifo", "bitwidth" : 32, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 27
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ matrixLStrm_din sc_out sc_lv 32 signal 18 } 
	{ matrixLStrm_full_n sc_in sc_logic 1 signal 18 } 
	{ matrixLStrm_write sc_out sc_logic 1 signal 18 } 
	{ L_re_load sc_in sc_lv 16 signal 0 } 
	{ L_re_1_load sc_in sc_lv 16 signal 1 } 
	{ L_re_2_load sc_in sc_lv 16 signal 2 } 
	{ zext_ln575 sc_in sc_lv 1 signal 3 } 
	{ L_re_4_load sc_in sc_lv 16 signal 4 } 
	{ L_re_5_load sc_in sc_lv 16 signal 5 } 
	{ zext_ln575_1 sc_in sc_lv 1 signal 6 } 
	{ zext_ln575_2 sc_in sc_lv 1 signal 7 } 
	{ L_re_8_load sc_in sc_lv 16 signal 8 } 
	{ zext_ln575_3 sc_in sc_lv 1 signal 9 } 
	{ L_im_1_load sc_in sc_lv 16 signal 10 } 
	{ L_im_2_load sc_in sc_lv 16 signal 11 } 
	{ zext_ln575_4 sc_in sc_lv 1 signal 12 } 
	{ zext_ln575_5 sc_in sc_lv 1 signal 13 } 
	{ L_im_5_load sc_in sc_lv 16 signal 14 } 
	{ L_im_6_load sc_in sc_lv 1 signal 15 } 
	{ L_im_7_load sc_in sc_lv 1 signal 16 } 
	{ L_im_8_load sc_in sc_lv 1 signal 17 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "matrixLStrm_din", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "matrixLStrm", "role": "din" }} , 
 	{ "name": "matrixLStrm_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixLStrm", "role": "full_n" }} , 
 	{ "name": "matrixLStrm_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "matrixLStrm", "role": "write" }} , 
 	{ "name": "L_re_load", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "L_re_load", "role": "default" }} , 
 	{ "name": "L_re_1_load", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "L_re_1_load", "role": "default" }} , 
 	{ "name": "L_re_2_load", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "L_re_2_load", "role": "default" }} , 
 	{ "name": "zext_ln575", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "zext_ln575", "role": "default" }} , 
 	{ "name": "L_re_4_load", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "L_re_4_load", "role": "default" }} , 
 	{ "name": "L_re_5_load", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "L_re_5_load", "role": "default" }} , 
 	{ "name": "zext_ln575_1", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "zext_ln575_1", "role": "default" }} , 
 	{ "name": "zext_ln575_2", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "zext_ln575_2", "role": "default" }} , 
 	{ "name": "L_re_8_load", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "L_re_8_load", "role": "default" }} , 
 	{ "name": "zext_ln575_3", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "zext_ln575_3", "role": "default" }} , 
 	{ "name": "L_im_1_load", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "L_im_1_load", "role": "default" }} , 
 	{ "name": "L_im_2_load", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "L_im_2_load", "role": "default" }} , 
 	{ "name": "zext_ln575_4", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "zext_ln575_4", "role": "default" }} , 
 	{ "name": "zext_ln575_5", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "zext_ln575_5", "role": "default" }} , 
 	{ "name": "L_im_5_load", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "L_im_5_load", "role": "default" }} , 
 	{ "name": "L_im_6_load", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "L_im_6_load", "role": "default" }} , 
 	{ "name": "L_im_7_load", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "L_im_7_load", "role": "default" }} , 
 	{ "name": "L_im_8_load", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "L_im_8_load", "role": "default" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "3", "4", "5", "6", "7", "8", "9"],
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
			{"Name" : "zext_ln575_3", "Type" : "None", "Direction" : "I"},
			{"Name" : "L_im_1_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "L_im_2_load", "Type" : "None", "Direction" : "I"},
			{"Name" : "zext_ln575_4", "Type" : "None", "Direction" : "I"},
			{"Name" : "zext_ln575_5", "Type" : "None", "Direction" : "I"},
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
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_16_1_1_U94", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_16_1_1_U95", "Parent" : "0"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_16_1_1_U96", "Parent" : "0"},
	{"ID" : "4", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_16_1_1_U97", "Parent" : "0"},
	{"ID" : "5", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_16_1_1_U98", "Parent" : "0"},
	{"ID" : "6", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_16_1_1_U99", "Parent" : "0"},
	{"ID" : "7", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_1_1_1_U100", "Parent" : "0"},
	{"ID" : "8", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_16_1_1_U101", "Parent" : "0"},
	{"ID" : "9", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_sequential_init_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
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
		zext_ln575_3 {Type I LastRead 0 FirstWrite -1}
		L_im_1_load {Type I LastRead 0 FirstWrite -1}
		L_im_2_load {Type I LastRead 0 FirstWrite -1}
		zext_ln575_4 {Type I LastRead 0 FirstWrite -1}
		zext_ln575_5 {Type I LastRead 0 FirstWrite -1}
		L_im_5_load {Type I LastRead 0 FirstWrite -1}
		L_im_6_load {Type I LastRead 0 FirstWrite -1}
		L_im_7_load {Type I LastRead 0 FirstWrite -1}
		L_im_8_load {Type I LastRead 0 FirstWrite -1}
		matrixLStrm {Type O LastRead -1 FirstWrite 2}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "12", "Max" : "12"}
	, {"Name" : "Interval", "Min" : "12", "Max" : "12"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	L_re_load { ap_none {  { L_re_load in_data 0 16 } } }
	L_re_1_load { ap_none {  { L_re_1_load in_data 0 16 } } }
	L_re_2_load { ap_none {  { L_re_2_load in_data 0 16 } } }
	zext_ln575 { ap_none {  { zext_ln575 in_data 0 1 } } }
	L_re_4_load { ap_none {  { L_re_4_load in_data 0 16 } } }
	L_re_5_load { ap_none {  { L_re_5_load in_data 0 16 } } }
	zext_ln575_1 { ap_none {  { zext_ln575_1 in_data 0 1 } } }
	zext_ln575_2 { ap_none {  { zext_ln575_2 in_data 0 1 } } }
	L_re_8_load { ap_none {  { L_re_8_load in_data 0 16 } } }
	zext_ln575_3 { ap_none {  { zext_ln575_3 in_data 0 1 } } }
	L_im_1_load { ap_none {  { L_im_1_load in_data 0 16 } } }
	L_im_2_load { ap_none {  { L_im_2_load in_data 0 16 } } }
	zext_ln575_4 { ap_none {  { zext_ln575_4 in_data 0 1 } } }
	zext_ln575_5 { ap_none {  { zext_ln575_5 in_data 0 1 } } }
	L_im_5_load { ap_none {  { L_im_5_load in_data 0 16 } } }
	L_im_6_load { ap_none {  { L_im_6_load in_data 0 1 } } }
	L_im_7_load { ap_none {  { L_im_7_load in_data 0 1 } } }
	L_im_8_load { ap_none {  { L_im_8_load in_data 0 1 } } }
	matrixLStrm { ap_fifo {  { matrixLStrm_din fifo_data_in 1 32 }  { matrixLStrm_full_n fifo_status 0 1 }  { matrixLStrm_write fifo_port_we 1 1 } } }
}
