set moduleName preProcessing_Pipeline_LOOP_SHA256_GEN_COPY_TAIL_AND_ONE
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
set cdfgNum 28
set C_modelName {preProcessing_Pipeline_LOOP_SHA256_GEN_COPY_TAIL_AND_ONE}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ trunc_ln2 int 4 regular  }
	{ full_words_reload int 32 regular  }
	{ full_words_1_reload int 32 regular  }
	{ full_words_2_reload int 32 regular  }
	{ full_words_3_reload int 32 regular  }
	{ full_words_4_reload int 32 regular  }
	{ full_words_5_reload int 32 regular  }
	{ full_words_6_reload int 32 regular  }
	{ full_words_7_reload int 32 regular  }
	{ full_words_8_reload int 32 regular  }
	{ full_words_9_reload int 32 regular  }
	{ full_words_10_reload int 32 regular  }
	{ full_words_11_reload int 32 regular  }
	{ full_words_12_reload int 32 regular  }
	{ pad_word_4 int 32 regular  }
	{ b_19_out int 32 regular {pointer 1}  }
	{ b_18_out int 32 regular {pointer 1}  }
	{ b_17_out int 32 regular {pointer 1}  }
	{ b_16_out int 32 regular {pointer 1}  }
	{ b_15_out int 32 regular {pointer 1}  }
	{ b_14_out int 32 regular {pointer 1}  }
	{ b_13_out int 32 regular {pointer 1}  }
	{ b_12_out int 32 regular {pointer 1}  }
	{ b_11_out int 32 regular {pointer 1}  }
	{ b_10_out int 32 regular {pointer 1}  }
	{ b_9_out int 32 regular {pointer 1}  }
	{ b_8_out int 32 regular {pointer 1}  }
	{ b_7_out int 32 regular {pointer 1}  }
	{ b_out int 32 regular {pointer 1}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "trunc_ln2", "interface" : "wire", "bitwidth" : 4, "direction" : "READONLY"} , 
 	{ "Name" : "full_words_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "full_words_1_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "full_words_2_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "full_words_3_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "full_words_4_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "full_words_5_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "full_words_6_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "full_words_7_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "full_words_8_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "full_words_9_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "full_words_10_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "full_words_11_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "full_words_12_reload", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "pad_word_4", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "b_19_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "b_18_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "b_17_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "b_16_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "b_15_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "b_14_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "b_13_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "b_12_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "b_11_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "b_10_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "b_9_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "b_8_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "b_7_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "b_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 49
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ trunc_ln2 sc_in sc_lv 4 signal 0 } 
	{ full_words_reload sc_in sc_lv 32 signal 1 } 
	{ full_words_1_reload sc_in sc_lv 32 signal 2 } 
	{ full_words_2_reload sc_in sc_lv 32 signal 3 } 
	{ full_words_3_reload sc_in sc_lv 32 signal 4 } 
	{ full_words_4_reload sc_in sc_lv 32 signal 5 } 
	{ full_words_5_reload sc_in sc_lv 32 signal 6 } 
	{ full_words_6_reload sc_in sc_lv 32 signal 7 } 
	{ full_words_7_reload sc_in sc_lv 32 signal 8 } 
	{ full_words_8_reload sc_in sc_lv 32 signal 9 } 
	{ full_words_9_reload sc_in sc_lv 32 signal 10 } 
	{ full_words_10_reload sc_in sc_lv 32 signal 11 } 
	{ full_words_11_reload sc_in sc_lv 32 signal 12 } 
	{ full_words_12_reload sc_in sc_lv 32 signal 13 } 
	{ pad_word_4 sc_in sc_lv 32 signal 14 } 
	{ b_19_out sc_out sc_lv 32 signal 15 } 
	{ b_19_out_ap_vld sc_out sc_logic 1 outvld 15 } 
	{ b_18_out sc_out sc_lv 32 signal 16 } 
	{ b_18_out_ap_vld sc_out sc_logic 1 outvld 16 } 
	{ b_17_out sc_out sc_lv 32 signal 17 } 
	{ b_17_out_ap_vld sc_out sc_logic 1 outvld 17 } 
	{ b_16_out sc_out sc_lv 32 signal 18 } 
	{ b_16_out_ap_vld sc_out sc_logic 1 outvld 18 } 
	{ b_15_out sc_out sc_lv 32 signal 19 } 
	{ b_15_out_ap_vld sc_out sc_logic 1 outvld 19 } 
	{ b_14_out sc_out sc_lv 32 signal 20 } 
	{ b_14_out_ap_vld sc_out sc_logic 1 outvld 20 } 
	{ b_13_out sc_out sc_lv 32 signal 21 } 
	{ b_13_out_ap_vld sc_out sc_logic 1 outvld 21 } 
	{ b_12_out sc_out sc_lv 32 signal 22 } 
	{ b_12_out_ap_vld sc_out sc_logic 1 outvld 22 } 
	{ b_11_out sc_out sc_lv 32 signal 23 } 
	{ b_11_out_ap_vld sc_out sc_logic 1 outvld 23 } 
	{ b_10_out sc_out sc_lv 32 signal 24 } 
	{ b_10_out_ap_vld sc_out sc_logic 1 outvld 24 } 
	{ b_9_out sc_out sc_lv 32 signal 25 } 
	{ b_9_out_ap_vld sc_out sc_logic 1 outvld 25 } 
	{ b_8_out sc_out sc_lv 32 signal 26 } 
	{ b_8_out_ap_vld sc_out sc_logic 1 outvld 26 } 
	{ b_7_out sc_out sc_lv 32 signal 27 } 
	{ b_7_out_ap_vld sc_out sc_logic 1 outvld 27 } 
	{ b_out sc_out sc_lv 32 signal 28 } 
	{ b_out_ap_vld sc_out sc_logic 1 outvld 28 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "trunc_ln2", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "trunc_ln2", "role": "default" }} , 
 	{ "name": "full_words_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "full_words_reload", "role": "default" }} , 
 	{ "name": "full_words_1_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "full_words_1_reload", "role": "default" }} , 
 	{ "name": "full_words_2_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "full_words_2_reload", "role": "default" }} , 
 	{ "name": "full_words_3_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "full_words_3_reload", "role": "default" }} , 
 	{ "name": "full_words_4_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "full_words_4_reload", "role": "default" }} , 
 	{ "name": "full_words_5_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "full_words_5_reload", "role": "default" }} , 
 	{ "name": "full_words_6_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "full_words_6_reload", "role": "default" }} , 
 	{ "name": "full_words_7_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "full_words_7_reload", "role": "default" }} , 
 	{ "name": "full_words_8_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "full_words_8_reload", "role": "default" }} , 
 	{ "name": "full_words_9_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "full_words_9_reload", "role": "default" }} , 
 	{ "name": "full_words_10_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "full_words_10_reload", "role": "default" }} , 
 	{ "name": "full_words_11_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "full_words_11_reload", "role": "default" }} , 
 	{ "name": "full_words_12_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "full_words_12_reload", "role": "default" }} , 
 	{ "name": "pad_word_4", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "pad_word_4", "role": "default" }} , 
 	{ "name": "b_19_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "b_19_out", "role": "default" }} , 
 	{ "name": "b_19_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "b_19_out", "role": "ap_vld" }} , 
 	{ "name": "b_18_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "b_18_out", "role": "default" }} , 
 	{ "name": "b_18_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "b_18_out", "role": "ap_vld" }} , 
 	{ "name": "b_17_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "b_17_out", "role": "default" }} , 
 	{ "name": "b_17_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "b_17_out", "role": "ap_vld" }} , 
 	{ "name": "b_16_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "b_16_out", "role": "default" }} , 
 	{ "name": "b_16_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "b_16_out", "role": "ap_vld" }} , 
 	{ "name": "b_15_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "b_15_out", "role": "default" }} , 
 	{ "name": "b_15_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "b_15_out", "role": "ap_vld" }} , 
 	{ "name": "b_14_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "b_14_out", "role": "default" }} , 
 	{ "name": "b_14_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "b_14_out", "role": "ap_vld" }} , 
 	{ "name": "b_13_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "b_13_out", "role": "default" }} , 
 	{ "name": "b_13_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "b_13_out", "role": "ap_vld" }} , 
 	{ "name": "b_12_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "b_12_out", "role": "default" }} , 
 	{ "name": "b_12_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "b_12_out", "role": "ap_vld" }} , 
 	{ "name": "b_11_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "b_11_out", "role": "default" }} , 
 	{ "name": "b_11_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "b_11_out", "role": "ap_vld" }} , 
 	{ "name": "b_10_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "b_10_out", "role": "default" }} , 
 	{ "name": "b_10_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "b_10_out", "role": "ap_vld" }} , 
 	{ "name": "b_9_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "b_9_out", "role": "default" }} , 
 	{ "name": "b_9_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "b_9_out", "role": "ap_vld" }} , 
 	{ "name": "b_8_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "b_8_out", "role": "default" }} , 
 	{ "name": "b_8_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "b_8_out", "role": "ap_vld" }} , 
 	{ "name": "b_7_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "b_7_out", "role": "default" }} , 
 	{ "name": "b_7_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "b_7_out", "role": "ap_vld" }} , 
 	{ "name": "b_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "b_out", "role": "default" }} , 
 	{ "name": "b_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "b_out", "role": "ap_vld" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2"],
		"CDFG" : "preProcessing_Pipeline_LOOP_SHA256_GEN_COPY_TAIL_AND_ONE",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "16", "EstimateLatencyMax" : "16",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "trunc_ln2", "Type" : "None", "Direction" : "I"},
			{"Name" : "full_words_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "full_words_1_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "full_words_2_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "full_words_3_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "full_words_4_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "full_words_5_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "full_words_6_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "full_words_7_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "full_words_8_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "full_words_9_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "full_words_10_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "full_words_11_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "full_words_12_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "pad_word_4", "Type" : "None", "Direction" : "I"},
			{"Name" : "b_19_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "b_18_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "b_17_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "b_16_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "b_15_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "b_14_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "b_13_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "b_12_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "b_11_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "b_10_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "b_9_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "b_8_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "b_7_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "b_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "LOOP_SHA256_GEN_COPY_TAIL_AND_ONE", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_state1", "FirstStateIter" : "", "FirstStateBlock" : "ap_ST_fsm_state1_blk", "LastState" : "ap_ST_fsm_state1", "LastStateIter" : "", "LastStateBlock" : "ap_ST_fsm_state1_blk", "QuitState" : "ap_ST_fsm_state1", "QuitStateIter" : "", "QuitStateBlock" : "ap_ST_fsm_state1_blk", "OneDepthLoop" : "1", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_27_4_32_1_1_U69", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_sequential_init_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	preProcessing_Pipeline_LOOP_SHA256_GEN_COPY_TAIL_AND_ONE {
		trunc_ln2 {Type I LastRead 0 FirstWrite -1}
		full_words_reload {Type I LastRead 0 FirstWrite -1}
		full_words_1_reload {Type I LastRead 0 FirstWrite -1}
		full_words_2_reload {Type I LastRead 0 FirstWrite -1}
		full_words_3_reload {Type I LastRead 0 FirstWrite -1}
		full_words_4_reload {Type I LastRead 0 FirstWrite -1}
		full_words_5_reload {Type I LastRead 0 FirstWrite -1}
		full_words_6_reload {Type I LastRead 0 FirstWrite -1}
		full_words_7_reload {Type I LastRead 0 FirstWrite -1}
		full_words_8_reload {Type I LastRead 0 FirstWrite -1}
		full_words_9_reload {Type I LastRead 0 FirstWrite -1}
		full_words_10_reload {Type I LastRead 0 FirstWrite -1}
		full_words_11_reload {Type I LastRead 0 FirstWrite -1}
		full_words_12_reload {Type I LastRead 0 FirstWrite -1}
		pad_word_4 {Type I LastRead 0 FirstWrite -1}
		b_19_out {Type O LastRead -1 FirstWrite 0}
		b_18_out {Type O LastRead -1 FirstWrite 0}
		b_17_out {Type O LastRead -1 FirstWrite 0}
		b_16_out {Type O LastRead -1 FirstWrite 0}
		b_15_out {Type O LastRead -1 FirstWrite 0}
		b_14_out {Type O LastRead -1 FirstWrite 0}
		b_13_out {Type O LastRead -1 FirstWrite 0}
		b_12_out {Type O LastRead -1 FirstWrite 0}
		b_11_out {Type O LastRead -1 FirstWrite 0}
		b_10_out {Type O LastRead -1 FirstWrite 0}
		b_9_out {Type O LastRead -1 FirstWrite 0}
		b_8_out {Type O LastRead -1 FirstWrite 0}
		b_7_out {Type O LastRead -1 FirstWrite 0}
		b_out {Type O LastRead -1 FirstWrite 0}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "16", "Max" : "16"}
	, {"Name" : "Interval", "Min" : "16", "Max" : "16"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	trunc_ln2 { ap_none {  { trunc_ln2 in_data 0 4 } } }
	full_words_reload { ap_none {  { full_words_reload in_data 0 32 } } }
	full_words_1_reload { ap_none {  { full_words_1_reload in_data 0 32 } } }
	full_words_2_reload { ap_none {  { full_words_2_reload in_data 0 32 } } }
	full_words_3_reload { ap_none {  { full_words_3_reload in_data 0 32 } } }
	full_words_4_reload { ap_none {  { full_words_4_reload in_data 0 32 } } }
	full_words_5_reload { ap_none {  { full_words_5_reload in_data 0 32 } } }
	full_words_6_reload { ap_none {  { full_words_6_reload in_data 0 32 } } }
	full_words_7_reload { ap_none {  { full_words_7_reload in_data 0 32 } } }
	full_words_8_reload { ap_none {  { full_words_8_reload in_data 0 32 } } }
	full_words_9_reload { ap_none {  { full_words_9_reload in_data 0 32 } } }
	full_words_10_reload { ap_none {  { full_words_10_reload in_data 0 32 } } }
	full_words_11_reload { ap_none {  { full_words_11_reload in_data 0 32 } } }
	full_words_12_reload { ap_none {  { full_words_12_reload in_data 0 32 } } }
	pad_word_4 { ap_none {  { pad_word_4 in_data 0 32 } } }
	b_19_out { ap_vld {  { b_19_out out_data 1 32 }  { b_19_out_ap_vld out_vld 1 1 } } }
	b_18_out { ap_vld {  { b_18_out out_data 1 32 }  { b_18_out_ap_vld out_vld 1 1 } } }
	b_17_out { ap_vld {  { b_17_out out_data 1 32 }  { b_17_out_ap_vld out_vld 1 1 } } }
	b_16_out { ap_vld {  { b_16_out out_data 1 32 }  { b_16_out_ap_vld out_vld 1 1 } } }
	b_15_out { ap_vld {  { b_15_out out_data 1 32 }  { b_15_out_ap_vld out_vld 1 1 } } }
	b_14_out { ap_vld {  { b_14_out out_data 1 32 }  { b_14_out_ap_vld out_vld 1 1 } } }
	b_13_out { ap_vld {  { b_13_out out_data 1 32 }  { b_13_out_ap_vld out_vld 1 1 } } }
	b_12_out { ap_vld {  { b_12_out out_data 1 32 }  { b_12_out_ap_vld out_vld 1 1 } } }
	b_11_out { ap_vld {  { b_11_out out_data 1 32 }  { b_11_out_ap_vld out_vld 1 1 } } }
	b_10_out { ap_vld {  { b_10_out out_data 1 32 }  { b_10_out_ap_vld out_vld 1 1 } } }
	b_9_out { ap_vld {  { b_9_out out_data 1 32 }  { b_9_out_ap_vld out_vld 1 1 } } }
	b_8_out { ap_vld {  { b_8_out out_data 1 32 }  { b_8_out_ap_vld out_vld 1 1 } } }
	b_7_out { ap_vld {  { b_7_out out_data 1 32 }  { b_7_out_ap_vld out_vld 1 1 } } }
	b_out { ap_vld {  { b_out out_data 1 32 }  { b_out_ap_vld out_vld 1 1 } } }
}
