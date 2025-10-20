set moduleName generateMsgSchedule
set isTopModule 0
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
set cdfgNum 28
set C_modelName {generateMsgSchedule}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ blk_strm int 512 regular {fifo 0 volatile }  }
	{ nblk_strm_schedule int 64 regular {fifo 0 volatile }  }
	{ end_nblk_strm_schedule int 1 regular {fifo 0 volatile }  }
	{ w_quad_strm int 128 regular {fifo 1 volatile }  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "blk_strm", "interface" : "fifo", "bitwidth" : 512, "direction" : "READONLY"} , 
 	{ "Name" : "nblk_strm_schedule", "interface" : "fifo", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "end_nblk_strm_schedule", "interface" : "fifo", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "w_quad_strm", "interface" : "fifo", "bitwidth" : 128, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 27
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_continue sc_in sc_logic 1 continue -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ blk_strm_dout sc_in sc_lv 512 signal 0 } 
	{ blk_strm_empty_n sc_in sc_logic 1 signal 0 } 
	{ blk_strm_read sc_out sc_logic 1 signal 0 } 
	{ blk_strm_num_data_valid sc_in sc_lv 6 signal 0 } 
	{ blk_strm_fifo_cap sc_in sc_lv 6 signal 0 } 
	{ nblk_strm_schedule_dout sc_in sc_lv 64 signal 1 } 
	{ nblk_strm_schedule_empty_n sc_in sc_logic 1 signal 1 } 
	{ nblk_strm_schedule_read sc_out sc_logic 1 signal 1 } 
	{ nblk_strm_schedule_num_data_valid sc_in sc_lv 6 signal 1 } 
	{ nblk_strm_schedule_fifo_cap sc_in sc_lv 6 signal 1 } 
	{ end_nblk_strm_schedule_dout sc_in sc_lv 1 signal 2 } 
	{ end_nblk_strm_schedule_empty_n sc_in sc_logic 1 signal 2 } 
	{ end_nblk_strm_schedule_read sc_out sc_logic 1 signal 2 } 
	{ end_nblk_strm_schedule_num_data_valid sc_in sc_lv 6 signal 2 } 
	{ end_nblk_strm_schedule_fifo_cap sc_in sc_lv 6 signal 2 } 
	{ w_quad_strm_din sc_out sc_lv 128 signal 3 } 
	{ w_quad_strm_full_n sc_in sc_logic 1 signal 3 } 
	{ w_quad_strm_write sc_out sc_logic 1 signal 3 } 
	{ w_quad_strm_num_data_valid sc_in sc_lv 32 signal 3 } 
	{ w_quad_strm_fifo_cap sc_in sc_lv 32 signal 3 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_continue", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "continue", "bundle":{"name": "ap_continue", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "blk_strm_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":512, "type": "signal", "bundle":{"name": "blk_strm", "role": "dout" }} , 
 	{ "name": "blk_strm_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "blk_strm", "role": "empty_n" }} , 
 	{ "name": "blk_strm_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "blk_strm", "role": "read" }} , 
 	{ "name": "blk_strm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":6, "type": "signal", "bundle":{"name": "blk_strm", "role": "num_data_valid" }} , 
 	{ "name": "blk_strm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":6, "type": "signal", "bundle":{"name": "blk_strm", "role": "fifo_cap" }} , 
 	{ "name": "nblk_strm_schedule_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "nblk_strm_schedule", "role": "dout" }} , 
 	{ "name": "nblk_strm_schedule_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "nblk_strm_schedule", "role": "empty_n" }} , 
 	{ "name": "nblk_strm_schedule_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "nblk_strm_schedule", "role": "read" }} , 
 	{ "name": "nblk_strm_schedule_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":6, "type": "signal", "bundle":{"name": "nblk_strm_schedule", "role": "num_data_valid" }} , 
 	{ "name": "nblk_strm_schedule_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":6, "type": "signal", "bundle":{"name": "nblk_strm_schedule", "role": "fifo_cap" }} , 
 	{ "name": "end_nblk_strm_schedule_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "end_nblk_strm_schedule", "role": "dout" }} , 
 	{ "name": "end_nblk_strm_schedule_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "end_nblk_strm_schedule", "role": "empty_n" }} , 
 	{ "name": "end_nblk_strm_schedule_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "end_nblk_strm_schedule", "role": "read" }} , 
 	{ "name": "end_nblk_strm_schedule_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":6, "type": "signal", "bundle":{"name": "end_nblk_strm_schedule", "role": "num_data_valid" }} , 
 	{ "name": "end_nblk_strm_schedule_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":6, "type": "signal", "bundle":{"name": "end_nblk_strm_schedule", "role": "fifo_cap" }} , 
 	{ "name": "w_quad_strm_din", "direction": "out", "datatype": "sc_lv", "bitwidth":128, "type": "signal", "bundle":{"name": "w_quad_strm", "role": "din" }} , 
 	{ "name": "w_quad_strm_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "w_quad_strm", "role": "full_n" }} , 
 	{ "name": "w_quad_strm_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "w_quad_strm", "role": "write" }} , 
 	{ "name": "w_quad_strm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "w_quad_strm", "role": "num_data_valid" }} , 
 	{ "name": "w_quad_strm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "w_quad_strm", "role": "fifo_cap" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "7", "37", "38"],
		"CDFG" : "generateMsgSchedule",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "blk_strm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "32", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "blk_strm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "nblk_strm_schedule", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "32", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "nblk_strm_schedule_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "end_nblk_strm_schedule", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "32", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "end_nblk_strm_schedule_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "w_quad_strm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "64", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_generateMsgSchedule_Pipeline_LOOP_SHA256_EMIT_INIT_QUADS_fu_441", "Port" : "w_quad_strm", "Inst_start_state" : "8", "Inst_end_state" : "9"},
					{"ID" : "7", "SubInstance" : "grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463", "Port" : "w_quad_strm", "Inst_start_state" : "10", "Inst_end_state" : "11"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_537_2", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "12", "FirstState" : "ap_ST_fsm_state4", "LastState" : ["ap_ST_fsm_state11"], "QuitState" : ["ap_ST_fsm_state6"], "PreState" : ["ap_ST_fsm_state3"], "PostState" : ["ap_ST_fsm_state12"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_535_1", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "12", "FirstState" : "ap_ST_fsm_state3", "LastState" : ["ap_ST_fsm_state12"], "QuitState" : ["ap_ST_fsm_state3"], "PreState" : ["ap_ST_fsm_state2"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_EMIT_INIT_QUADS_fu_441", "Parent" : "0", "Child" : ["2", "3", "4", "5", "6"],
		"CDFG" : "generateMsgSchedule_Pipeline_LOOP_SHA256_EMIT_INIT_QUADS",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "6", "EstimateLatencyMax" : "6",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "empty", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_4", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_8", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_11", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_1", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_5", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_9", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_12", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_2", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_6", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_15", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_13", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_3", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_7", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_10", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_14", "Type" : "None", "Direction" : "I"},
			{"Name" : "w_quad_strm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "w_quad_strm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "LOOP_SHA256_EMIT_INIT_QUADS", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "2", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_EMIT_INIT_QUADS_fu_441.sparsemux_9_4_32_1_1_U121", "Parent" : "1"},
	{"ID" : "3", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_EMIT_INIT_QUADS_fu_441.sparsemux_9_4_32_1_1_U122", "Parent" : "1"},
	{"ID" : "4", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_EMIT_INIT_QUADS_fu_441.sparsemux_9_4_32_1_1_U123", "Parent" : "1"},
	{"ID" : "5", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_EMIT_INIT_QUADS_fu_441.sparsemux_9_4_32_1_1_U124", "Parent" : "1"},
	{"ID" : "6", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_EMIT_INIT_QUADS_fu_441.flow_control_loop_pipe_sequential_init_U", "Parent" : "1"},
	{"ID" : "7", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463", "Parent" : "0", "Child" : ["8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36"],
		"CDFG" : "generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "15", "EstimateLatencyMax" : "15",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "sig1_cache_70", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig1_cache_69", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig1_cache_68", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig1_cache_67", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig1_cache_66", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig1_cache_65", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig1_cache_64", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig1_cache_63", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig1_cache_62", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig1_cache_61", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig1_cache_60", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig1_cache_59", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig1_cache_58", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig1_cache_57", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig1_cache_56", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig1_cache_55", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig0_cache_62", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig0_cache_14", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig0_cache_61", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig0_cache_12", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig0_cache_60", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig0_cache_10", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig0_cache_59", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig0_cache_8", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig0_cache_58", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig0_cache_6", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig0_cache_57", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig0_cache_4", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig0_cache_56", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig0_cache_2", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig0_cache_55", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig0_cache", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_14", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_13", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_12", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_11", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_10", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_15", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_9", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_8", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_7", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_6", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_5", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_4", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_3", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_2", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_1", "Type" : "None", "Direction" : "I"},
			{"Name" : "empty", "Type" : "None", "Direction" : "I"},
			{"Name" : "w_quad_strm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "w_quad_strm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "LOOP_SHA256_PREPARE_WT64", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter3", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter3", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "8", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463.sparsemux_9_4_32_1_1_U143", "Parent" : "7"},
	{"ID" : "9", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463.sparsemux_9_4_32_1_1_U144", "Parent" : "7"},
	{"ID" : "10", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463.sparsemux_9_4_32_1_1_U145", "Parent" : "7"},
	{"ID" : "11", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463.sparsemux_9_4_32_1_1_U146", "Parent" : "7"},
	{"ID" : "12", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463.add_32ns_32ns_32_1_1_U147", "Parent" : "7"},
	{"ID" : "13", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463.add_32ns_32ns_32_1_1_U148", "Parent" : "7"},
	{"ID" : "14", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463.add_32ns_32ns_32_1_1_U149", "Parent" : "7"},
	{"ID" : "15", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463.sparsemux_9_4_32_1_1_U150", "Parent" : "7"},
	{"ID" : "16", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463.sparsemux_9_4_32_1_1_U151", "Parent" : "7"},
	{"ID" : "17", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463.sparsemux_9_4_32_1_1_U152", "Parent" : "7"},
	{"ID" : "18", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463.add_32ns_32ns_32_1_1_U153", "Parent" : "7"},
	{"ID" : "19", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463.add_32ns_32ns_32_2_1_U154", "Parent" : "7"},
	{"ID" : "20", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463.sparsemux_9_4_32_1_1_U155", "Parent" : "7"},
	{"ID" : "21", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463.sparsemux_9_4_32_1_1_U156", "Parent" : "7"},
	{"ID" : "22", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463.add_32ns_32ns_32_2_1_U157", "Parent" : "7"},
	{"ID" : "23", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463.sparsemux_9_4_32_1_1_U158", "Parent" : "7"},
	{"ID" : "24", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463.sparsemux_9_4_32_1_1_U159", "Parent" : "7"},
	{"ID" : "25", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463.add_32ns_32ns_32_2_1_U160", "Parent" : "7"},
	{"ID" : "26", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463.sparsemux_9_4_32_1_1_U161", "Parent" : "7"},
	{"ID" : "27", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463.add_32ns_32ns_32_1_1_U162", "Parent" : "7"},
	{"ID" : "28", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463.sparsemux_9_4_32_1_1_U163", "Parent" : "7"},
	{"ID" : "29", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463.sparsemux_9_4_32_1_1_U164", "Parent" : "7"},
	{"ID" : "30", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463.add_32ns_32ns_32_1_1_U165", "Parent" : "7"},
	{"ID" : "31", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463.add_32ns_32ns_32_1_1_U166", "Parent" : "7"},
	{"ID" : "32", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463.sparsemux_9_4_32_1_1_U167", "Parent" : "7"},
	{"ID" : "33", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463.add_32ns_32ns_32_2_1_U168", "Parent" : "7"},
	{"ID" : "34", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463.sparsemux_9_4_32_1_1_U169", "Parent" : "7"},
	{"ID" : "35", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463.add_32ns_32ns_32_1_1_U170", "Parent" : "7"},
	{"ID" : "36", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463.flow_control_loop_pipe_sequential_init_U", "Parent" : "7"},
	{"ID" : "37", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.icmp_64ns_64ns_1_3_1_U221", "Parent" : "0"},
	{"ID" : "38", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.add_64ns_64ns_64_3_1_U222", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	generateMsgSchedule {
		blk_strm {Type I LastRead 6 FirstWrite -1}
		nblk_strm_schedule {Type I LastRead 2 FirstWrite -1}
		end_nblk_strm_schedule {Type I LastRead 6 FirstWrite -1}
		w_quad_strm {Type O LastRead -1 FirstWrite 1}}
	generateMsgSchedule_Pipeline_LOOP_SHA256_EMIT_INIT_QUADS {
		empty {Type I LastRead 0 FirstWrite -1}
		W_4 {Type I LastRead 0 FirstWrite -1}
		W_8 {Type I LastRead 0 FirstWrite -1}
		W_11 {Type I LastRead 0 FirstWrite -1}
		W_1 {Type I LastRead 0 FirstWrite -1}
		W_5 {Type I LastRead 0 FirstWrite -1}
		W_9 {Type I LastRead 0 FirstWrite -1}
		W_12 {Type I LastRead 0 FirstWrite -1}
		W_2 {Type I LastRead 0 FirstWrite -1}
		W_6 {Type I LastRead 0 FirstWrite -1}
		W_15 {Type I LastRead 0 FirstWrite -1}
		W_13 {Type I LastRead 0 FirstWrite -1}
		W_3 {Type I LastRead 0 FirstWrite -1}
		W_7 {Type I LastRead 0 FirstWrite -1}
		W_10 {Type I LastRead 0 FirstWrite -1}
		W_14 {Type I LastRead 0 FirstWrite -1}
		w_quad_strm {Type O LastRead -1 FirstWrite 1}}
	generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64 {
		sig1_cache_70 {Type I LastRead 0 FirstWrite -1}
		sig1_cache_69 {Type I LastRead 0 FirstWrite -1}
		sig1_cache_68 {Type I LastRead 0 FirstWrite -1}
		sig1_cache_67 {Type I LastRead 0 FirstWrite -1}
		sig1_cache_66 {Type I LastRead 0 FirstWrite -1}
		sig1_cache_65 {Type I LastRead 0 FirstWrite -1}
		sig1_cache_64 {Type I LastRead 0 FirstWrite -1}
		sig1_cache_63 {Type I LastRead 0 FirstWrite -1}
		sig1_cache_62 {Type I LastRead 0 FirstWrite -1}
		sig1_cache_61 {Type I LastRead 0 FirstWrite -1}
		sig1_cache_60 {Type I LastRead 0 FirstWrite -1}
		sig1_cache_59 {Type I LastRead 0 FirstWrite -1}
		sig1_cache_58 {Type I LastRead 0 FirstWrite -1}
		sig1_cache_57 {Type I LastRead 0 FirstWrite -1}
		sig1_cache_56 {Type I LastRead 0 FirstWrite -1}
		sig1_cache_55 {Type I LastRead 0 FirstWrite -1}
		sig0_cache_62 {Type I LastRead 0 FirstWrite -1}
		sig0_cache_14 {Type I LastRead 0 FirstWrite -1}
		sig0_cache_61 {Type I LastRead 0 FirstWrite -1}
		sig0_cache_12 {Type I LastRead 0 FirstWrite -1}
		sig0_cache_60 {Type I LastRead 0 FirstWrite -1}
		sig0_cache_10 {Type I LastRead 0 FirstWrite -1}
		sig0_cache_59 {Type I LastRead 0 FirstWrite -1}
		sig0_cache_8 {Type I LastRead 0 FirstWrite -1}
		sig0_cache_58 {Type I LastRead 0 FirstWrite -1}
		sig0_cache_6 {Type I LastRead 0 FirstWrite -1}
		sig0_cache_57 {Type I LastRead 0 FirstWrite -1}
		sig0_cache_4 {Type I LastRead 0 FirstWrite -1}
		sig0_cache_56 {Type I LastRead 0 FirstWrite -1}
		sig0_cache_2 {Type I LastRead 0 FirstWrite -1}
		sig0_cache_55 {Type I LastRead 0 FirstWrite -1}
		sig0_cache {Type I LastRead 0 FirstWrite -1}
		W_14 {Type I LastRead 0 FirstWrite -1}
		W_13 {Type I LastRead 0 FirstWrite -1}
		W_12 {Type I LastRead 0 FirstWrite -1}
		W_11 {Type I LastRead 0 FirstWrite -1}
		W_10 {Type I LastRead 0 FirstWrite -1}
		W_15 {Type I LastRead 0 FirstWrite -1}
		W_9 {Type I LastRead 0 FirstWrite -1}
		W_8 {Type I LastRead 0 FirstWrite -1}
		W_7 {Type I LastRead 0 FirstWrite -1}
		W_6 {Type I LastRead 0 FirstWrite -1}
		W_5 {Type I LastRead 0 FirstWrite -1}
		W_4 {Type I LastRead 0 FirstWrite -1}
		W_3 {Type I LastRead 0 FirstWrite -1}
		W_2 {Type I LastRead 0 FirstWrite -1}
		W_1 {Type I LastRead 0 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}
		w_quad_strm {Type O LastRead -1 FirstWrite 3}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "-1", "Max" : "-1"}
	, {"Name" : "Interval", "Min" : "-1", "Max" : "-1"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	blk_strm { ap_fifo {  { blk_strm_dout fifo_data_in 0 512 }  { blk_strm_empty_n fifo_status 0 1 }  { blk_strm_read fifo_port_we 1 1 }  { blk_strm_num_data_valid fifo_status_num_data_valid 0 6 }  { blk_strm_fifo_cap fifo_update 0 6 } } }
	nblk_strm_schedule { ap_fifo {  { nblk_strm_schedule_dout fifo_data_in 0 64 }  { nblk_strm_schedule_empty_n fifo_status 0 1 }  { nblk_strm_schedule_read fifo_port_we 1 1 }  { nblk_strm_schedule_num_data_valid fifo_status_num_data_valid 0 6 }  { nblk_strm_schedule_fifo_cap fifo_update 0 6 } } }
	end_nblk_strm_schedule { ap_fifo {  { end_nblk_strm_schedule_dout fifo_data_in 0 1 }  { end_nblk_strm_schedule_empty_n fifo_status 0 1 }  { end_nblk_strm_schedule_read fifo_port_we 1 1 }  { end_nblk_strm_schedule_num_data_valid fifo_status_num_data_valid 0 6 }  { end_nblk_strm_schedule_fifo_cap fifo_update 0 6 } } }
	w_quad_strm { ap_fifo {  { w_quad_strm_din fifo_data_in 1 128 }  { w_quad_strm_full_n fifo_status 0 1 }  { w_quad_strm_write fifo_port_we 1 1 }  { w_quad_strm_num_data_valid fifo_status_num_data_valid 0 32 }  { w_quad_strm_fifo_cap fifo_update 0 32 } } }
}
