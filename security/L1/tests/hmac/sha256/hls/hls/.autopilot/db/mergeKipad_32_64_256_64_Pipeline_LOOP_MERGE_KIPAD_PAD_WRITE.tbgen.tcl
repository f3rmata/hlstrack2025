set moduleName mergeKipad_32_64_256_64_Pipeline_LOOP_MERGE_KIPAD_PAD_WRITE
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
set C_modelName {mergeKipad<32, 64, 256, 64>_Pipeline_LOOP_MERGE_KIPAD_PAD_WRITE}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ kipad_words int 32 regular  }
	{ kipad_words_1 int 32 regular  }
	{ kipad_words_2 int 32 regular  }
	{ kipad_words_3 int 32 regular  }
	{ kipad_words_4 int 32 regular  }
	{ kipad_words_5 int 32 regular  }
	{ kipad_words_6 int 32 regular  }
	{ kipad_words_7 int 32 regular  }
	{ kipad_words_8 int 32 regular  }
	{ kipad_words_9 int 32 regular  }
	{ kipad_words_15 int 32 regular  }
	{ kipad_words_10 int 32 regular  }
	{ kipad_words_11 int 32 regular  }
	{ kipad_words_12 int 32 regular  }
	{ kipad_words_13 int 32 regular  }
	{ empty int 32 regular  }
	{ mergeKipadStrm int 32 regular {fifo 1 volatile }  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "kipad_words", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "kipad_words_1", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "kipad_words_2", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "kipad_words_3", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "kipad_words_4", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "kipad_words_5", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "kipad_words_6", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "kipad_words_7", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "kipad_words_8", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "kipad_words_9", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "kipad_words_15", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "kipad_words_10", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "kipad_words_11", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "kipad_words_12", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "kipad_words_13", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "empty", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mergeKipadStrm", "interface" : "fifo", "bitwidth" : 32, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 27
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ mergeKipadStrm_din sc_out sc_lv 32 signal 16 } 
	{ mergeKipadStrm_full_n sc_in sc_logic 1 signal 16 } 
	{ mergeKipadStrm_write sc_out sc_logic 1 signal 16 } 
	{ mergeKipadStrm_num_data_valid sc_in sc_lv 32 signal 16 } 
	{ mergeKipadStrm_fifo_cap sc_in sc_lv 32 signal 16 } 
	{ kipad_words sc_in sc_lv 32 signal 0 } 
	{ kipad_words_1 sc_in sc_lv 32 signal 1 } 
	{ kipad_words_2 sc_in sc_lv 32 signal 2 } 
	{ kipad_words_3 sc_in sc_lv 32 signal 3 } 
	{ kipad_words_4 sc_in sc_lv 32 signal 4 } 
	{ kipad_words_5 sc_in sc_lv 32 signal 5 } 
	{ kipad_words_6 sc_in sc_lv 32 signal 6 } 
	{ kipad_words_7 sc_in sc_lv 32 signal 7 } 
	{ kipad_words_8 sc_in sc_lv 32 signal 8 } 
	{ kipad_words_9 sc_in sc_lv 32 signal 9 } 
	{ kipad_words_15 sc_in sc_lv 32 signal 10 } 
	{ kipad_words_10 sc_in sc_lv 32 signal 11 } 
	{ kipad_words_11 sc_in sc_lv 32 signal 12 } 
	{ kipad_words_12 sc_in sc_lv 32 signal 13 } 
	{ kipad_words_13 sc_in sc_lv 32 signal 14 } 
	{ empty sc_in sc_lv 32 signal 15 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "mergeKipadStrm_din", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mergeKipadStrm", "role": "din" }} , 
 	{ "name": "mergeKipadStrm_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "mergeKipadStrm", "role": "full_n" }} , 
 	{ "name": "mergeKipadStrm_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "mergeKipadStrm", "role": "write" }} , 
 	{ "name": "mergeKipadStrm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mergeKipadStrm", "role": "num_data_valid" }} , 
 	{ "name": "mergeKipadStrm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mergeKipadStrm", "role": "fifo_cap" }} , 
 	{ "name": "kipad_words", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "kipad_words", "role": "default" }} , 
 	{ "name": "kipad_words_1", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "kipad_words_1", "role": "default" }} , 
 	{ "name": "kipad_words_2", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "kipad_words_2", "role": "default" }} , 
 	{ "name": "kipad_words_3", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "kipad_words_3", "role": "default" }} , 
 	{ "name": "kipad_words_4", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "kipad_words_4", "role": "default" }} , 
 	{ "name": "kipad_words_5", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "kipad_words_5", "role": "default" }} , 
 	{ "name": "kipad_words_6", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "kipad_words_6", "role": "default" }} , 
 	{ "name": "kipad_words_7", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "kipad_words_7", "role": "default" }} , 
 	{ "name": "kipad_words_8", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "kipad_words_8", "role": "default" }} , 
 	{ "name": "kipad_words_9", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "kipad_words_9", "role": "default" }} , 
 	{ "name": "kipad_words_15", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "kipad_words_15", "role": "default" }} , 
 	{ "name": "kipad_words_10", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "kipad_words_10", "role": "default" }} , 
 	{ "name": "kipad_words_11", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "kipad_words_11", "role": "default" }} , 
 	{ "name": "kipad_words_12", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "kipad_words_12", "role": "default" }} , 
 	{ "name": "kipad_words_13", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "kipad_words_13", "role": "default" }} , 
 	{ "name": "empty", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "empty", "role": "default" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2"],
		"CDFG" : "mergeKipad_32_64_256_64_Pipeline_LOOP_MERGE_KIPAD_PAD_WRITE",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "18", "EstimateLatencyMax" : "18",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "kipad_words", "Type" : "None", "Direction" : "I"},
			{"Name" : "kipad_words_1", "Type" : "None", "Direction" : "I"},
			{"Name" : "kipad_words_2", "Type" : "None", "Direction" : "I"},
			{"Name" : "kipad_words_3", "Type" : "None", "Direction" : "I"},
			{"Name" : "kipad_words_4", "Type" : "None", "Direction" : "I"},
			{"Name" : "kipad_words_5", "Type" : "None", "Direction" : "I"},
			{"Name" : "kipad_words_6", "Type" : "None", "Direction" : "I"},
			{"Name" : "kipad_words_7", "Type" : "None", "Direction" : "I"},
			{"Name" : "kipad_words_8", "Type" : "None", "Direction" : "I"},
			{"Name" : "kipad_words_9", "Type" : "None", "Direction" : "I"},
			{"Name" : "kipad_words_15", "Type" : "None", "Direction" : "I"},
			{"Name" : "kipad_words_10", "Type" : "None", "Direction" : "I"},
			{"Name" : "kipad_words_11", "Type" : "None", "Direction" : "I"},
			{"Name" : "kipad_words_12", "Type" : "None", "Direction" : "I"},
			{"Name" : "kipad_words_13", "Type" : "None", "Direction" : "I"},
			{"Name" : "empty", "Type" : "None", "Direction" : "I"},
			{"Name" : "mergeKipadStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "mergeKipadStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "LOOP_MERGE_KIPAD_PAD_WRITE", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_33_4_32_1_1_U8", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_sequential_init_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	mergeKipad_32_64_256_64_Pipeline_LOOP_MERGE_KIPAD_PAD_WRITE {
		kipad_words {Type I LastRead 0 FirstWrite -1}
		kipad_words_1 {Type I LastRead 0 FirstWrite -1}
		kipad_words_2 {Type I LastRead 0 FirstWrite -1}
		kipad_words_3 {Type I LastRead 0 FirstWrite -1}
		kipad_words_4 {Type I LastRead 0 FirstWrite -1}
		kipad_words_5 {Type I LastRead 0 FirstWrite -1}
		kipad_words_6 {Type I LastRead 0 FirstWrite -1}
		kipad_words_7 {Type I LastRead 0 FirstWrite -1}
		kipad_words_8 {Type I LastRead 0 FirstWrite -1}
		kipad_words_9 {Type I LastRead 0 FirstWrite -1}
		kipad_words_15 {Type I LastRead 0 FirstWrite -1}
		kipad_words_10 {Type I LastRead 0 FirstWrite -1}
		kipad_words_11 {Type I LastRead 0 FirstWrite -1}
		kipad_words_12 {Type I LastRead 0 FirstWrite -1}
		kipad_words_13 {Type I LastRead 0 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}
		mergeKipadStrm {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "18", "Max" : "18"}
	, {"Name" : "Interval", "Min" : "18", "Max" : "18"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	kipad_words { ap_none {  { kipad_words in_data 0 32 } } }
	kipad_words_1 { ap_none {  { kipad_words_1 in_data 0 32 } } }
	kipad_words_2 { ap_none {  { kipad_words_2 in_data 0 32 } } }
	kipad_words_3 { ap_none {  { kipad_words_3 in_data 0 32 } } }
	kipad_words_4 { ap_none {  { kipad_words_4 in_data 0 32 } } }
	kipad_words_5 { ap_none {  { kipad_words_5 in_data 0 32 } } }
	kipad_words_6 { ap_none {  { kipad_words_6 in_data 0 32 } } }
	kipad_words_7 { ap_none {  { kipad_words_7 in_data 0 32 } } }
	kipad_words_8 { ap_none {  { kipad_words_8 in_data 0 32 } } }
	kipad_words_9 { ap_none {  { kipad_words_9 in_data 0 32 } } }
	kipad_words_15 { ap_none {  { kipad_words_15 in_data 0 32 } } }
	kipad_words_10 { ap_none {  { kipad_words_10 in_data 0 32 } } }
	kipad_words_11 { ap_none {  { kipad_words_11 in_data 0 32 } } }
	kipad_words_12 { ap_none {  { kipad_words_12 in_data 0 32 } } }
	kipad_words_13 { ap_none {  { kipad_words_13 in_data 0 32 } } }
	empty { ap_none {  { empty in_data 0 32 } } }
	mergeKipadStrm { ap_fifo {  { mergeKipadStrm_din fifo_data_in 1 32 }  { mergeKipadStrm_full_n fifo_status 0 1 }  { mergeKipadStrm_write fifo_port_we 1 1 }  { mergeKipadStrm_num_data_valid fifo_status_num_data_valid 0 32 }  { mergeKipadStrm_fifo_cap fifo_update 0 32 } } }
}
