set moduleName generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64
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
set C_modelName {generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ sig1_cache_70 int 32 regular  }
	{ sig1_cache_69 int 32 regular  }
	{ sig1_cache_68 int 32 regular  }
	{ sig1_cache_67 int 32 regular  }
	{ sig1_cache_66 int 32 regular  }
	{ sig1_cache_65 int 32 regular  }
	{ sig1_cache_64 int 32 regular  }
	{ sig1_cache_63 int 32 regular  }
	{ sig1_cache_62 int 32 regular  }
	{ sig1_cache_61 int 32 regular  }
	{ sig1_cache_60 int 32 regular  }
	{ sig1_cache_59 int 32 regular  }
	{ sig1_cache_58 int 32 regular  }
	{ sig1_cache_57 int 32 regular  }
	{ sig1_cache_56 int 32 regular  }
	{ sig1_cache_55 int 32 regular  }
	{ sig0_cache_62 int 32 regular  }
	{ sig0_cache_14 int 32 regular  }
	{ sig0_cache_61 int 32 regular  }
	{ sig0_cache_12 int 32 regular  }
	{ sig0_cache_60 int 32 regular  }
	{ sig0_cache_10 int 32 regular  }
	{ sig0_cache_59 int 32 regular  }
	{ sig0_cache_8 int 32 regular  }
	{ sig0_cache_58 int 32 regular  }
	{ sig0_cache_6 int 32 regular  }
	{ sig0_cache_57 int 32 regular  }
	{ sig0_cache_4 int 32 regular  }
	{ sig0_cache_56 int 32 regular  }
	{ sig0_cache_2 int 32 regular  }
	{ sig0_cache_55 int 32 regular  }
	{ sig0_cache int 32 regular  }
	{ W_14 int 32 regular  }
	{ W_13 int 32 regular  }
	{ W_12 int 32 regular  }
	{ W_11 int 32 regular  }
	{ W_10 int 32 regular  }
	{ W_15 int 32 regular  }
	{ W_9 int 32 regular  }
	{ W_8 int 32 regular  }
	{ W_7 int 32 regular  }
	{ W_6 int 32 regular  }
	{ W_5 int 32 regular  }
	{ W_4 int 32 regular  }
	{ W_3 int 32 regular  }
	{ W_2 int 32 regular  }
	{ W_1 int 32 regular  }
	{ empty int 32 regular  }
	{ w_quad_strm int 128 regular {fifo 1 volatile }  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "sig1_cache_70", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "sig1_cache_69", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "sig1_cache_68", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "sig1_cache_67", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "sig1_cache_66", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "sig1_cache_65", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "sig1_cache_64", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "sig1_cache_63", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "sig1_cache_62", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "sig1_cache_61", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "sig1_cache_60", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "sig1_cache_59", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "sig1_cache_58", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "sig1_cache_57", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "sig1_cache_56", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "sig1_cache_55", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "sig0_cache_62", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "sig0_cache_14", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "sig0_cache_61", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "sig0_cache_12", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "sig0_cache_60", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "sig0_cache_10", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "sig0_cache_59", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "sig0_cache_8", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "sig0_cache_58", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "sig0_cache_6", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "sig0_cache_57", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "sig0_cache_4", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "sig0_cache_56", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "sig0_cache_2", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "sig0_cache_55", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "sig0_cache", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "W_14", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "W_13", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "W_12", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "W_11", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "W_10", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "W_15", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "W_9", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "W_8", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "W_7", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "W_6", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "W_5", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "W_4", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "W_3", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "W_2", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "W_1", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "empty", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "w_quad_strm", "interface" : "fifo", "bitwidth" : 128, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 59
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ w_quad_strm_din sc_out sc_lv 128 signal 48 } 
	{ w_quad_strm_full_n sc_in sc_logic 1 signal 48 } 
	{ w_quad_strm_write sc_out sc_logic 1 signal 48 } 
	{ w_quad_strm_num_data_valid sc_in sc_lv 32 signal 48 } 
	{ w_quad_strm_fifo_cap sc_in sc_lv 32 signal 48 } 
	{ sig1_cache_70 sc_in sc_lv 32 signal 0 } 
	{ sig1_cache_69 sc_in sc_lv 32 signal 1 } 
	{ sig1_cache_68 sc_in sc_lv 32 signal 2 } 
	{ sig1_cache_67 sc_in sc_lv 32 signal 3 } 
	{ sig1_cache_66 sc_in sc_lv 32 signal 4 } 
	{ sig1_cache_65 sc_in sc_lv 32 signal 5 } 
	{ sig1_cache_64 sc_in sc_lv 32 signal 6 } 
	{ sig1_cache_63 sc_in sc_lv 32 signal 7 } 
	{ sig1_cache_62 sc_in sc_lv 32 signal 8 } 
	{ sig1_cache_61 sc_in sc_lv 32 signal 9 } 
	{ sig1_cache_60 sc_in sc_lv 32 signal 10 } 
	{ sig1_cache_59 sc_in sc_lv 32 signal 11 } 
	{ sig1_cache_58 sc_in sc_lv 32 signal 12 } 
	{ sig1_cache_57 sc_in sc_lv 32 signal 13 } 
	{ sig1_cache_56 sc_in sc_lv 32 signal 14 } 
	{ sig1_cache_55 sc_in sc_lv 32 signal 15 } 
	{ sig0_cache_62 sc_in sc_lv 32 signal 16 } 
	{ sig0_cache_14 sc_in sc_lv 32 signal 17 } 
	{ sig0_cache_61 sc_in sc_lv 32 signal 18 } 
	{ sig0_cache_12 sc_in sc_lv 32 signal 19 } 
	{ sig0_cache_60 sc_in sc_lv 32 signal 20 } 
	{ sig0_cache_10 sc_in sc_lv 32 signal 21 } 
	{ sig0_cache_59 sc_in sc_lv 32 signal 22 } 
	{ sig0_cache_8 sc_in sc_lv 32 signal 23 } 
	{ sig0_cache_58 sc_in sc_lv 32 signal 24 } 
	{ sig0_cache_6 sc_in sc_lv 32 signal 25 } 
	{ sig0_cache_57 sc_in sc_lv 32 signal 26 } 
	{ sig0_cache_4 sc_in sc_lv 32 signal 27 } 
	{ sig0_cache_56 sc_in sc_lv 32 signal 28 } 
	{ sig0_cache_2 sc_in sc_lv 32 signal 29 } 
	{ sig0_cache_55 sc_in sc_lv 32 signal 30 } 
	{ sig0_cache sc_in sc_lv 32 signal 31 } 
	{ W_14 sc_in sc_lv 32 signal 32 } 
	{ W_13 sc_in sc_lv 32 signal 33 } 
	{ W_12 sc_in sc_lv 32 signal 34 } 
	{ W_11 sc_in sc_lv 32 signal 35 } 
	{ W_10 sc_in sc_lv 32 signal 36 } 
	{ W_15 sc_in sc_lv 32 signal 37 } 
	{ W_9 sc_in sc_lv 32 signal 38 } 
	{ W_8 sc_in sc_lv 32 signal 39 } 
	{ W_7 sc_in sc_lv 32 signal 40 } 
	{ W_6 sc_in sc_lv 32 signal 41 } 
	{ W_5 sc_in sc_lv 32 signal 42 } 
	{ W_4 sc_in sc_lv 32 signal 43 } 
	{ W_3 sc_in sc_lv 32 signal 44 } 
	{ W_2 sc_in sc_lv 32 signal 45 } 
	{ W_1 sc_in sc_lv 32 signal 46 } 
	{ empty sc_in sc_lv 32 signal 47 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "w_quad_strm_din", "direction": "out", "datatype": "sc_lv", "bitwidth":128, "type": "signal", "bundle":{"name": "w_quad_strm", "role": "din" }} , 
 	{ "name": "w_quad_strm_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "w_quad_strm", "role": "full_n" }} , 
 	{ "name": "w_quad_strm_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "w_quad_strm", "role": "write" }} , 
 	{ "name": "w_quad_strm_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "w_quad_strm", "role": "num_data_valid" }} , 
 	{ "name": "w_quad_strm_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "w_quad_strm", "role": "fifo_cap" }} , 
 	{ "name": "sig1_cache_70", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sig1_cache_70", "role": "default" }} , 
 	{ "name": "sig1_cache_69", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sig1_cache_69", "role": "default" }} , 
 	{ "name": "sig1_cache_68", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sig1_cache_68", "role": "default" }} , 
 	{ "name": "sig1_cache_67", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sig1_cache_67", "role": "default" }} , 
 	{ "name": "sig1_cache_66", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sig1_cache_66", "role": "default" }} , 
 	{ "name": "sig1_cache_65", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sig1_cache_65", "role": "default" }} , 
 	{ "name": "sig1_cache_64", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sig1_cache_64", "role": "default" }} , 
 	{ "name": "sig1_cache_63", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sig1_cache_63", "role": "default" }} , 
 	{ "name": "sig1_cache_62", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sig1_cache_62", "role": "default" }} , 
 	{ "name": "sig1_cache_61", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sig1_cache_61", "role": "default" }} , 
 	{ "name": "sig1_cache_60", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sig1_cache_60", "role": "default" }} , 
 	{ "name": "sig1_cache_59", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sig1_cache_59", "role": "default" }} , 
 	{ "name": "sig1_cache_58", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sig1_cache_58", "role": "default" }} , 
 	{ "name": "sig1_cache_57", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sig1_cache_57", "role": "default" }} , 
 	{ "name": "sig1_cache_56", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sig1_cache_56", "role": "default" }} , 
 	{ "name": "sig1_cache_55", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sig1_cache_55", "role": "default" }} , 
 	{ "name": "sig0_cache_62", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sig0_cache_62", "role": "default" }} , 
 	{ "name": "sig0_cache_14", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sig0_cache_14", "role": "default" }} , 
 	{ "name": "sig0_cache_61", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sig0_cache_61", "role": "default" }} , 
 	{ "name": "sig0_cache_12", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sig0_cache_12", "role": "default" }} , 
 	{ "name": "sig0_cache_60", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sig0_cache_60", "role": "default" }} , 
 	{ "name": "sig0_cache_10", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sig0_cache_10", "role": "default" }} , 
 	{ "name": "sig0_cache_59", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sig0_cache_59", "role": "default" }} , 
 	{ "name": "sig0_cache_8", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sig0_cache_8", "role": "default" }} , 
 	{ "name": "sig0_cache_58", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sig0_cache_58", "role": "default" }} , 
 	{ "name": "sig0_cache_6", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sig0_cache_6", "role": "default" }} , 
 	{ "name": "sig0_cache_57", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sig0_cache_57", "role": "default" }} , 
 	{ "name": "sig0_cache_4", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sig0_cache_4", "role": "default" }} , 
 	{ "name": "sig0_cache_56", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sig0_cache_56", "role": "default" }} , 
 	{ "name": "sig0_cache_2", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sig0_cache_2", "role": "default" }} , 
 	{ "name": "sig0_cache_55", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sig0_cache_55", "role": "default" }} , 
 	{ "name": "sig0_cache", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "sig0_cache", "role": "default" }} , 
 	{ "name": "W_14", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "W_14", "role": "default" }} , 
 	{ "name": "W_13", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "W_13", "role": "default" }} , 
 	{ "name": "W_12", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "W_12", "role": "default" }} , 
 	{ "name": "W_11", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "W_11", "role": "default" }} , 
 	{ "name": "W_10", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "W_10", "role": "default" }} , 
 	{ "name": "W_15", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "W_15", "role": "default" }} , 
 	{ "name": "W_9", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "W_9", "role": "default" }} , 
 	{ "name": "W_8", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "W_8", "role": "default" }} , 
 	{ "name": "W_7", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "W_7", "role": "default" }} , 
 	{ "name": "W_6", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "W_6", "role": "default" }} , 
 	{ "name": "W_5", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "W_5", "role": "default" }} , 
 	{ "name": "W_4", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "W_4", "role": "default" }} , 
 	{ "name": "W_3", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "W_3", "role": "default" }} , 
 	{ "name": "W_2", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "W_2", "role": "default" }} , 
 	{ "name": "W_1", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "W_1", "role": "default" }} , 
 	{ "name": "empty", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "empty", "role": "default" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29"],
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
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_4_32_1_1_U143", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_4_32_1_1_U144", "Parent" : "0"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_4_32_1_1_U145", "Parent" : "0"},
	{"ID" : "4", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_4_32_1_1_U146", "Parent" : "0"},
	{"ID" : "5", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.add_32ns_32ns_32_1_1_U147", "Parent" : "0"},
	{"ID" : "6", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.add_32ns_32ns_32_1_1_U148", "Parent" : "0"},
	{"ID" : "7", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.add_32ns_32ns_32_1_1_U149", "Parent" : "0"},
	{"ID" : "8", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_4_32_1_1_U150", "Parent" : "0"},
	{"ID" : "9", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_4_32_1_1_U151", "Parent" : "0"},
	{"ID" : "10", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_4_32_1_1_U152", "Parent" : "0"},
	{"ID" : "11", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.add_32ns_32ns_32_1_1_U153", "Parent" : "0"},
	{"ID" : "12", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.add_32ns_32ns_32_2_1_U154", "Parent" : "0"},
	{"ID" : "13", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_4_32_1_1_U155", "Parent" : "0"},
	{"ID" : "14", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_4_32_1_1_U156", "Parent" : "0"},
	{"ID" : "15", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.add_32ns_32ns_32_2_1_U157", "Parent" : "0"},
	{"ID" : "16", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_4_32_1_1_U158", "Parent" : "0"},
	{"ID" : "17", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_4_32_1_1_U159", "Parent" : "0"},
	{"ID" : "18", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.add_32ns_32ns_32_2_1_U160", "Parent" : "0"},
	{"ID" : "19", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_4_32_1_1_U161", "Parent" : "0"},
	{"ID" : "20", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.add_32ns_32ns_32_1_1_U162", "Parent" : "0"},
	{"ID" : "21", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_4_32_1_1_U163", "Parent" : "0"},
	{"ID" : "22", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_4_32_1_1_U164", "Parent" : "0"},
	{"ID" : "23", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.add_32ns_32ns_32_1_1_U165", "Parent" : "0"},
	{"ID" : "24", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.add_32ns_32ns_32_1_1_U166", "Parent" : "0"},
	{"ID" : "25", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_4_32_1_1_U167", "Parent" : "0"},
	{"ID" : "26", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.add_32ns_32ns_32_2_1_U168", "Parent" : "0"},
	{"ID" : "27", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_9_4_32_1_1_U169", "Parent" : "0"},
	{"ID" : "28", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.add_32ns_32ns_32_1_1_U170", "Parent" : "0"},
	{"ID" : "29", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_sequential_init_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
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
	{"Name" : "Latency", "Min" : "15", "Max" : "15"}
	, {"Name" : "Interval", "Min" : "15", "Max" : "15"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	sig1_cache_70 { ap_none {  { sig1_cache_70 in_data 0 32 } } }
	sig1_cache_69 { ap_none {  { sig1_cache_69 in_data 0 32 } } }
	sig1_cache_68 { ap_none {  { sig1_cache_68 in_data 0 32 } } }
	sig1_cache_67 { ap_none {  { sig1_cache_67 in_data 0 32 } } }
	sig1_cache_66 { ap_none {  { sig1_cache_66 in_data 0 32 } } }
	sig1_cache_65 { ap_none {  { sig1_cache_65 in_data 0 32 } } }
	sig1_cache_64 { ap_none {  { sig1_cache_64 in_data 0 32 } } }
	sig1_cache_63 { ap_none {  { sig1_cache_63 in_data 0 32 } } }
	sig1_cache_62 { ap_none {  { sig1_cache_62 in_data 0 32 } } }
	sig1_cache_61 { ap_none {  { sig1_cache_61 in_data 0 32 } } }
	sig1_cache_60 { ap_none {  { sig1_cache_60 in_data 0 32 } } }
	sig1_cache_59 { ap_none {  { sig1_cache_59 in_data 0 32 } } }
	sig1_cache_58 { ap_none {  { sig1_cache_58 in_data 0 32 } } }
	sig1_cache_57 { ap_none {  { sig1_cache_57 in_data 0 32 } } }
	sig1_cache_56 { ap_none {  { sig1_cache_56 in_data 0 32 } } }
	sig1_cache_55 { ap_none {  { sig1_cache_55 in_data 0 32 } } }
	sig0_cache_62 { ap_none {  { sig0_cache_62 in_data 0 32 } } }
	sig0_cache_14 { ap_none {  { sig0_cache_14 in_data 0 32 } } }
	sig0_cache_61 { ap_none {  { sig0_cache_61 in_data 0 32 } } }
	sig0_cache_12 { ap_none {  { sig0_cache_12 in_data 0 32 } } }
	sig0_cache_60 { ap_none {  { sig0_cache_60 in_data 0 32 } } }
	sig0_cache_10 { ap_none {  { sig0_cache_10 in_data 0 32 } } }
	sig0_cache_59 { ap_none {  { sig0_cache_59 in_data 0 32 } } }
	sig0_cache_8 { ap_none {  { sig0_cache_8 in_data 0 32 } } }
	sig0_cache_58 { ap_none {  { sig0_cache_58 in_data 0 32 } } }
	sig0_cache_6 { ap_none {  { sig0_cache_6 in_data 0 32 } } }
	sig0_cache_57 { ap_none {  { sig0_cache_57 in_data 0 32 } } }
	sig0_cache_4 { ap_none {  { sig0_cache_4 in_data 0 32 } } }
	sig0_cache_56 { ap_none {  { sig0_cache_56 in_data 0 32 } } }
	sig0_cache_2 { ap_none {  { sig0_cache_2 in_data 0 32 } } }
	sig0_cache_55 { ap_none {  { sig0_cache_55 in_data 0 32 } } }
	sig0_cache { ap_none {  { sig0_cache in_data 0 32 } } }
	W_14 { ap_none {  { W_14 in_data 0 32 } } }
	W_13 { ap_none {  { W_13 in_data 0 32 } } }
	W_12 { ap_none {  { W_12 in_data 0 32 } } }
	W_11 { ap_none {  { W_11 in_data 0 32 } } }
	W_10 { ap_none {  { W_10 in_data 0 32 } } }
	W_15 { ap_none {  { W_15 in_data 0 32 } } }
	W_9 { ap_none {  { W_9 in_data 0 32 } } }
	W_8 { ap_none {  { W_8 in_data 0 32 } } }
	W_7 { ap_none {  { W_7 in_data 0 32 } } }
	W_6 { ap_none {  { W_6 in_data 0 32 } } }
	W_5 { ap_none {  { W_5 in_data 0 32 } } }
	W_4 { ap_none {  { W_4 in_data 0 32 } } }
	W_3 { ap_none {  { W_3 in_data 0 32 } } }
	W_2 { ap_none {  { W_2 in_data 0 32 } } }
	W_1 { ap_none {  { W_1 in_data 0 32 } } }
	empty { ap_none {  { empty in_data 0 32 } } }
	w_quad_strm { ap_fifo {  { w_quad_strm_din fifo_data_in 1 128 }  { w_quad_strm_full_n fifo_status 0 1 }  { w_quad_strm_write fifo_port_we 1 1 }  { w_quad_strm_num_data_valid fifo_status_num_data_valid 0 32 }  { w_quad_strm_fifo_cap fifo_update 0 32 } } }
}
