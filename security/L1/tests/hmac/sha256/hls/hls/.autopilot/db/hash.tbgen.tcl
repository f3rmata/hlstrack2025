set moduleName hash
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
set C_modelName {hash}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ mergeKipadStrm int 32 regular {fifo 0 volatile }  }
	{ mergeKipadLenStrm int 64 regular {fifo 0 volatile }  }
	{ eMergeKipadLenStrm int 1 regular {fifo 0 volatile }  }
	{ msgHashStrm int 256 regular {fifo 1 volatile }  }
	{ eMsgHashStrm int 1 regular {fifo 1 volatile }  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "mergeKipadStrm", "interface" : "fifo", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "mergeKipadLenStrm", "interface" : "fifo", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "eMergeKipadLenStrm", "interface" : "fifo", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "msgHashStrm", "interface" : "fifo", "bitwidth" : 256, "direction" : "WRITEONLY"} , 
 	{ "Name" : "eMsgHashStrm", "interface" : "fifo", "bitwidth" : 1, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 32
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_continue sc_in sc_logic 1 continue -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ mergeKipadStrm_dout sc_in sc_lv 32 signal 0 } 
	{ mergeKipadStrm_empty_n sc_in sc_logic 1 signal 0 } 
	{ mergeKipadStrm_read sc_out sc_logic 1 signal 0 } 
	{ mergeKipadStrm_num_data_valid sc_in sc_lv 8 signal 0 } 
	{ mergeKipadStrm_fifo_cap sc_in sc_lv 8 signal 0 } 
	{ mergeKipadLenStrm_dout sc_in sc_lv 64 signal 1 } 
	{ mergeKipadLenStrm_empty_n sc_in sc_logic 1 signal 1 } 
	{ mergeKipadLenStrm_read sc_out sc_logic 1 signal 1 } 
	{ mergeKipadLenStrm_num_data_valid sc_in sc_lv 3 signal 1 } 
	{ mergeKipadLenStrm_fifo_cap sc_in sc_lv 3 signal 1 } 
	{ eMergeKipadLenStrm_dout sc_in sc_lv 1 signal 2 } 
	{ eMergeKipadLenStrm_empty_n sc_in sc_logic 1 signal 2 } 
	{ eMergeKipadLenStrm_read sc_out sc_logic 1 signal 2 } 
	{ eMergeKipadLenStrm_num_data_valid sc_in sc_lv 3 signal 2 } 
	{ eMergeKipadLenStrm_fifo_cap sc_in sc_lv 3 signal 2 } 
	{ msgHashStrm_din sc_out sc_lv 256 signal 3 } 
	{ msgHashStrm_full_n sc_in sc_logic 1 signal 3 } 
	{ msgHashStrm_write sc_out sc_logic 1 signal 3 } 
	{ msgHashStrm_num_data_valid sc_in sc_lv 3 signal 3 } 
	{ msgHashStrm_fifo_cap sc_in sc_lv 3 signal 3 } 
	{ eMsgHashStrm_din sc_out sc_lv 1 signal 4 } 
	{ eMsgHashStrm_full_n sc_in sc_logic 1 signal 4 } 
	{ eMsgHashStrm_write sc_out sc_logic 1 signal 4 } 
	{ eMsgHashStrm_num_data_valid sc_in sc_lv 3 signal 4 } 
	{ eMsgHashStrm_fifo_cap sc_in sc_lv 3 signal 4 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_continue", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "continue", "bundle":{"name": "ap_continue", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "mergeKipadStrm_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mergeKipadStrm", "role": "dout" }} , 
 	{ "name": "mergeKipadStrm_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "mergeKipadStrm", "role": "empty_n" }} , 
 	{ "name": "mergeKipadStrm_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "mergeKipadStrm", "role": "read" }} , 
 	{ "name": "mergeKipadStrm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "mergeKipadStrm", "role": "num_data_valid" }} , 
 	{ "name": "mergeKipadStrm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "mergeKipadStrm", "role": "fifo_cap" }} , 
 	{ "name": "mergeKipadLenStrm_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "mergeKipadLenStrm", "role": "dout" }} , 
 	{ "name": "mergeKipadLenStrm_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "mergeKipadLenStrm", "role": "empty_n" }} , 
 	{ "name": "mergeKipadLenStrm_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "mergeKipadLenStrm", "role": "read" }} , 
 	{ "name": "mergeKipadLenStrm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "mergeKipadLenStrm", "role": "num_data_valid" }} , 
 	{ "name": "mergeKipadLenStrm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "mergeKipadLenStrm", "role": "fifo_cap" }} , 
 	{ "name": "eMergeKipadLenStrm_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "eMergeKipadLenStrm", "role": "dout" }} , 
 	{ "name": "eMergeKipadLenStrm_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "eMergeKipadLenStrm", "role": "empty_n" }} , 
 	{ "name": "eMergeKipadLenStrm_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "eMergeKipadLenStrm", "role": "read" }} , 
 	{ "name": "eMergeKipadLenStrm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "eMergeKipadLenStrm", "role": "num_data_valid" }} , 
 	{ "name": "eMergeKipadLenStrm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "eMergeKipadLenStrm", "role": "fifo_cap" }} , 
 	{ "name": "msgHashStrm_din", "direction": "out", "datatype": "sc_lv", "bitwidth":256, "type": "signal", "bundle":{"name": "msgHashStrm", "role": "din" }} , 
 	{ "name": "msgHashStrm_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "msgHashStrm", "role": "full_n" }} , 
 	{ "name": "msgHashStrm_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "msgHashStrm", "role": "write" }} , 
 	{ "name": "msgHashStrm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "msgHashStrm", "role": "num_data_valid" }} , 
 	{ "name": "msgHashStrm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "msgHashStrm", "role": "fifo_cap" }} , 
 	{ "name": "eMsgHashStrm_din", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "eMsgHashStrm", "role": "din" }} , 
 	{ "name": "eMsgHashStrm_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "eMsgHashStrm", "role": "full_n" }} , 
 	{ "name": "eMsgHashStrm_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "eMsgHashStrm", "role": "write" }} , 
 	{ "name": "eMsgHashStrm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "eMsgHashStrm", "role": "num_data_valid" }} , 
 	{ "name": "eMsgHashStrm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "eMsgHashStrm", "role": "fifo_cap" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1"],
		"CDFG" : "hash",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "mergeKipadStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "128", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_sha256_top_32_256_s_fu_30", "Port" : "mergeKopadStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "mergeKipadLenStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "4", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_sha256_top_32_256_s_fu_30", "Port" : "mergeKopadLenStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "eMergeKipadLenStrm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "4", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_sha256_top_32_256_s_fu_30", "Port" : "eMergeKopadLenStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "msgHashStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["0","0"], "DependentChan" : "0", "DependentChanDepth" : "4", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_sha256_top_32_256_s_fu_30", "Port" : "hshStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "eMsgHashStrm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["0","0"], "DependentChan" : "0", "DependentChanDepth" : "4", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_sha256_top_32_256_s_fu_30", "Port" : "eHshStrm", "Inst_start_state" : "1", "Inst_end_state" : "2"}]}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30", "Parent" : "0", "Child" : ["2", "13", "16", "31", "52", "53", "54", "55", "56", "57", "58", "59", "60", "61", "62"],
		"CDFG" : "sha256_top_32_256_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Dataflow", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "1",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"InputProcess" : [
			{"ID" : "2", "Name" : "preProcessing_U0"}],
		"OutputProcess" : [
			{"ID" : "31", "Name" : "sha256Digest_256_U0"}],
		"Port" : [
			{"Name" : "mergeKopadStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "2", "SubInstance" : "preProcessing_U0", "Port" : "mergeKipadStrm"}]},
			{"Name" : "mergeKopadLenStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "2", "SubInstance" : "preProcessing_U0", "Port" : "mergeKipadLenStrm"}]},
			{"Name" : "eMergeKopadLenStrm", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "2", "SubInstance" : "preProcessing_U0", "Port" : "eMergeKipadLenStrm"}]},
			{"Name" : "hshStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "31", "SubInstance" : "sha256Digest_256_U0", "Port" : "msgHashStrm"}]},
			{"Name" : "eHshStrm", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "31", "SubInstance" : "sha256Digest_256_U0", "Port" : "eMsgHashStrm"}]}]},
	{"ID" : "2", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.preProcessing_U0", "Parent" : "1", "Child" : ["3", "7", "9", "12"],
		"CDFG" : "preProcessing",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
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
			{"Name" : "mergeKipadStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "mergeKipadStrm_blk_n", "Type" : "RtlSignal"}],
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "grp_preProcessing_Pipeline_LOOP_SHA256_GEN_FULL_BLKS_fu_634", "Port" : "mergeKipadStrm", "Inst_start_state" : "9", "Inst_end_state" : "10"},
					{"ID" : "7", "SubInstance" : "grp_preProcessing_Pipeline_LOOP_SHA256_READ_TAIL_FULL_fu_643", "Port" : "mergeKipadStrm", "Inst_start_state" : "35", "Inst_end_state" : "36"}]},
			{"Name" : "mergeKipadLenStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "mergeKipadLenStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "eMergeKipadLenStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "eMergeKipadLenStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "blk_strm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["16"], "DependentChan" : "52", "DependentChanDepth" : "32", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "blk_strm_blk_n", "Type" : "RtlSignal"}],
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "grp_preProcessing_Pipeline_LOOP_SHA256_GEN_FULL_BLKS_fu_634", "Port" : "blk_strm", "Inst_start_state" : "9", "Inst_end_state" : "10"}]},
			{"Name" : "nblk_strm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["13"], "DependentChan" : "53", "DependentChanDepth" : "32", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "nblk_strm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "end_nblk_strm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["13"], "DependentChan" : "54", "DependentChanDepth" : "32", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "end_nblk_strm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "LOOP_SHA256_GENENERATE_MAIN", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "44", "FirstState" : "ap_ST_fsm_state3", "LastState" : ["ap_ST_fsm_state34"], "QuitState" : ["ap_ST_fsm_state3"], "PreState" : ["ap_ST_fsm_state2"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "3", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.preProcessing_U0.grp_preProcessing_Pipeline_LOOP_SHA256_GEN_FULL_BLKS_fu_634", "Parent" : "2", "Child" : ["4", "5", "6"],
		"CDFG" : "preProcessing_Pipeline_LOOP_SHA256_GEN_FULL_BLKS",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "4", "EstimateLatencyMax" : "20",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "trunc_ln", "Type" : "None", "Direction" : "I"},
			{"Name" : "mergeKipadStrm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "mergeKipadStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "blk_strm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "blk_strm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "LOOP_SHA256_GEN_FULL_BLKS", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "16", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage2", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage2_subdone", "QuitState" : "ap_ST_fsm_pp0_stage2", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage2_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "4", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.preProcessing_U0.grp_preProcessing_Pipeline_LOOP_SHA256_GEN_FULL_BLKS_fu_634.icmp_58ns_58ns_1_2_1_U47", "Parent" : "3"},
	{"ID" : "5", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.preProcessing_U0.grp_preProcessing_Pipeline_LOOP_SHA256_GEN_FULL_BLKS_fu_634.add_58ns_58ns_58_2_1_U48", "Parent" : "3"},
	{"ID" : "6", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.preProcessing_U0.grp_preProcessing_Pipeline_LOOP_SHA256_GEN_FULL_BLKS_fu_634.flow_control_loop_pipe_sequential_init_U", "Parent" : "3"},
	{"ID" : "7", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.preProcessing_U0.grp_preProcessing_Pipeline_LOOP_SHA256_READ_TAIL_FULL_fu_643", "Parent" : "2", "Child" : ["8"],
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
	{"ID" : "8", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.preProcessing_U0.grp_preProcessing_Pipeline_LOOP_SHA256_READ_TAIL_FULL_fu_643.flow_control_loop_pipe_sequential_init_U", "Parent" : "7"},
	{"ID" : "9", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.preProcessing_U0.grp_preProcessing_Pipeline_LOOP_SHA256_GEN_COPY_TAIL_AND_ONE_fu_663", "Parent" : "2", "Child" : ["10", "11"],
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
			{"Name" : "b_6_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "b_5_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "b_4_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "b_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "LOOP_SHA256_GEN_COPY_TAIL_AND_ONE", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_state1", "FirstStateIter" : "", "FirstStateBlock" : "ap_ST_fsm_state1_blk", "LastState" : "ap_ST_fsm_state1", "LastStateIter" : "", "LastStateBlock" : "ap_ST_fsm_state1_blk", "QuitState" : "ap_ST_fsm_state1", "QuitStateIter" : "", "QuitStateBlock" : "ap_ST_fsm_state1_blk", "OneDepthLoop" : "1", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "10", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.preProcessing_U0.grp_preProcessing_Pipeline_LOOP_SHA256_GEN_COPY_TAIL_AND_ONE_fu_663.sparsemux_27_4_32_1_1_U69", "Parent" : "9"},
	{"ID" : "11", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.preProcessing_U0.grp_preProcessing_Pipeline_LOOP_SHA256_GEN_COPY_TAIL_AND_ONE_fu_663.flow_control_loop_pipe_sequential_init_U", "Parent" : "9"},
	{"ID" : "12", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.preProcessing_U0.add_59ns_59ns_59_2_1_U100", "Parent" : "2"},
	{"ID" : "13", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.dup_strm_U0", "Parent" : "1", "Child" : ["14"],
		"CDFG" : "dup_strm",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "6", "EstimateLatencyMax" : "6",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "2",
		"StartFifo" : "start_for_dup_strm_U0_U",
		"Port" : [
			{"Name" : "nblk_strm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["2"], "DependentChan" : "53", "DependentChanDepth" : "32", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "14", "SubInstance" : "grp_dup_strm_Pipeline_VITIS_LOOP_513_1_fu_62", "Port" : "nblk_strm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "end_nblk_strm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["2"], "DependentChan" : "54", "DependentChanDepth" : "32", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "end_nblk_strm_blk_n", "Type" : "RtlSignal"}],
				"SubConnect" : [
					{"ID" : "14", "SubInstance" : "grp_dup_strm_Pipeline_VITIS_LOOP_513_1_fu_62", "Port" : "end_nblk_strm", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "nblk_strm_schedule", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["16"], "DependentChan" : "55", "DependentChanDepth" : "32", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "14", "SubInstance" : "grp_dup_strm_Pipeline_VITIS_LOOP_513_1_fu_62", "Port" : "nblk_strm_schedule", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "end_nblk_strm_schedule", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["16"], "DependentChan" : "56", "DependentChanDepth" : "32", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "end_nblk_strm_schedule_blk_n", "Type" : "RtlSignal"}],
				"SubConnect" : [
					{"ID" : "14", "SubInstance" : "grp_dup_strm_Pipeline_VITIS_LOOP_513_1_fu_62", "Port" : "end_nblk_strm_schedule", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "nblk_strm_digest", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["31"], "DependentChan" : "57", "DependentChanDepth" : "32", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "14", "SubInstance" : "grp_dup_strm_Pipeline_VITIS_LOOP_513_1_fu_62", "Port" : "nblk_strm_digest", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "end_nblk_strm_digest", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["31"], "DependentChan" : "58", "DependentChanDepth" : "32", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "end_nblk_strm_digest_blk_n", "Type" : "RtlSignal"}],
				"SubConnect" : [
					{"ID" : "14", "SubInstance" : "grp_dup_strm_Pipeline_VITIS_LOOP_513_1_fu_62", "Port" : "end_nblk_strm_digest", "Inst_start_state" : "2", "Inst_end_state" : "3"}]}]},
	{"ID" : "14", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.dup_strm_U0.grp_dup_strm_Pipeline_VITIS_LOOP_513_1_fu_62", "Parent" : "13", "Child" : ["15"],
		"CDFG" : "dup_strm_Pipeline_VITIS_LOOP_513_1",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "3", "EstimateLatencyMax" : "3",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "e", "Type" : "None", "Direction" : "I"},
			{"Name" : "nblk_strm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "nblk_strm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "nblk_strm_schedule", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "nblk_strm_schedule_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "end_nblk_strm_schedule", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "end_nblk_strm_schedule_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "nblk_strm_digest", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "nblk_strm_digest_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "end_nblk_strm_digest", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "end_nblk_strm_digest_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "end_nblk_strm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "end_nblk_strm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_513_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "15", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.dup_strm_U0.grp_dup_strm_Pipeline_VITIS_LOOP_513_1_fu_62.flow_control_loop_pipe_sequential_init_U", "Parent" : "14"},
	{"ID" : "16", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.generateMsgSchedule_U0", "Parent" : "1", "Child" : ["17", "20", "29", "30"],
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
		"StartSource" : "2",
		"StartFifo" : "start_for_generateMsgSchedule_U0_U",
		"Port" : [
			{"Name" : "blk_strm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["2"], "DependentChan" : "52", "DependentChanDepth" : "32", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "blk_strm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "nblk_strm_schedule", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["13"], "DependentChan" : "55", "DependentChanDepth" : "32", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "nblk_strm_schedule_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "end_nblk_strm_schedule", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["13"], "DependentChan" : "56", "DependentChanDepth" : "32", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "end_nblk_strm_schedule_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "w_strm", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["31"], "DependentChan" : "59", "DependentChanDepth" : "128", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "17", "SubInstance" : "grp_generateMsgSchedule_Pipeline_LOOP_SHA256_EMIT_INIT_WORDS_fu_441", "Port" : "w_strm", "Inst_start_state" : "8", "Inst_end_state" : "9"},
					{"ID" : "20", "SubInstance" : "grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463", "Port" : "w_strm", "Inst_start_state" : "10", "Inst_end_state" : "11"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_537_2", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "12", "FirstState" : "ap_ST_fsm_state4", "LastState" : ["ap_ST_fsm_state11"], "QuitState" : ["ap_ST_fsm_state6"], "PreState" : ["ap_ST_fsm_state3"], "PostState" : ["ap_ST_fsm_state12"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_535_1", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "12", "FirstState" : "ap_ST_fsm_state3", "LastState" : ["ap_ST_fsm_state12"], "QuitState" : ["ap_ST_fsm_state3"], "PreState" : ["ap_ST_fsm_state2"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "17", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.generateMsgSchedule_U0.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_EMIT_INIT_WORDS_fu_441", "Parent" : "16", "Child" : ["18", "19"],
		"CDFG" : "generateMsgSchedule_Pipeline_LOOP_SHA256_EMIT_INIT_WORDS",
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
			{"Name" : "empty", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_1", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_2", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_3", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_4", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_5", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_6", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_7", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_8", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_9", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_15", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_10", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_11", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_12", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_13", "Type" : "None", "Direction" : "I"},
			{"Name" : "W_14", "Type" : "None", "Direction" : "I"},
			{"Name" : "w_strm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "w_strm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "LOOP_SHA256_EMIT_INIT_WORDS", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "18", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.generateMsgSchedule_U0.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_EMIT_INIT_WORDS_fu_441.sparsemux_33_4_32_1_1_U121", "Parent" : "17"},
	{"ID" : "19", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.generateMsgSchedule_U0.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_EMIT_INIT_WORDS_fu_441.flow_control_loop_pipe_sequential_init_U", "Parent" : "17"},
	{"ID" : "20", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.generateMsgSchedule_U0.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463", "Parent" : "16", "Child" : ["21", "22", "23", "24", "25", "26", "27", "28"],
		"CDFG" : "generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "50", "EstimateLatencyMax" : "50",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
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
			{"Name" : "sig1_cache_54", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig1_cache_53", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig1_cache_52", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig1_cache_51", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig1_cache_50", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig1_cache_49", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig0_cache_56", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig0_cache_14", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig0_cache_55", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig0_cache_12", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig0_cache_54", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig0_cache_10", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig0_cache_53", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig0_cache_8", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig0_cache_52", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig0_cache_6", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig0_cache_51", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig0_cache_4", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig0_cache_50", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig0_cache_2", "Type" : "None", "Direction" : "I"},
			{"Name" : "sig0_cache_49", "Type" : "None", "Direction" : "I"},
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
			{"Name" : "w_strm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "w_strm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "LOOP_SHA256_PREPARE_WT64", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter2", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter2", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "21", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.generateMsgSchedule_U0.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463.sparsemux_33_4_32_1_1_U139", "Parent" : "20"},
	{"ID" : "22", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.generateMsgSchedule_U0.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463.sparsemux_33_4_32_1_1_U140", "Parent" : "20"},
	{"ID" : "23", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.generateMsgSchedule_U0.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463.sparsemux_33_4_32_1_1_U141", "Parent" : "20"},
	{"ID" : "24", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.generateMsgSchedule_U0.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463.sparsemux_33_4_32_1_1_U142", "Parent" : "20"},
	{"ID" : "25", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.generateMsgSchedule_U0.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463.add_32ns_32ns_32_2_1_U143", "Parent" : "20"},
	{"ID" : "26", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.generateMsgSchedule_U0.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463.add_32ns_32ns_32_2_1_U144", "Parent" : "20"},
	{"ID" : "27", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.generateMsgSchedule_U0.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463.add_32ns_32ns_32_1_1_U145", "Parent" : "20"},
	{"ID" : "28", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.generateMsgSchedule_U0.grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_463.flow_control_loop_pipe_sequential_init_U", "Parent" : "20"},
	{"ID" : "29", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.generateMsgSchedule_U0.icmp_64ns_64ns_1_3_1_U196", "Parent" : "16"},
	{"ID" : "30", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.generateMsgSchedule_U0.add_64ns_64ns_64_3_1_U197", "Parent" : "16"},
	{"ID" : "31", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.sha256Digest_256_U0", "Parent" : "1", "Child" : ["32", "50", "51"],
		"CDFG" : "sha256Digest_256_s",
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
		"StartSource" : "13",
		"StartFifo" : "start_for_sha256Digest_256_U0_U",
		"Port" : [
			{"Name" : "nblk_strm_digest", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["13"], "DependentChan" : "57", "DependentChanDepth" : "32", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "nblk_strm_digest_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "end_nblk_strm_digest", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["13"], "DependentChan" : "58", "DependentChanDepth" : "32", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "end_nblk_strm_digest_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "w_strm", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["16"], "DependentChan" : "59", "DependentChanDepth" : "128", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "32", "SubInstance" : "grp_sha256Digest_256_Pipeline_LOOP_SHA256_UPDATE_64_ROUNDS_fu_273", "Port" : "w_strm", "Inst_start_state" : "7", "Inst_end_state" : "8"}]},
			{"Name" : "msgHashStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "msgHashStrm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "eMsgHashStrm", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "eMsgHashStrm_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "LOOP_SHA256_DIGEST_NBLK", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "9", "FirstState" : "ap_ST_fsm_state4", "LastState" : ["ap_ST_fsm_state9"], "QuitState" : ["ap_ST_fsm_state7"], "PreState" : ["ap_ST_fsm_state3"], "PostState" : ["ap_ST_fsm_state3"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "LOOP_SHA256_DIGEST_MAIN", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "9", "FirstState" : "ap_ST_fsm_state3", "LastState" : ["ap_ST_fsm_state7"], "QuitState" : ["ap_ST_fsm_state3"], "PreState" : ["ap_ST_fsm_state2"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "32", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.sha256Digest_256_U0.grp_sha256Digest_256_Pipeline_LOOP_SHA256_UPDATE_64_ROUNDS_fu_273", "Parent" : "31", "Child" : ["33", "34", "35", "36", "37", "38", "39", "40", "41", "42", "43", "44", "45", "46", "47", "48", "49"],
		"CDFG" : "sha256Digest_256_Pipeline_LOOP_SHA256_UPDATE_64_ROUNDS",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "260", "EstimateLatencyMax" : "260",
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
			{"Name" : "e", "Type" : "None", "Direction" : "I"},
			{"Name" : "d", "Type" : "None", "Direction" : "I"},
			{"Name" : "c", "Type" : "None", "Direction" : "I"},
			{"Name" : "b", "Type" : "None", "Direction" : "I"},
			{"Name" : "a", "Type" : "None", "Direction" : "I"},
			{"Name" : "w_strm", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "w_strm_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "add_ln7298_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "add_ln7307_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "add_ln7316_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "add_ln7325_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "add_ln7334_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "add_ln7343_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "add_ln7352_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "add_ln7361_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "LOOP_SHA256_UPDATE_64_ROUNDS", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "4", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage2", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage2_subdone", "QuitState" : "ap_ST_fsm_pp0_stage2", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage2_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "33", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.sha256Digest_256_U0.grp_sha256Digest_256_Pipeline_LOOP_SHA256_UPDATE_64_ROUNDS_fu_273.sparsemux_129_6_32_1_1_U203", "Parent" : "32"},
	{"ID" : "34", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.sha256Digest_256_U0.grp_sha256Digest_256_Pipeline_LOOP_SHA256_UPDATE_64_ROUNDS_fu_273.add_32ns_32ns_32_2_1_U204", "Parent" : "32"},
	{"ID" : "35", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.sha256Digest_256_U0.grp_sha256Digest_256_Pipeline_LOOP_SHA256_UPDATE_64_ROUNDS_fu_273.add_32ns_32ns_32_2_1_U205", "Parent" : "32"},
	{"ID" : "36", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.sha256Digest_256_U0.grp_sha256Digest_256_Pipeline_LOOP_SHA256_UPDATE_64_ROUNDS_fu_273.add_32ns_32ns_32_2_1_U206", "Parent" : "32"},
	{"ID" : "37", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.sha256Digest_256_U0.grp_sha256Digest_256_Pipeline_LOOP_SHA256_UPDATE_64_ROUNDS_fu_273.add_32ns_32ns_32_2_1_U207", "Parent" : "32"},
	{"ID" : "38", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.sha256Digest_256_U0.grp_sha256Digest_256_Pipeline_LOOP_SHA256_UPDATE_64_ROUNDS_fu_273.add_32ns_32ns_32_2_1_U208", "Parent" : "32"},
	{"ID" : "39", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.sha256Digest_256_U0.grp_sha256Digest_256_Pipeline_LOOP_SHA256_UPDATE_64_ROUNDS_fu_273.add_32ns_32ns_32_2_1_U209", "Parent" : "32"},
	{"ID" : "40", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.sha256Digest_256_U0.grp_sha256Digest_256_Pipeline_LOOP_SHA256_UPDATE_64_ROUNDS_fu_273.add_32ns_32ns_32_2_1_U210", "Parent" : "32"},
	{"ID" : "41", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.sha256Digest_256_U0.grp_sha256Digest_256_Pipeline_LOOP_SHA256_UPDATE_64_ROUNDS_fu_273.add_32ns_32ns_32_2_1_U211", "Parent" : "32"},
	{"ID" : "42", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.sha256Digest_256_U0.grp_sha256Digest_256_Pipeline_LOOP_SHA256_UPDATE_64_ROUNDS_fu_273.add_32ns_32ns_32_2_1_U212", "Parent" : "32"},
	{"ID" : "43", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.sha256Digest_256_U0.grp_sha256Digest_256_Pipeline_LOOP_SHA256_UPDATE_64_ROUNDS_fu_273.add_32ns_32ns_32_2_1_U213", "Parent" : "32"},
	{"ID" : "44", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.sha256Digest_256_U0.grp_sha256Digest_256_Pipeline_LOOP_SHA256_UPDATE_64_ROUNDS_fu_273.add_32ns_32ns_32_2_1_U214", "Parent" : "32"},
	{"ID" : "45", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.sha256Digest_256_U0.grp_sha256Digest_256_Pipeline_LOOP_SHA256_UPDATE_64_ROUNDS_fu_273.add_32ns_32ns_32_2_1_U215", "Parent" : "32"},
	{"ID" : "46", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.sha256Digest_256_U0.grp_sha256Digest_256_Pipeline_LOOP_SHA256_UPDATE_64_ROUNDS_fu_273.add_32ns_32ns_32_2_1_U216", "Parent" : "32"},
	{"ID" : "47", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.sha256Digest_256_U0.grp_sha256Digest_256_Pipeline_LOOP_SHA256_UPDATE_64_ROUNDS_fu_273.add_32ns_32ns_32_2_1_U217", "Parent" : "32"},
	{"ID" : "48", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.sha256Digest_256_U0.grp_sha256Digest_256_Pipeline_LOOP_SHA256_UPDATE_64_ROUNDS_fu_273.add_32ns_32ns_32_2_1_U218", "Parent" : "32"},
	{"ID" : "49", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.sha256Digest_256_U0.grp_sha256Digest_256_Pipeline_LOOP_SHA256_UPDATE_64_ROUNDS_fu_273.flow_control_loop_pipe_sequential_init_U", "Parent" : "32"},
	{"ID" : "50", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.sha256Digest_256_U0.icmp_64ns_64ns_1_3_1_U237", "Parent" : "31"},
	{"ID" : "51", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.sha256Digest_256_U0.add_64ns_64ns_64_3_1_U238", "Parent" : "31"},
	{"ID" : "52", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.blk_strm_U", "Parent" : "1"},
	{"ID" : "53", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.nblk_strm_U", "Parent" : "1"},
	{"ID" : "54", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.end_nblk_strm_U", "Parent" : "1"},
	{"ID" : "55", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.nblk_strm_schedule_U", "Parent" : "1"},
	{"ID" : "56", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.end_nblk_strm_schedule_U", "Parent" : "1"},
	{"ID" : "57", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.nblk_strm_digest_U", "Parent" : "1"},
	{"ID" : "58", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.end_nblk_strm_digest_U", "Parent" : "1"},
	{"ID" : "59", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.w_strm_U", "Parent" : "1"},
	{"ID" : "60", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.start_for_dup_strm_U0_U", "Parent" : "1"},
	{"ID" : "61", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.start_for_generateMsgSchedule_U0_U", "Parent" : "1"},
	{"ID" : "62", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_sha256_top_32_256_s_fu_30.start_for_sha256Digest_256_U0_U", "Parent" : "1"}]}


set ArgLastReadFirstWriteLatency {
	hash {
		mergeKipadStrm {Type I LastRead 29 FirstWrite -1}
		mergeKipadLenStrm {Type I LastRead 2 FirstWrite -1}
		eMergeKipadLenStrm {Type I LastRead 32 FirstWrite -1}
		msgHashStrm {Type O LastRead -1 FirstWrite 6}
		eMsgHashStrm {Type O LastRead -1 FirstWrite 2}}
	sha256_top_32_256_s {
		mergeKopadStrm {Type I LastRead 29 FirstWrite -1}
		mergeKopadLenStrm {Type I LastRead 2 FirstWrite -1}
		eMergeKopadLenStrm {Type I LastRead 32 FirstWrite -1}
		hshStrm {Type O LastRead -1 FirstWrite 6}
		eHshStrm {Type O LastRead -1 FirstWrite 2}}
	preProcessing {
		mergeKipadStrm {Type I LastRead 29 FirstWrite -1}
		mergeKipadLenStrm {Type I LastRead 2 FirstWrite -1}
		eMergeKipadLenStrm {Type I LastRead 32 FirstWrite -1}
		blk_strm {Type O LastRead -1 FirstWrite 11}
		nblk_strm {Type O LastRead -1 FirstWrite 7}
		end_nblk_strm {Type O LastRead -1 FirstWrite 2}}
	preProcessing_Pipeline_LOOP_SHA256_GEN_FULL_BLKS {
		trunc_ln {Type I LastRead 0 FirstWrite -1}
		mergeKipadStrm {Type I LastRead 18 FirstWrite -1}
		blk_strm {Type O LastRead -1 FirstWrite 18}}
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
		full_words_out {Type O LastRead -1 FirstWrite 0}}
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
		b_6_out {Type O LastRead -1 FirstWrite 0}
		b_5_out {Type O LastRead -1 FirstWrite 0}
		b_4_out {Type O LastRead -1 FirstWrite 0}
		b_out {Type O LastRead -1 FirstWrite 0}}
	dup_strm {
		nblk_strm {Type I LastRead 1 FirstWrite -1}
		end_nblk_strm {Type I LastRead 1 FirstWrite -1}
		nblk_strm_schedule {Type O LastRead -1 FirstWrite 1}
		end_nblk_strm_schedule {Type O LastRead -1 FirstWrite 1}
		nblk_strm_digest {Type O LastRead -1 FirstWrite 1}
		end_nblk_strm_digest {Type O LastRead -1 FirstWrite 1}}
	dup_strm_Pipeline_VITIS_LOOP_513_1 {
		e {Type I LastRead 0 FirstWrite -1}
		nblk_strm {Type I LastRead 1 FirstWrite -1}
		nblk_strm_schedule {Type O LastRead -1 FirstWrite 1}
		end_nblk_strm_schedule {Type O LastRead -1 FirstWrite 1}
		nblk_strm_digest {Type O LastRead -1 FirstWrite 1}
		end_nblk_strm_digest {Type O LastRead -1 FirstWrite 1}
		end_nblk_strm {Type I LastRead 1 FirstWrite -1}}
	generateMsgSchedule {
		blk_strm {Type I LastRead 6 FirstWrite -1}
		nblk_strm_schedule {Type I LastRead 2 FirstWrite -1}
		end_nblk_strm_schedule {Type I LastRead 6 FirstWrite -1}
		w_strm {Type O LastRead -1 FirstWrite 1}}
	generateMsgSchedule_Pipeline_LOOP_SHA256_EMIT_INIT_WORDS {
		empty {Type I LastRead 0 FirstWrite -1}
		W_1 {Type I LastRead 0 FirstWrite -1}
		W_2 {Type I LastRead 0 FirstWrite -1}
		W_3 {Type I LastRead 0 FirstWrite -1}
		W_4 {Type I LastRead 0 FirstWrite -1}
		W_5 {Type I LastRead 0 FirstWrite -1}
		W_6 {Type I LastRead 0 FirstWrite -1}
		W_7 {Type I LastRead 0 FirstWrite -1}
		W_8 {Type I LastRead 0 FirstWrite -1}
		W_9 {Type I LastRead 0 FirstWrite -1}
		W_15 {Type I LastRead 0 FirstWrite -1}
		W_10 {Type I LastRead 0 FirstWrite -1}
		W_11 {Type I LastRead 0 FirstWrite -1}
		W_12 {Type I LastRead 0 FirstWrite -1}
		W_13 {Type I LastRead 0 FirstWrite -1}
		W_14 {Type I LastRead 0 FirstWrite -1}
		w_strm {Type O LastRead -1 FirstWrite 1}}
	generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64 {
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
		sig1_cache_54 {Type I LastRead 0 FirstWrite -1}
		sig1_cache_53 {Type I LastRead 0 FirstWrite -1}
		sig1_cache_52 {Type I LastRead 0 FirstWrite -1}
		sig1_cache_51 {Type I LastRead 0 FirstWrite -1}
		sig1_cache_50 {Type I LastRead 0 FirstWrite -1}
		sig1_cache_49 {Type I LastRead 0 FirstWrite -1}
		sig0_cache_56 {Type I LastRead 0 FirstWrite -1}
		sig0_cache_14 {Type I LastRead 0 FirstWrite -1}
		sig0_cache_55 {Type I LastRead 0 FirstWrite -1}
		sig0_cache_12 {Type I LastRead 0 FirstWrite -1}
		sig0_cache_54 {Type I LastRead 0 FirstWrite -1}
		sig0_cache_10 {Type I LastRead 0 FirstWrite -1}
		sig0_cache_53 {Type I LastRead 0 FirstWrite -1}
		sig0_cache_8 {Type I LastRead 0 FirstWrite -1}
		sig0_cache_52 {Type I LastRead 0 FirstWrite -1}
		sig0_cache_6 {Type I LastRead 0 FirstWrite -1}
		sig0_cache_51 {Type I LastRead 0 FirstWrite -1}
		sig0_cache_4 {Type I LastRead 0 FirstWrite -1}
		sig0_cache_50 {Type I LastRead 0 FirstWrite -1}
		sig0_cache_2 {Type I LastRead 0 FirstWrite -1}
		sig0_cache_49 {Type I LastRead 0 FirstWrite -1}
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
		w_strm {Type O LastRead -1 FirstWrite 2}}
	sha256Digest_256_s {
		nblk_strm_digest {Type I LastRead 2 FirstWrite -1}
		end_nblk_strm_digest {Type I LastRead 6 FirstWrite -1}
		w_strm {Type I LastRead 1 FirstWrite -1}
		msgHashStrm {Type O LastRead -1 FirstWrite 6}
		eMsgHashStrm {Type O LastRead -1 FirstWrite 2}}
	sha256Digest_256_Pipeline_LOOP_SHA256_UPDATE_64_ROUNDS {
		h {Type I LastRead 0 FirstWrite -1}
		g {Type I LastRead 0 FirstWrite -1}
		f {Type I LastRead 0 FirstWrite -1}
		e {Type I LastRead 0 FirstWrite -1}
		d {Type I LastRead 0 FirstWrite -1}
		c {Type I LastRead 0 FirstWrite -1}
		b {Type I LastRead 0 FirstWrite -1}
		a {Type I LastRead 0 FirstWrite -1}
		w_strm {Type I LastRead 1 FirstWrite -1}
		add_ln7298_out {Type O LastRead -1 FirstWrite 2}
		add_ln7307_out {Type O LastRead -1 FirstWrite 2}
		add_ln7316_out {Type O LastRead -1 FirstWrite 2}
		add_ln7325_out {Type O LastRead -1 FirstWrite 2}
		add_ln7334_out {Type O LastRead -1 FirstWrite 2}
		add_ln7343_out {Type O LastRead -1 FirstWrite 2}
		add_ln7352_out {Type O LastRead -1 FirstWrite 2}
		add_ln7361_out {Type O LastRead -1 FirstWrite 2}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "-1", "Max" : "-1"}
	, {"Name" : "Interval", "Min" : "-1", "Max" : "-1"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	mergeKipadStrm { ap_fifo {  { mergeKipadStrm_dout fifo_data_in 0 32 }  { mergeKipadStrm_empty_n fifo_status 0 1 }  { mergeKipadStrm_read fifo_port_we 1 1 }  { mergeKipadStrm_num_data_valid fifo_status_num_data_valid 0 8 }  { mergeKipadStrm_fifo_cap fifo_update 0 8 } } }
	mergeKipadLenStrm { ap_fifo {  { mergeKipadLenStrm_dout fifo_data_in 0 64 }  { mergeKipadLenStrm_empty_n fifo_status 0 1 }  { mergeKipadLenStrm_read fifo_port_we 1 1 }  { mergeKipadLenStrm_num_data_valid fifo_status_num_data_valid 0 3 }  { mergeKipadLenStrm_fifo_cap fifo_update 0 3 } } }
	eMergeKipadLenStrm { ap_fifo {  { eMergeKipadLenStrm_dout fifo_data_in 0 1 }  { eMergeKipadLenStrm_empty_n fifo_status 0 1 }  { eMergeKipadLenStrm_read fifo_port_we 1 1 }  { eMergeKipadLenStrm_num_data_valid fifo_status_num_data_valid 0 3 }  { eMergeKipadLenStrm_fifo_cap fifo_update 0 3 } } }
	msgHashStrm { ap_fifo {  { msgHashStrm_din fifo_data_in 1 256 }  { msgHashStrm_full_n fifo_status 0 1 }  { msgHashStrm_write fifo_port_we 1 1 }  { msgHashStrm_num_data_valid fifo_status_num_data_valid 0 3 }  { msgHashStrm_fifo_cap fifo_update 0 3 } } }
	eMsgHashStrm { ap_fifo {  { eMsgHashStrm_din fifo_data_in 1 1 }  { eMsgHashStrm_full_n fifo_status 0 1 }  { eMsgHashStrm_write fifo_port_we 1 1 }  { eMsgHashStrm_num_data_valid fifo_status_num_data_valid 0 3 }  { eMsgHashStrm_fifo_cap fifo_update 0 3 } } }
}
