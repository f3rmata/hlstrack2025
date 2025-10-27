set moduleName choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s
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
set C_modelName {choleskyAlt<false,3,choleskyTraits,x_complex,x_complex<ap_fixed >>}
set C_modelType { int 32 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ A_re_0_0_val int 16 regular  }
	{ A_re_0_1_val int 16 regular  }
	{ A_re_0_2_val int 16 regular  }
	{ A_re_1_1_val int 16 regular  }
	{ A_re_1_2_val int 16 regular  }
	{ A_re_2_2_val int 16 regular  }
	{ A_im_0_1_val int 16 regular  }
	{ A_im_0_2_val int 16 regular  }
	{ A_im_1_2_val int 16 regular  }
	{ L_re_0_0 int 16 regular {pointer 1}  }
	{ L_re_0_1 int 16 regular {pointer 1}  }
	{ L_re_0_2 int 16 regular {pointer 1}  }
	{ L_re_1_0 int 1 regular {pointer 1}  }
	{ L_re_1_1 int 16 regular {pointer 1}  }
	{ L_re_1_2 int 16 regular {pointer 1}  }
	{ L_re_2_0 int 1 regular {pointer 1}  }
	{ L_re_2_1 int 1 regular {pointer 1}  }
	{ L_re_2_2 int 16 regular {pointer 1}  }
	{ L_im_0_0 int 1 regular {pointer 1}  }
	{ L_im_0_1 int 16 regular {pointer 1}  }
	{ L_im_0_2 int 16 regular {pointer 1}  }
	{ L_im_1_0 int 1 regular {pointer 1}  }
	{ L_im_1_1 int 1 regular {pointer 1}  }
	{ L_im_1_2 int 16 regular {pointer 1}  }
	{ L_im_2_0 int 1 regular {pointer 1}  }
	{ L_im_2_1 int 1 regular {pointer 1}  }
	{ L_im_2_2 int 1 regular {pointer 1}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "A_re_0_0_val", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "A_re_0_1_val", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "A_re_0_2_val", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "A_re_1_1_val", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "A_re_1_2_val", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "A_re_2_2_val", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "A_im_0_1_val", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "A_im_0_2_val", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "A_im_1_2_val", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "L_re_0_0", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "L_re_0_1", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "L_re_0_2", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "L_re_1_0", "interface" : "wire", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "L_re_1_1", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "L_re_1_2", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "L_re_2_0", "interface" : "wire", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "L_re_2_1", "interface" : "wire", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "L_re_2_2", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "L_im_0_0", "interface" : "wire", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "L_im_0_1", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "L_im_0_2", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "L_im_1_0", "interface" : "wire", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "L_im_1_1", "interface" : "wire", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "L_im_1_2", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "L_im_2_0", "interface" : "wire", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "L_im_2_1", "interface" : "wire", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "L_im_2_2", "interface" : "wire", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "ap_return", "interface" : "wire", "bitwidth" : 32} ]}
# RTL Port declarations: 
set portNum 52
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ A_re_0_0_val sc_in sc_lv 16 signal 0 } 
	{ A_re_0_1_val sc_in sc_lv 16 signal 1 } 
	{ A_re_0_2_val sc_in sc_lv 16 signal 2 } 
	{ A_re_1_1_val sc_in sc_lv 16 signal 3 } 
	{ A_re_1_2_val sc_in sc_lv 16 signal 4 } 
	{ A_re_2_2_val sc_in sc_lv 16 signal 5 } 
	{ A_im_0_1_val sc_in sc_lv 16 signal 6 } 
	{ A_im_0_2_val sc_in sc_lv 16 signal 7 } 
	{ A_im_1_2_val sc_in sc_lv 16 signal 8 } 
	{ L_re_0_0 sc_out sc_lv 16 signal 9 } 
	{ L_re_0_0_ap_vld sc_out sc_logic 1 outvld 9 } 
	{ L_re_0_1 sc_out sc_lv 16 signal 10 } 
	{ L_re_0_1_ap_vld sc_out sc_logic 1 outvld 10 } 
	{ L_re_0_2 sc_out sc_lv 16 signal 11 } 
	{ L_re_0_2_ap_vld sc_out sc_logic 1 outvld 11 } 
	{ L_re_1_0 sc_out sc_lv 1 signal 12 } 
	{ L_re_1_0_ap_vld sc_out sc_logic 1 outvld 12 } 
	{ L_re_1_1 sc_out sc_lv 16 signal 13 } 
	{ L_re_1_1_ap_vld sc_out sc_logic 1 outvld 13 } 
	{ L_re_1_2 sc_out sc_lv 16 signal 14 } 
	{ L_re_1_2_ap_vld sc_out sc_logic 1 outvld 14 } 
	{ L_re_2_0 sc_out sc_lv 1 signal 15 } 
	{ L_re_2_0_ap_vld sc_out sc_logic 1 outvld 15 } 
	{ L_re_2_1 sc_out sc_lv 1 signal 16 } 
	{ L_re_2_1_ap_vld sc_out sc_logic 1 outvld 16 } 
	{ L_re_2_2 sc_out sc_lv 16 signal 17 } 
	{ L_re_2_2_ap_vld sc_out sc_logic 1 outvld 17 } 
	{ L_im_0_0 sc_out sc_lv 1 signal 18 } 
	{ L_im_0_0_ap_vld sc_out sc_logic 1 outvld 18 } 
	{ L_im_0_1 sc_out sc_lv 16 signal 19 } 
	{ L_im_0_1_ap_vld sc_out sc_logic 1 outvld 19 } 
	{ L_im_0_2 sc_out sc_lv 16 signal 20 } 
	{ L_im_0_2_ap_vld sc_out sc_logic 1 outvld 20 } 
	{ L_im_1_0 sc_out sc_lv 1 signal 21 } 
	{ L_im_1_0_ap_vld sc_out sc_logic 1 outvld 21 } 
	{ L_im_1_1 sc_out sc_lv 1 signal 22 } 
	{ L_im_1_1_ap_vld sc_out sc_logic 1 outvld 22 } 
	{ L_im_1_2 sc_out sc_lv 16 signal 23 } 
	{ L_im_1_2_ap_vld sc_out sc_logic 1 outvld 23 } 
	{ L_im_2_0 sc_out sc_lv 1 signal 24 } 
	{ L_im_2_0_ap_vld sc_out sc_logic 1 outvld 24 } 
	{ L_im_2_1 sc_out sc_lv 1 signal 25 } 
	{ L_im_2_1_ap_vld sc_out sc_logic 1 outvld 25 } 
	{ L_im_2_2 sc_out sc_lv 1 signal 26 } 
	{ L_im_2_2_ap_vld sc_out sc_logic 1 outvld 26 } 
	{ ap_return sc_out sc_lv 32 signal -1 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "A_re_0_0_val", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "A_re_0_0_val", "role": "default" }} , 
 	{ "name": "A_re_0_1_val", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "A_re_0_1_val", "role": "default" }} , 
 	{ "name": "A_re_0_2_val", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "A_re_0_2_val", "role": "default" }} , 
 	{ "name": "A_re_1_1_val", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "A_re_1_1_val", "role": "default" }} , 
 	{ "name": "A_re_1_2_val", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "A_re_1_2_val", "role": "default" }} , 
 	{ "name": "A_re_2_2_val", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "A_re_2_2_val", "role": "default" }} , 
 	{ "name": "A_im_0_1_val", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "A_im_0_1_val", "role": "default" }} , 
 	{ "name": "A_im_0_2_val", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "A_im_0_2_val", "role": "default" }} , 
 	{ "name": "A_im_1_2_val", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "A_im_1_2_val", "role": "default" }} , 
 	{ "name": "L_re_0_0", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "L_re_0_0", "role": "default" }} , 
 	{ "name": "L_re_0_0_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "L_re_0_0", "role": "ap_vld" }} , 
 	{ "name": "L_re_0_1", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "L_re_0_1", "role": "default" }} , 
 	{ "name": "L_re_0_1_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "L_re_0_1", "role": "ap_vld" }} , 
 	{ "name": "L_re_0_2", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "L_re_0_2", "role": "default" }} , 
 	{ "name": "L_re_0_2_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "L_re_0_2", "role": "ap_vld" }} , 
 	{ "name": "L_re_1_0", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "L_re_1_0", "role": "default" }} , 
 	{ "name": "L_re_1_0_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "L_re_1_0", "role": "ap_vld" }} , 
 	{ "name": "L_re_1_1", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "L_re_1_1", "role": "default" }} , 
 	{ "name": "L_re_1_1_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "L_re_1_1", "role": "ap_vld" }} , 
 	{ "name": "L_re_1_2", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "L_re_1_2", "role": "default" }} , 
 	{ "name": "L_re_1_2_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "L_re_1_2", "role": "ap_vld" }} , 
 	{ "name": "L_re_2_0", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "L_re_2_0", "role": "default" }} , 
 	{ "name": "L_re_2_0_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "L_re_2_0", "role": "ap_vld" }} , 
 	{ "name": "L_re_2_1", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "L_re_2_1", "role": "default" }} , 
 	{ "name": "L_re_2_1_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "L_re_2_1", "role": "ap_vld" }} , 
 	{ "name": "L_re_2_2", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "L_re_2_2", "role": "default" }} , 
 	{ "name": "L_re_2_2_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "L_re_2_2", "role": "ap_vld" }} , 
 	{ "name": "L_im_0_0", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "L_im_0_0", "role": "default" }} , 
 	{ "name": "L_im_0_0_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "L_im_0_0", "role": "ap_vld" }} , 
 	{ "name": "L_im_0_1", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "L_im_0_1", "role": "default" }} , 
 	{ "name": "L_im_0_1_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "L_im_0_1", "role": "ap_vld" }} , 
 	{ "name": "L_im_0_2", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "L_im_0_2", "role": "default" }} , 
 	{ "name": "L_im_0_2_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "L_im_0_2", "role": "ap_vld" }} , 
 	{ "name": "L_im_1_0", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "L_im_1_0", "role": "default" }} , 
 	{ "name": "L_im_1_0_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "L_im_1_0", "role": "ap_vld" }} , 
 	{ "name": "L_im_1_1", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "L_im_1_1", "role": "default" }} , 
 	{ "name": "L_im_1_1_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "L_im_1_1", "role": "ap_vld" }} , 
 	{ "name": "L_im_1_2", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "L_im_1_2", "role": "default" }} , 
 	{ "name": "L_im_1_2_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "L_im_1_2", "role": "ap_vld" }} , 
 	{ "name": "L_im_2_0", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "L_im_2_0", "role": "default" }} , 
 	{ "name": "L_im_2_0_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "L_im_2_0", "role": "ap_vld" }} , 
 	{ "name": "L_im_2_1", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "L_im_2_1", "role": "default" }} , 
 	{ "name": "L_im_2_1_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "L_im_2_1", "role": "ap_vld" }} , 
 	{ "name": "L_im_2_2", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "L_im_2_2", "role": "default" }} , 
 	{ "name": "L_im_2_2_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "L_im_2_2", "role": "ap_vld" }} , 
 	{ "name": "ap_return", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "ap_return", "role": "default" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "4", "9", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40"],
		"CDFG" : "choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "278", "EstimateLatencyMax" : "278",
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
			{"Name" : "A_re_1_1_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "A_re_1_2_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "A_re_2_2_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "A_im_0_1_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "A_im_0_2_val", "Type" : "None", "Direction" : "I"},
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
			{"Name" : "row_loop", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "74", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage55", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage55_subdone", "QuitState" : "ap_ST_fsm_pp0_stage54", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage54_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_cholesky_prod_sum_mult_ap_fixed_ap_fixed_ap_fixed_34_2_4_0_0_s_fu_606", "Parent" : "0", "Child" : ["2", "3"],
		"CDFG" : "cholesky_prod_sum_mult_ap_fixed_ap_fixed_ap_fixed_34_2_4_0_0_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "4", "EstimateLatencyMin" : "4", "EstimateLatencyMax" : "4",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "A_re", "Type" : "None", "Direction" : "I"},
			{"Name" : "A_im", "Type" : "None", "Direction" : "I"},
			{"Name" : "B", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "2", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_cholesky_prod_sum_mult_ap_fixed_ap_fixed_ap_fixed_34_2_4_0_0_s_fu_606.mul_32s_33s_65_3_1_U11", "Parent" : "1"},
	{"ID" : "3", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_cholesky_prod_sum_mult_ap_fixed_ap_fixed_ap_fixed_34_2_4_0_0_s_fu_606.mul_32s_33s_65_3_1_U12", "Parent" : "1"},
	{"ID" : "4", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_operator_mul_assign_fu_613", "Parent" : "0", "Child" : ["5", "6", "7", "8"],
		"CDFG" : "operator_mul_assign",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "2", "EstimateLatencyMin" : "2", "EstimateLatencyMax" : "2",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "this_re_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "this_im_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "rhs_re_val", "Type" : "None", "Direction" : "I"},
			{"Name" : "rhs_im_val", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "5", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_operator_mul_assign_fu_613.mul_16s_16s_32_1_1_U17", "Parent" : "4"},
	{"ID" : "6", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_operator_mul_assign_fu_613.mul_16s_16s_32_1_1_U18", "Parent" : "4"},
	{"ID" : "7", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_operator_mul_assign_fu_613.mul_16s_16s_32_1_1_U19", "Parent" : "4"},
	{"ID" : "8", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_operator_mul_assign_fu_613.mul_16s_16s_32_1_1_U20", "Parent" : "4"},
	{"ID" : "9", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_x_sqrt_17_2_4_0_0_s_fu_621", "Parent" : "0", "Child" : ["10", "11", "12", "13", "14", "15", "16", "17", "18"],
		"CDFG" : "x_sqrt_17_2_4_0_0_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "0", "ap_start" : "0", "ap_ready" : "0", "ap_done" : "0", "ap_continue" : "0", "ap_idle" : "0", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "64", "EstimateLatencyMin" : "64", "EstimateLatencyMax" : "64",
		"Combinational" : "0",
		"Datapath" : "1",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "x", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "10", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_x_sqrt_17_2_4_0_0_s_fu_621.dsqrt_64ns_64ns_64_57_no_dsp_0_U26", "Parent" : "9"},
	{"ID" : "11", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_x_sqrt_17_2_4_0_0_s_fu_621.ctlz_17_17_1_0_U27", "Parent" : "9"},
	{"ID" : "12", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_x_sqrt_17_2_4_0_0_s_fu_621.bitselect_1ns_54ns_32s_1_1_0_U28", "Parent" : "9"},
	{"ID" : "13", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_x_sqrt_17_2_4_0_0_s_fu_621.bitselect_1ns_54ns_32s_1_1_0_U29", "Parent" : "9"},
	{"ID" : "14", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_x_sqrt_17_2_4_0_0_s_fu_621.sparsemux_7_2_17_1_0_U30", "Parent" : "9"},
	{"ID" : "15", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_x_sqrt_17_2_4_0_0_s_fu_621.sparsemux_7_2_1_1_0_U31", "Parent" : "9"},
	{"ID" : "16", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_x_sqrt_17_2_4_0_0_s_fu_621.sparsemux_7_2_1_1_0_U32", "Parent" : "9"},
	{"ID" : "17", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_x_sqrt_17_2_4_0_0_s_fu_621.sparsemux_7_2_1_1_0_U33", "Parent" : "9"},
	{"ID" : "18", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_x_sqrt_17_2_4_0_0_s_fu_621.sparsemux_9_3_17_1_0_U34", "Parent" : "9"},
	{"ID" : "19", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fpext_32ns_64_2_no_dsp_1_U42", "Parent" : "0"},
	{"ID" : "20", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.frsqrt_32ns_32ns_32_15_full_dsp_1_U43", "Parent" : "0"},
	{"ID" : "21", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mul_16s_16s_32_1_1_U44", "Parent" : "0"},
	{"ID" : "22", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mul_16s_16s_32_1_1_U45", "Parent" : "0"},
	{"ID" : "23", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mul_16s_16s_32_1_1_U46", "Parent" : "0"},
	{"ID" : "24", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mul_16s_16s_32_1_1_U47", "Parent" : "0"},
	{"ID" : "25", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.ctlz_33_33_1_1_U48", "Parent" : "0"},
	{"ID" : "26", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.bitselect_1ns_54ns_32s_1_1_0_U49", "Parent" : "0"},
	{"ID" : "27", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.bitselect_1ns_54ns_32s_1_1_0_U50", "Parent" : "0"},
	{"ID" : "28", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_33_1_1_U51", "Parent" : "0"},
	{"ID" : "29", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_1_1_0_U52", "Parent" : "0"},
	{"ID" : "30", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_1_1_0_U53", "Parent" : "0"},
	{"ID" : "31", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_1_1_0_U54", "Parent" : "0"},
	{"ID" : "32", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.ctlz_33_33_1_1_U55", "Parent" : "0"},
	{"ID" : "33", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.bitselect_1ns_54ns_32s_1_1_0_U56", "Parent" : "0"},
	{"ID" : "34", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.bitselect_1ns_54ns_32s_1_1_0_U57", "Parent" : "0"},
	{"ID" : "35", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_33_1_1_U58", "Parent" : "0"},
	{"ID" : "36", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_1_1_0_U59", "Parent" : "0"},
	{"ID" : "37", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_1_1_0_U60", "Parent" : "0"},
	{"ID" : "38", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_1_1_0_U61", "Parent" : "0"},
	{"ID" : "39", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_33_1_1_U62", "Parent" : "0"},
	{"ID" : "40", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_sequential_init_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s {
		A_re_0_0_val {Type I LastRead 0 FirstWrite -1}
		A_re_0_1_val {Type I LastRead 0 FirstWrite -1}
		A_re_0_2_val {Type I LastRead 0 FirstWrite -1}
		A_re_1_1_val {Type I LastRead 0 FirstWrite -1}
		A_re_1_2_val {Type I LastRead 0 FirstWrite -1}
		A_re_2_2_val {Type I LastRead 0 FirstWrite -1}
		A_im_0_1_val {Type I LastRead 0 FirstWrite -1}
		A_im_0_2_val {Type I LastRead 0 FirstWrite -1}
		A_im_1_2_val {Type I LastRead 0 FirstWrite -1}
		L_re_0_0 {Type O LastRead -1 FirstWrite 128}
		L_re_0_1 {Type O LastRead -1 FirstWrite 56}
		L_re_0_2 {Type O LastRead -1 FirstWrite 6}
		L_re_1_0 {Type O LastRead -1 FirstWrite 128}
		L_re_1_1 {Type O LastRead -1 FirstWrite 129}
		L_re_1_2 {Type O LastRead -1 FirstWrite 19}
		L_re_2_0 {Type O LastRead -1 FirstWrite 128}
		L_re_2_1 {Type O LastRead -1 FirstWrite 128}
		L_re_2_2 {Type O LastRead -1 FirstWrite 128}
		L_im_0_0 {Type O LastRead -1 FirstWrite 128}
		L_im_0_1 {Type O LastRead -1 FirstWrite 56}
		L_im_0_2 {Type O LastRead -1 FirstWrite 6}
		L_im_1_0 {Type O LastRead -1 FirstWrite 128}
		L_im_1_1 {Type O LastRead -1 FirstWrite 129}
		L_im_1_2 {Type O LastRead -1 FirstWrite 19}
		L_im_2_0 {Type O LastRead -1 FirstWrite 128}
		L_im_2_1 {Type O LastRead -1 FirstWrite 128}
		L_im_2_2 {Type O LastRead -1 FirstWrite 128}}
	cholesky_prod_sum_mult_ap_fixed_ap_fixed_ap_fixed_34_2_4_0_0_s {
		A_re {Type I LastRead 0 FirstWrite -1}
		A_im {Type I LastRead 0 FirstWrite -1}
		B {Type I LastRead 0 FirstWrite -1}}
	operator_mul_assign {
		this_re_read {Type I LastRead 0 FirstWrite -1}
		this_im_read {Type I LastRead 0 FirstWrite -1}
		rhs_re_val {Type I LastRead 0 FirstWrite -1}
		rhs_im_val {Type I LastRead 0 FirstWrite -1}}
	x_sqrt_17_2_4_0_0_s {
		x {Type I LastRead 0 FirstWrite -1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "278", "Max" : "278"}
	, {"Name" : "Interval", "Min" : "278", "Max" : "278"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	A_re_0_0_val { ap_none {  { A_re_0_0_val in_data 0 16 } } }
	A_re_0_1_val { ap_none {  { A_re_0_1_val in_data 0 16 } } }
	A_re_0_2_val { ap_none {  { A_re_0_2_val in_data 0 16 } } }
	A_re_1_1_val { ap_none {  { A_re_1_1_val in_data 0 16 } } }
	A_re_1_2_val { ap_none {  { A_re_1_2_val in_data 0 16 } } }
	A_re_2_2_val { ap_none {  { A_re_2_2_val in_data 0 16 } } }
	A_im_0_1_val { ap_none {  { A_im_0_1_val in_data 0 16 } } }
	A_im_0_2_val { ap_none {  { A_im_0_2_val in_data 0 16 } } }
	A_im_1_2_val { ap_none {  { A_im_1_2_val in_data 0 16 } } }
	L_re_0_0 { ap_vld {  { L_re_0_0 out_data 1 16 }  { L_re_0_0_ap_vld out_vld 1 1 } } }
	L_re_0_1 { ap_vld {  { L_re_0_1 out_data 1 16 }  { L_re_0_1_ap_vld out_vld 1 1 } } }
	L_re_0_2 { ap_vld {  { L_re_0_2 out_data 1 16 }  { L_re_0_2_ap_vld out_vld 1 1 } } }
	L_re_1_0 { ap_vld {  { L_re_1_0 out_data 1 1 }  { L_re_1_0_ap_vld out_vld 1 1 } } }
	L_re_1_1 { ap_vld {  { L_re_1_1 out_data 1 16 }  { L_re_1_1_ap_vld out_vld 1 1 } } }
	L_re_1_2 { ap_vld {  { L_re_1_2 out_data 1 16 }  { L_re_1_2_ap_vld out_vld 1 1 } } }
	L_re_2_0 { ap_vld {  { L_re_2_0 out_data 1 1 }  { L_re_2_0_ap_vld out_vld 1 1 } } }
	L_re_2_1 { ap_vld {  { L_re_2_1 out_data 1 1 }  { L_re_2_1_ap_vld out_vld 1 1 } } }
	L_re_2_2 { ap_vld {  { L_re_2_2 out_data 1 16 }  { L_re_2_2_ap_vld out_vld 1 1 } } }
	L_im_0_0 { ap_vld {  { L_im_0_0 out_data 1 1 }  { L_im_0_0_ap_vld out_vld 1 1 } } }
	L_im_0_1 { ap_vld {  { L_im_0_1 out_data 1 16 }  { L_im_0_1_ap_vld out_vld 1 1 } } }
	L_im_0_2 { ap_vld {  { L_im_0_2 out_data 1 16 }  { L_im_0_2_ap_vld out_vld 1 1 } } }
	L_im_1_0 { ap_vld {  { L_im_1_0 out_data 1 1 }  { L_im_1_0_ap_vld out_vld 1 1 } } }
	L_im_1_1 { ap_vld {  { L_im_1_1 out_data 1 1 }  { L_im_1_1_ap_vld out_vld 1 1 } } }
	L_im_1_2 { ap_vld {  { L_im_1_2 out_data 1 16 }  { L_im_1_2_ap_vld out_vld 1 1 } } }
	L_im_2_0 { ap_vld {  { L_im_2_0 out_data 1 1 }  { L_im_2_0_ap_vld out_vld 1 1 } } }
	L_im_2_1 { ap_vld {  { L_im_2_1 out_data 1 1 }  { L_im_2_1_ap_vld out_vld 1 1 } } }
	L_im_2_2 { ap_vld {  { L_im_2_2 out_data 1 1 }  { L_im_2_2_ap_vld out_vld 1 1 } } }
}
