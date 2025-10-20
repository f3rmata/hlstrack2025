set moduleName sha256Digest_256_Pipeline_LOOP_SHA256_UPDATE_64_ROUNDS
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
set C_modelName {sha256Digest<256>_Pipeline_LOOP_SHA256_UPDATE_64_ROUNDS}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ h int 32 regular  }
	{ g int 32 regular  }
	{ f int 32 regular  }
	{ a int 32 regular  }
	{ b int 32 regular  }
	{ c int 32 regular  }
	{ d int 32 regular  }
	{ e int 32 regular  }
	{ w_pair_strm int 64 regular {fifo 0 volatile }  }
	{ add_ln7128_out int 32 regular {pointer 1}  }
	{ add_ln7137_out int 32 regular {pointer 1}  }
	{ add_ln7146_out int 32 regular {pointer 1}  }
	{ add_ln7155_out int 32 regular {pointer 1}  }
	{ add_ln7164_out int 32 regular {pointer 1}  }
	{ add_ln7173_out int 32 regular {pointer 1}  }
	{ add_ln7182_out int 32 regular {pointer 1}  }
	{ add_ln7191_out int 32 regular {pointer 1}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "h", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "g", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "f", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "a", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "b", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "c", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "d", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "e", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "w_pair_strm", "interface" : "fifo", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "add_ln7128_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "add_ln7137_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "add_ln7146_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "add_ln7155_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "add_ln7164_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "add_ln7173_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "add_ln7182_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "add_ln7191_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 35
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ w_pair_strm_dout sc_in sc_lv 64 signal 8 } 
	{ w_pair_strm_empty_n sc_in sc_logic 1 signal 8 } 
	{ w_pair_strm_read sc_out sc_logic 1 signal 8 } 
	{ w_pair_strm_num_data_valid sc_in sc_lv 7 signal 8 } 
	{ w_pair_strm_fifo_cap sc_in sc_lv 7 signal 8 } 
	{ h sc_in sc_lv 32 signal 0 } 
	{ g sc_in sc_lv 32 signal 1 } 
	{ f sc_in sc_lv 32 signal 2 } 
	{ a sc_in sc_lv 32 signal 3 } 
	{ b sc_in sc_lv 32 signal 4 } 
	{ c sc_in sc_lv 32 signal 5 } 
	{ d sc_in sc_lv 32 signal 6 } 
	{ e sc_in sc_lv 32 signal 7 } 
	{ add_ln7128_out sc_out sc_lv 32 signal 9 } 
	{ add_ln7128_out_ap_vld sc_out sc_logic 1 outvld 9 } 
	{ add_ln7137_out sc_out sc_lv 32 signal 10 } 
	{ add_ln7137_out_ap_vld sc_out sc_logic 1 outvld 10 } 
	{ add_ln7146_out sc_out sc_lv 32 signal 11 } 
	{ add_ln7146_out_ap_vld sc_out sc_logic 1 outvld 11 } 
	{ add_ln7155_out sc_out sc_lv 32 signal 12 } 
	{ add_ln7155_out_ap_vld sc_out sc_logic 1 outvld 12 } 
	{ add_ln7164_out sc_out sc_lv 32 signal 13 } 
	{ add_ln7164_out_ap_vld sc_out sc_logic 1 outvld 13 } 
	{ add_ln7173_out sc_out sc_lv 32 signal 14 } 
	{ add_ln7173_out_ap_vld sc_out sc_logic 1 outvld 14 } 
	{ add_ln7182_out sc_out sc_lv 32 signal 15 } 
	{ add_ln7182_out_ap_vld sc_out sc_logic 1 outvld 15 } 
	{ add_ln7191_out sc_out sc_lv 32 signal 16 } 
	{ add_ln7191_out_ap_vld sc_out sc_logic 1 outvld 16 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "w_pair_strm_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "w_pair_strm", "role": "dout" }} , 
 	{ "name": "w_pair_strm_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "w_pair_strm", "role": "empty_n" }} , 
 	{ "name": "w_pair_strm_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "w_pair_strm", "role": "read" }} , 
 	{ "name": "w_pair_strm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "w_pair_strm", "role": "num_data_valid" }} , 
 	{ "name": "w_pair_strm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "w_pair_strm", "role": "fifo_cap" }} , 
 	{ "name": "h", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "h", "role": "default" }} , 
 	{ "name": "g", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "g", "role": "default" }} , 
 	{ "name": "f", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "f", "role": "default" }} , 
 	{ "name": "a", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "a", "role": "default" }} , 
 	{ "name": "b", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "b", "role": "default" }} , 
 	{ "name": "c", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "c", "role": "default" }} , 
 	{ "name": "d", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "d", "role": "default" }} , 
 	{ "name": "e", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "e", "role": "default" }} , 
 	{ "name": "add_ln7128_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "add_ln7128_out", "role": "default" }} , 
 	{ "name": "add_ln7128_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "add_ln7128_out", "role": "ap_vld" }} , 
 	{ "name": "add_ln7137_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "add_ln7137_out", "role": "default" }} , 
 	{ "name": "add_ln7137_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "add_ln7137_out", "role": "ap_vld" }} , 
 	{ "name": "add_ln7146_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "add_ln7146_out", "role": "default" }} , 
 	{ "name": "add_ln7146_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "add_ln7146_out", "role": "ap_vld" }} , 
 	{ "name": "add_ln7155_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "add_ln7155_out", "role": "default" }} , 
 	{ "name": "add_ln7155_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "add_ln7155_out", "role": "ap_vld" }} , 
 	{ "name": "add_ln7164_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "add_ln7164_out", "role": "default" }} , 
 	{ "name": "add_ln7164_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "add_ln7164_out", "role": "ap_vld" }} , 
 	{ "name": "add_ln7173_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "add_ln7173_out", "role": "default" }} , 
 	{ "name": "add_ln7173_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "add_ln7173_out", "role": "ap_vld" }} , 
 	{ "name": "add_ln7182_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "add_ln7182_out", "role": "default" }} , 
 	{ "name": "add_ln7182_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "add_ln7182_out", "role": "ap_vld" }} , 
 	{ "name": "add_ln7191_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "add_ln7191_out", "role": "default" }} , 
 	{ "name": "add_ln7191_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "add_ln7191_out", "role": "ap_vld" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25"],
		"CDFG" : "sha256Digest_256_Pipeline_LOOP_SHA256_UPDATE_64_ROUNDS",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "36", "EstimateLatencyMax" : "36",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "h", "Type" : "None", "Direction" : "I"},
			{"Name" : "g", "Type" : "None", "Direction" : "I"},
			{"Name" : "f", "Type" : "None", "Direction" : "I"},
			{"Name" : "a", "Type" : "None", "Direction" : "I"},
			{"Name" : "b", "Type" : "None", "Direction" : "I"},
			{"Name" : "c", "Type" : "None", "Direction" : "I"},
			{"Name" : "d", "Type" : "None", "Direction" : "I"},
			{"Name" : "e", "Type" : "None", "Direction" : "I"},
			{"Name" : "w_pair_strm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "w_pair_strm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "add_ln7128_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "add_ln7137_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "add_ln7146_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "add_ln7155_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "add_ln7164_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "add_ln7173_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "add_ln7182_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "add_ln7191_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "LOOP_SHA256_UPDATE_64_ROUNDS", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter3", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter3", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_65_6_32_1_1_U184", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.add_32ns_32ns_32_1_1_U185", "Parent" : "0"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.add_32ns_32ns_32_1_1_U186", "Parent" : "0"},
	{"ID" : "4", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.add_32ns_32ns_32_1_1_U187", "Parent" : "0"},
	{"ID" : "5", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.add_32ns_32ns_32_1_1_U188", "Parent" : "0"},
	{"ID" : "6", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.add_32ns_32ns_32_1_1_U189", "Parent" : "0"},
	{"ID" : "7", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.add_32ns_32ns_32_1_1_U190", "Parent" : "0"},
	{"ID" : "8", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.add_32ns_32ns_32_1_1_U191", "Parent" : "0"},
	{"ID" : "9", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_65_6_32_1_1_U192", "Parent" : "0"},
	{"ID" : "10", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.add_32ns_32ns_32_1_1_U193", "Parent" : "0"},
	{"ID" : "11", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.add_32ns_32ns_32_1_1_U194", "Parent" : "0"},
	{"ID" : "12", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.add_32ns_32ns_32_1_1_U195", "Parent" : "0"},
	{"ID" : "13", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.add_32ns_32ns_32_1_1_U196", "Parent" : "0"},
	{"ID" : "14", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.add_32ns_32ns_32_2_1_U197", "Parent" : "0"},
	{"ID" : "15", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.add_32ns_32ns_32_1_1_U198", "Parent" : "0"},
	{"ID" : "16", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.add_32ns_32ns_32_2_1_U199", "Parent" : "0"},
	{"ID" : "17", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.add_32ns_32ns_32_2_1_U200", "Parent" : "0"},
	{"ID" : "18", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.add_32ns_32ns_32_2_1_U201", "Parent" : "0"},
	{"ID" : "19", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.add_32ns_32ns_32_2_1_U202", "Parent" : "0"},
	{"ID" : "20", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.add_32ns_32ns_32_2_1_U203", "Parent" : "0"},
	{"ID" : "21", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.add_32ns_32ns_32_2_1_U204", "Parent" : "0"},
	{"ID" : "22", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.add_32ns_32ns_32_2_1_U205", "Parent" : "0"},
	{"ID" : "23", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.add_32ns_32ns_32_2_1_U206", "Parent" : "0"},
	{"ID" : "24", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.add_32ns_32ns_32_2_1_U207", "Parent" : "0"},
	{"ID" : "25", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_sequential_init_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	sha256Digest_256_Pipeline_LOOP_SHA256_UPDATE_64_ROUNDS {
		h {Type I LastRead 0 FirstWrite -1}
		g {Type I LastRead 0 FirstWrite -1}
		f {Type I LastRead 0 FirstWrite -1}
		a {Type I LastRead 0 FirstWrite -1}
		b {Type I LastRead 0 FirstWrite -1}
		c {Type I LastRead 0 FirstWrite -1}
		d {Type I LastRead 0 FirstWrite -1}
		e {Type I LastRead 0 FirstWrite -1}
		w_pair_strm {Type I LastRead 1 FirstWrite -1}
		add_ln7128_out {Type O LastRead -1 FirstWrite 2}
		add_ln7137_out {Type O LastRead -1 FirstWrite 2}
		add_ln7146_out {Type O LastRead -1 FirstWrite 2}
		add_ln7155_out {Type O LastRead -1 FirstWrite 2}
		add_ln7164_out {Type O LastRead -1 FirstWrite 2}
		add_ln7173_out {Type O LastRead -1 FirstWrite 2}
		add_ln7182_out {Type O LastRead -1 FirstWrite 2}
		add_ln7191_out {Type O LastRead -1 FirstWrite 2}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "36", "Max" : "36"}
	, {"Name" : "Interval", "Min" : "36", "Max" : "36"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	h { ap_none {  { h in_data 0 32 } } }
	g { ap_none {  { g in_data 0 32 } } }
	f { ap_none {  { f in_data 0 32 } } }
	a { ap_none {  { a in_data 0 32 } } }
	b { ap_none {  { b in_data 0 32 } } }
	c { ap_none {  { c in_data 0 32 } } }
	d { ap_none {  { d in_data 0 32 } } }
	e { ap_none {  { e in_data 0 32 } } }
	w_pair_strm { ap_fifo {  { w_pair_strm_dout fifo_data_in 0 64 }  { w_pair_strm_empty_n fifo_status 0 1 }  { w_pair_strm_read fifo_port_we 1 1 }  { w_pair_strm_num_data_valid fifo_status_num_data_valid 0 7 }  { w_pair_strm_fifo_cap fifo_update 0 7 } } }
	add_ln7128_out { ap_vld {  { add_ln7128_out out_data 1 32 }  { add_ln7128_out_ap_vld out_vld 1 1 } } }
	add_ln7137_out { ap_vld {  { add_ln7137_out out_data 1 32 }  { add_ln7137_out_ap_vld out_vld 1 1 } } }
	add_ln7146_out { ap_vld {  { add_ln7146_out out_data 1 32 }  { add_ln7146_out_ap_vld out_vld 1 1 } } }
	add_ln7155_out { ap_vld {  { add_ln7155_out out_data 1 32 }  { add_ln7155_out_ap_vld out_vld 1 1 } } }
	add_ln7164_out { ap_vld {  { add_ln7164_out out_data 1 32 }  { add_ln7164_out_ap_vld out_vld 1 1 } } }
	add_ln7173_out { ap_vld {  { add_ln7173_out out_data 1 32 }  { add_ln7173_out_ap_vld out_vld 1 1 } } }
	add_ln7182_out { ap_vld {  { add_ln7182_out out_data 1 32 }  { add_ln7182_out_ap_vld out_vld 1 1 } } }
	add_ln7191_out { ap_vld {  { add_ln7191_out out_data 1 32 }  { add_ln7191_out_ap_vld out_vld 1 1 } } }
}
