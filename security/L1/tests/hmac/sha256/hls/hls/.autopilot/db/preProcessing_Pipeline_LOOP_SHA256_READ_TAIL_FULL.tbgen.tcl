set moduleName preProcessing_Pipeline_LOOP_SHA256_READ_TAIL_FULL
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
set cdfgNum 29
set C_modelName {preProcessing_Pipeline_LOOP_SHA256_READ_TAIL_FULL}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ trunc_ln2 int 4 regular  }
	{ mergeKipadStrm int 32 regular {fifo 0 volatile }  }
	{ full_words_12_out int 32 regular {pointer 1}  }
	{ full_words_11_out int 32 regular {pointer 1}  }
	{ full_words_10_out int 32 regular {pointer 1}  }
	{ full_words_9_out int 32 regular {pointer 1}  }
	{ full_words_8_out int 32 regular {pointer 1}  }
	{ full_words_7_out int 32 regular {pointer 1}  }
	{ full_words_6_out int 32 regular {pointer 1}  }
	{ full_words_5_out int 32 regular {pointer 1}  }
	{ full_words_4_out int 32 regular {pointer 1}  }
	{ full_words_3_out int 32 regular {pointer 1}  }
	{ full_words_2_out int 32 regular {pointer 1}  }
	{ full_words_1_out int 32 regular {pointer 1}  }
	{ full_words_out int 32 regular {pointer 1}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "trunc_ln2", "interface" : "wire", "bitwidth" : 4, "direction" : "READONLY"} , 
 	{ "Name" : "mergeKipadStrm", "interface" : "fifo", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "full_words_12_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "full_words_11_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "full_words_10_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "full_words_9_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "full_words_8_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "full_words_7_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "full_words_6_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "full_words_5_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "full_words_4_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "full_words_3_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "full_words_2_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "full_words_1_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "full_words_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 38
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ mergeKipadStrm_dout sc_in sc_lv 32 signal 1 } 
	{ mergeKipadStrm_empty_n sc_in sc_logic 1 signal 1 } 
	{ mergeKipadStrm_read sc_out sc_logic 1 signal 1 } 
	{ mergeKipadStrm_num_data_valid sc_in sc_lv 8 signal 1 } 
	{ mergeKipadStrm_fifo_cap sc_in sc_lv 8 signal 1 } 
	{ trunc_ln2 sc_in sc_lv 4 signal 0 } 
	{ full_words_12_out sc_out sc_lv 32 signal 2 } 
	{ full_words_12_out_ap_vld sc_out sc_logic 1 outvld 2 } 
	{ full_words_11_out sc_out sc_lv 32 signal 3 } 
	{ full_words_11_out_ap_vld sc_out sc_logic 1 outvld 3 } 
	{ full_words_10_out sc_out sc_lv 32 signal 4 } 
	{ full_words_10_out_ap_vld sc_out sc_logic 1 outvld 4 } 
	{ full_words_9_out sc_out sc_lv 32 signal 5 } 
	{ full_words_9_out_ap_vld sc_out sc_logic 1 outvld 5 } 
	{ full_words_8_out sc_out sc_lv 32 signal 6 } 
	{ full_words_8_out_ap_vld sc_out sc_logic 1 outvld 6 } 
	{ full_words_7_out sc_out sc_lv 32 signal 7 } 
	{ full_words_7_out_ap_vld sc_out sc_logic 1 outvld 7 } 
	{ full_words_6_out sc_out sc_lv 32 signal 8 } 
	{ full_words_6_out_ap_vld sc_out sc_logic 1 outvld 8 } 
	{ full_words_5_out sc_out sc_lv 32 signal 9 } 
	{ full_words_5_out_ap_vld sc_out sc_logic 1 outvld 9 } 
	{ full_words_4_out sc_out sc_lv 32 signal 10 } 
	{ full_words_4_out_ap_vld sc_out sc_logic 1 outvld 10 } 
	{ full_words_3_out sc_out sc_lv 32 signal 11 } 
	{ full_words_3_out_ap_vld sc_out sc_logic 1 outvld 11 } 
	{ full_words_2_out sc_out sc_lv 32 signal 12 } 
	{ full_words_2_out_ap_vld sc_out sc_logic 1 outvld 12 } 
	{ full_words_1_out sc_out sc_lv 32 signal 13 } 
	{ full_words_1_out_ap_vld sc_out sc_logic 1 outvld 13 } 
	{ full_words_out sc_out sc_lv 32 signal 14 } 
	{ full_words_out_ap_vld sc_out sc_logic 1 outvld 14 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "mergeKipadStrm_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mergeKipadStrm", "role": "dout" }} , 
 	{ "name": "mergeKipadStrm_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "mergeKipadStrm", "role": "empty_n" }} , 
 	{ "name": "mergeKipadStrm_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "mergeKipadStrm", "role": "read" }} , 
 	{ "name": "mergeKipadStrm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "mergeKipadStrm", "role": "num_data_valid" }} , 
 	{ "name": "mergeKipadStrm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "mergeKipadStrm", "role": "fifo_cap" }} , 
 	{ "name": "trunc_ln2", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "trunc_ln2", "role": "default" }} , 
 	{ "name": "full_words_12_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "full_words_12_out", "role": "default" }} , 
 	{ "name": "full_words_12_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "full_words_12_out", "role": "ap_vld" }} , 
 	{ "name": "full_words_11_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "full_words_11_out", "role": "default" }} , 
 	{ "name": "full_words_11_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "full_words_11_out", "role": "ap_vld" }} , 
 	{ "name": "full_words_10_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "full_words_10_out", "role": "default" }} , 
 	{ "name": "full_words_10_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "full_words_10_out", "role": "ap_vld" }} , 
 	{ "name": "full_words_9_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "full_words_9_out", "role": "default" }} , 
 	{ "name": "full_words_9_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "full_words_9_out", "role": "ap_vld" }} , 
 	{ "name": "full_words_8_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "full_words_8_out", "role": "default" }} , 
 	{ "name": "full_words_8_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "full_words_8_out", "role": "ap_vld" }} , 
 	{ "name": "full_words_7_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "full_words_7_out", "role": "default" }} , 
 	{ "name": "full_words_7_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "full_words_7_out", "role": "ap_vld" }} , 
 	{ "name": "full_words_6_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "full_words_6_out", "role": "default" }} , 
 	{ "name": "full_words_6_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "full_words_6_out", "role": "ap_vld" }} , 
 	{ "name": "full_words_5_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "full_words_5_out", "role": "default" }} , 
 	{ "name": "full_words_5_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "full_words_5_out", "role": "ap_vld" }} , 
 	{ "name": "full_words_4_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "full_words_4_out", "role": "default" }} , 
 	{ "name": "full_words_4_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "full_words_4_out", "role": "ap_vld" }} , 
 	{ "name": "full_words_3_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "full_words_3_out", "role": "default" }} , 
 	{ "name": "full_words_3_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "full_words_3_out", "role": "ap_vld" }} , 
 	{ "name": "full_words_2_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "full_words_2_out", "role": "default" }} , 
 	{ "name": "full_words_2_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "full_words_2_out", "role": "ap_vld" }} , 
 	{ "name": "full_words_1_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "full_words_1_out", "role": "default" }} , 
 	{ "name": "full_words_1_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "full_words_1_out", "role": "ap_vld" }} , 
 	{ "name": "full_words_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "full_words_out", "role": "default" }} , 
 	{ "name": "full_words_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "full_words_out", "role": "ap_vld" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1"],
		"CDFG" : "preProcessing_Pipeline_LOOP_SHA256_READ_TAIL_FULL",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "2", "EstimateLatencyMax" : "15",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "trunc_ln2", "Type" : "None", "Direction" : "I"},
			{"Name" : "mergeKipadStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "mergeKipadStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "full_words_12_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "full_words_11_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "full_words_10_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "full_words_9_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "full_words_8_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "full_words_7_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "full_words_6_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "full_words_5_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "full_words_4_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "full_words_3_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "full_words_2_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "full_words_1_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "full_words_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "LOOP_SHA256_READ_TAIL_FULL", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_sequential_init_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	preProcessing_Pipeline_LOOP_SHA256_READ_TAIL_FULL {
		trunc_ln2 {Type I LastRead 0 FirstWrite -1}
		mergeKipadStrm {Type I LastRead 1 FirstWrite -1}
		full_words_12_out {Type O LastRead -1 FirstWrite 0}
		full_words_11_out {Type O LastRead -1 FirstWrite 0}
		full_words_10_out {Type O LastRead -1 FirstWrite 0}
		full_words_9_out {Type O LastRead -1 FirstWrite 0}
		full_words_8_out {Type O LastRead -1 FirstWrite 0}
		full_words_7_out {Type O LastRead -1 FirstWrite 0}
		full_words_6_out {Type O LastRead -1 FirstWrite 0}
		full_words_5_out {Type O LastRead -1 FirstWrite 0}
		full_words_4_out {Type O LastRead -1 FirstWrite 0}
		full_words_3_out {Type O LastRead -1 FirstWrite 0}
		full_words_2_out {Type O LastRead -1 FirstWrite 0}
		full_words_1_out {Type O LastRead -1 FirstWrite 0}
		full_words_out {Type O LastRead -1 FirstWrite 0}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "2", "Max" : "15"}
	, {"Name" : "Interval", "Min" : "2", "Max" : "15"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	trunc_ln2 { ap_none {  { trunc_ln2 in_data 0 4 } } }
	mergeKipadStrm { ap_fifo {  { mergeKipadStrm_dout fifo_data_in 0 32 }  { mergeKipadStrm_empty_n fifo_status 0 1 }  { mergeKipadStrm_read fifo_port_we 1 1 }  { mergeKipadStrm_num_data_valid fifo_status_num_data_valid 0 8 }  { mergeKipadStrm_fifo_cap fifo_update 0 8 } } }
	full_words_12_out { ap_vld {  { full_words_12_out out_data 1 32 }  { full_words_12_out_ap_vld out_vld 1 1 } } }
	full_words_11_out { ap_vld {  { full_words_11_out out_data 1 32 }  { full_words_11_out_ap_vld out_vld 1 1 } } }
	full_words_10_out { ap_vld {  { full_words_10_out out_data 1 32 }  { full_words_10_out_ap_vld out_vld 1 1 } } }
	full_words_9_out { ap_vld {  { full_words_9_out out_data 1 32 }  { full_words_9_out_ap_vld out_vld 1 1 } } }
	full_words_8_out { ap_vld {  { full_words_8_out out_data 1 32 }  { full_words_8_out_ap_vld out_vld 1 1 } } }
	full_words_7_out { ap_vld {  { full_words_7_out out_data 1 32 }  { full_words_7_out_ap_vld out_vld 1 1 } } }
	full_words_6_out { ap_vld {  { full_words_6_out out_data 1 32 }  { full_words_6_out_ap_vld out_vld 1 1 } } }
	full_words_5_out { ap_vld {  { full_words_5_out out_data 1 32 }  { full_words_5_out_ap_vld out_vld 1 1 } } }
	full_words_4_out { ap_vld {  { full_words_4_out out_data 1 32 }  { full_words_4_out_ap_vld out_vld 1 1 } } }
	full_words_3_out { ap_vld {  { full_words_3_out out_data 1 32 }  { full_words_3_out_ap_vld out_vld 1 1 } } }
	full_words_2_out { ap_vld {  { full_words_2_out out_data 1 32 }  { full_words_2_out_ap_vld out_vld 1 1 } } }
	full_words_1_out { ap_vld {  { full_words_1_out out_data 1 32 }  { full_words_1_out_ap_vld out_vld 1 1 } } }
	full_words_out { ap_vld {  { full_words_out out_data 1 32 }  { full_words_out_ap_vld out_vld 1 1 } } }
}
