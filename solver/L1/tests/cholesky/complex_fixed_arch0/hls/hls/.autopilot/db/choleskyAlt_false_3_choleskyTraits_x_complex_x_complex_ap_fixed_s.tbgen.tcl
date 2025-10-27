set moduleName choleskyAlt_false_3_choleskyTraits_x_complex_x_complex_ap_fixed_s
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
set cdfgNum 6
set C_modelName {choleskyAlt<false,3,choleskyTraits,x_complex,x_complex<ap_fixed >>}
set C_modelType { int 32 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ A_re_0_0_val int 16 regular  }
	{ A_re_0_1_val int 16 regular  }
	{ A_re_0_2_val int 16 regular  }
	{ A_re_1_0_val int 16 regular  }
	{ A_re_1_1_val int 16 regular  }
	{ A_re_1_2_val int 16 regular  }
	{ A_re_2_0_val int 16 regular  }
	{ A_re_2_1_val int 16 regular  }
	{ A_re_2_2_val int 16 regular  }
	{ A_im_0_0_val int 16 regular  }
	{ A_im_0_1_val int 16 regular  }
	{ A_im_0_2_val int 16 regular  }
	{ A_im_1_0_val int 16 regular  }
	{ A_im_1_1_val int 16 regular  }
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
	{ L_im_0_0 int 16 regular {pointer 1}  }
	{ L_im_0_1 int 16 regular {pointer 1}  }
	{ L_im_0_2 int 16 regular {pointer 1}  }
	{ L_im_1_0 int 1 regular {pointer 1}  }
	{ L_im_1_1 int 16 regular {pointer 1}  }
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
 	{ "Name" : "A_re_1_0_val", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "A_re_1_1_val", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "A_re_1_2_val", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "A_re_2_0_val", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "A_re_2_1_val", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "A_re_2_2_val", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "A_im_0_0_val", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "A_im_0_1_val", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "A_im_0_2_val", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "A_im_1_0_val", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "A_im_1_1_val", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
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
 	{ "Name" : "L_im_0_0", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "L_im_0_1", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "L_im_0_2", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "L_im_1_0", "interface" : "wire", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "L_im_1_1", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "L_im_1_2", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "L_im_2_0", "interface" : "wire", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "L_im_2_1", "interface" : "wire", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "L_im_2_2", "interface" : "wire", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "ap_return", "interface" : "wire", "bitwidth" : 32} ]}
# RTL Port declarations: 
set portNum 58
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
	{ A_re_1_0_val sc_in sc_lv 16 signal 3 } 
	{ A_re_1_1_val sc_in sc_lv 16 signal 4 } 
	{ A_re_1_2_val sc_in sc_lv 16 signal 5 } 
	{ A_re_2_0_val sc_in sc_lv 16 signal 6 } 
	{ A_re_2_1_val sc_in sc_lv 16 signal 7 } 
	{ A_re_2_2_val sc_in sc_lv 16 signal 8 } 
	{ A_im_0_0_val sc_in sc_lv 16 signal 9 } 
	{ A_im_0_1_val sc_in sc_lv 16 signal 10 } 
	{ A_im_0_2_val sc_in sc_lv 16 signal 11 } 
	{ A_im_1_0_val sc_in sc_lv 16 signal 12 } 
	{ A_im_1_1_val sc_in sc_lv 16 signal 13 } 
	{ A_im_1_2_val sc_in sc_lv 16 signal 14 } 
	{ L_re_0_0 sc_out sc_lv 16 signal 15 } 
	{ L_re_0_0_ap_vld sc_out sc_logic 1 outvld 15 } 
	{ L_re_0_1 sc_out sc_lv 16 signal 16 } 
	{ L_re_0_1_ap_vld sc_out sc_logic 1 outvld 16 } 
	{ L_re_0_2 sc_out sc_lv 16 signal 17 } 
	{ L_re_0_2_ap_vld sc_out sc_logic 1 outvld 17 } 
	{ L_re_1_0 sc_out sc_lv 1 signal 18 } 
	{ L_re_1_0_ap_vld sc_out sc_logic 1 outvld 18 } 
	{ L_re_1_1 sc_out sc_lv 16 signal 19 } 
	{ L_re_1_1_ap_vld sc_out sc_logic 1 outvld 19 } 
	{ L_re_1_2 sc_out sc_lv 16 signal 20 } 
	{ L_re_1_2_ap_vld sc_out sc_logic 1 outvld 20 } 
	{ L_re_2_0 sc_out sc_lv 1 signal 21 } 
	{ L_re_2_0_ap_vld sc_out sc_logic 1 outvld 21 } 
	{ L_re_2_1 sc_out sc_lv 1 signal 22 } 
	{ L_re_2_1_ap_vld sc_out sc_logic 1 outvld 22 } 
	{ L_re_2_2 sc_out sc_lv 16 signal 23 } 
	{ L_re_2_2_ap_vld sc_out sc_logic 1 outvld 23 } 
	{ L_im_0_0 sc_out sc_lv 16 signal 24 } 
	{ L_im_0_0_ap_vld sc_out sc_logic 1 outvld 24 } 
	{ L_im_0_1 sc_out sc_lv 16 signal 25 } 
	{ L_im_0_1_ap_vld sc_out sc_logic 1 outvld 25 } 
	{ L_im_0_2 sc_out sc_lv 16 signal 26 } 
	{ L_im_0_2_ap_vld sc_out sc_logic 1 outvld 26 } 
	{ L_im_1_0 sc_out sc_lv 1 signal 27 } 
	{ L_im_1_0_ap_vld sc_out sc_logic 1 outvld 27 } 
	{ L_im_1_1 sc_out sc_lv 16 signal 28 } 
	{ L_im_1_1_ap_vld sc_out sc_logic 1 outvld 28 } 
	{ L_im_1_2 sc_out sc_lv 16 signal 29 } 
	{ L_im_1_2_ap_vld sc_out sc_logic 1 outvld 29 } 
	{ L_im_2_0 sc_out sc_lv 1 signal 30 } 
	{ L_im_2_0_ap_vld sc_out sc_logic 1 outvld 30 } 
	{ L_im_2_1 sc_out sc_lv 1 signal 31 } 
	{ L_im_2_1_ap_vld sc_out sc_logic 1 outvld 31 } 
	{ L_im_2_2 sc_out sc_lv 1 signal 32 } 
	{ L_im_2_2_ap_vld sc_out sc_logic 1 outvld 32 } 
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
 	{ "name": "A_re_1_0_val", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "A_re_1_0_val", "role": "default" }} , 
 	{ "name": "A_re_1_1_val", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "A_re_1_1_val", "role": "default" }} , 
 	{ "name": "A_re_1_2_val", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "A_re_1_2_val", "role": "default" }} , 
 	{ "name": "A_re_2_0_val", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "A_re_2_0_val", "role": "default" }} , 
 	{ "name": "A_re_2_1_val", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "A_re_2_1_val", "role": "default" }} , 
 	{ "name": "A_re_2_2_val", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "A_re_2_2_val", "role": "default" }} , 
 	{ "name": "A_im_0_0_val", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "A_im_0_0_val", "role": "default" }} , 
 	{ "name": "A_im_0_1_val", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "A_im_0_1_val", "role": "default" }} , 
 	{ "name": "A_im_0_2_val", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "A_im_0_2_val", "role": "default" }} , 
 	{ "name": "A_im_1_0_val", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "A_im_1_0_val", "role": "default" }} , 
 	{ "name": "A_im_1_1_val", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "A_im_1_1_val", "role": "default" }} , 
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
 	{ "name": "L_im_0_0", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "L_im_0_0", "role": "default" }} , 
 	{ "name": "L_im_0_0_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "L_im_0_0", "role": "ap_vld" }} , 
 	{ "name": "L_im_0_1", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "L_im_0_1", "role": "default" }} , 
 	{ "name": "L_im_0_1_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "L_im_0_1", "role": "ap_vld" }} , 
 	{ "name": "L_im_0_2", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "L_im_0_2", "role": "default" }} , 
 	{ "name": "L_im_0_2_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "L_im_0_2", "role": "ap_vld" }} , 
 	{ "name": "L_im_1_0", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "L_im_1_0", "role": "default" }} , 
 	{ "name": "L_im_1_0_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "L_im_1_0", "role": "ap_vld" }} , 
 	{ "name": "L_im_1_1", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "L_im_1_1", "role": "default" }} , 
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
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39"],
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
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.fpext_32ns_64_2_no_dsp_1_U17", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.frsqrt_32ns_32ns_32_15_full_dsp_1_U18", "Parent" : "0"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.dsqrt_64ns_64ns_64_57_no_dsp_1_U19", "Parent" : "0"},
	{"ID" : "4", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mul_35s_33s_68_3_1_U20", "Parent" : "0"},
	{"ID" : "5", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mul_35s_33s_68_3_1_U21", "Parent" : "0"},
	{"ID" : "6", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_35_1_1_U22", "Parent" : "0"},
	{"ID" : "7", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_35_1_1_U23", "Parent" : "0"},
	{"ID" : "8", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_16_1_1_U24", "Parent" : "0"},
	{"ID" : "9", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_16_1_1_U25", "Parent" : "0"},
	{"ID" : "10", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_16_1_1_U26", "Parent" : "0"},
	{"ID" : "11", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_16_1_1_U27", "Parent" : "0"},
	{"ID" : "12", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_16_1_1_U28", "Parent" : "0"},
	{"ID" : "13", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_16_1_1_U29", "Parent" : "0"},
	{"ID" : "14", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_16_1_1_U30", "Parent" : "0"},
	{"ID" : "15", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_16_1_1_U31", "Parent" : "0"},
	{"ID" : "16", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mul_16s_16s_32_1_1_U32", "Parent" : "0"},
	{"ID" : "17", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mul_16s_16s_32_1_1_U33", "Parent" : "0"},
	{"ID" : "18", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mul_16s_16s_32_1_1_U34", "Parent" : "0"},
	{"ID" : "19", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mul_16s_16s_32_1_1_U35", "Parent" : "0"},
	{"ID" : "20", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mul_16s_16s_32_1_1_U36", "Parent" : "0"},
	{"ID" : "21", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mul_16s_16s_32_1_1_U37", "Parent" : "0"},
	{"ID" : "22", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mul_16s_16s_32_1_1_U38", "Parent" : "0"},
	{"ID" : "23", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mul_16s_16s_32_1_1_U39", "Parent" : "0"},
	{"ID" : "24", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.ctlz_17_17_1_1_U40", "Parent" : "0"},
	{"ID" : "25", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.ctlz_33_33_1_1_U41", "Parent" : "0"},
	{"ID" : "26", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.bitselect_1ns_54ns_32s_1_1_1_U42", "Parent" : "0"},
	{"ID" : "27", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.bitselect_1ns_54ns_32s_1_1_1_U43", "Parent" : "0"},
	{"ID" : "28", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.bitselect_1ns_54ns_32s_1_1_1_U44", "Parent" : "0"},
	{"ID" : "29", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.bitselect_1ns_54ns_32s_1_1_1_U45", "Parent" : "0"},
	{"ID" : "30", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_17_1_1_U46", "Parent" : "0"},
	{"ID" : "31", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_1_1_1_U47", "Parent" : "0"},
	{"ID" : "32", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_1_1_1_U48", "Parent" : "0"},
	{"ID" : "33", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_1_1_1_U49", "Parent" : "0"},
	{"ID" : "34", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_17_1_1_U50", "Parent" : "0"},
	{"ID" : "35", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_33_1_1_U51", "Parent" : "0"},
	{"ID" : "36", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_1_1_1_U52", "Parent" : "0"},
	{"ID" : "37", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_1_1_1_U53", "Parent" : "0"},
	{"ID" : "38", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_1_1_1_U54", "Parent" : "0"},
	{"ID" : "39", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_33_1_1_U55", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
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
		L_im_2_2 {Type O LastRead -1 FirstWrite 71}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "214", "Max" : "322"}
	, {"Name" : "Interval", "Min" : "214", "Max" : "322"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	A_re_0_0_val { ap_none {  { A_re_0_0_val in_data 0 16 } } }
	A_re_0_1_val { ap_none {  { A_re_0_1_val in_data 0 16 } } }
	A_re_0_2_val { ap_none {  { A_re_0_2_val in_data 0 16 } } }
	A_re_1_0_val { ap_none {  { A_re_1_0_val in_data 0 16 } } }
	A_re_1_1_val { ap_none {  { A_re_1_1_val in_data 0 16 } } }
	A_re_1_2_val { ap_none {  { A_re_1_2_val in_data 0 16 } } }
	A_re_2_0_val { ap_none {  { A_re_2_0_val in_data 0 16 } } }
	A_re_2_1_val { ap_none {  { A_re_2_1_val in_data 0 16 } } }
	A_re_2_2_val { ap_none {  { A_re_2_2_val in_data 0 16 } } }
	A_im_0_0_val { ap_none {  { A_im_0_0_val in_data 0 16 } } }
	A_im_0_1_val { ap_none {  { A_im_0_1_val in_data 0 16 } } }
	A_im_0_2_val { ap_none {  { A_im_0_2_val in_data 0 16 } } }
	A_im_1_0_val { ap_none {  { A_im_1_0_val in_data 0 16 } } }
	A_im_1_1_val { ap_none {  { A_im_1_1_val in_data 0 16 } } }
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
	L_im_0_0 { ap_vld {  { L_im_0_0 out_data 1 16 }  { L_im_0_0_ap_vld out_vld 1 1 } } }
	L_im_0_1 { ap_vld {  { L_im_0_1 out_data 1 16 }  { L_im_0_1_ap_vld out_vld 1 1 } } }
	L_im_0_2 { ap_vld {  { L_im_0_2 out_data 1 16 }  { L_im_0_2_ap_vld out_vld 1 1 } } }
	L_im_1_0 { ap_vld {  { L_im_1_0 out_data 1 1 }  { L_im_1_0_ap_vld out_vld 1 1 } } }
	L_im_1_1 { ap_vld {  { L_im_1_1 out_data 1 16 }  { L_im_1_1_ap_vld out_vld 1 1 } } }
	L_im_1_2 { ap_vld {  { L_im_1_2 out_data 1 16 }  { L_im_1_2_ap_vld out_vld 1 1 } } }
	L_im_2_0 { ap_vld {  { L_im_2_0 out_data 1 1 }  { L_im_2_0_ap_vld out_vld 1 1 } } }
	L_im_2_1 { ap_vld {  { L_im_2_1 out_data 1 1 }  { L_im_2_1_ap_vld out_vld 1 1 } } }
	L_im_2_2 { ap_vld {  { L_im_2_2 out_data 1 1 }  { L_im_2_2_ap_vld out_vld 1 1 } } }
}
