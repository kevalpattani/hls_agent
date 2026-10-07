set moduleName softmax
set isTopModule 1
set isCombinational 0
set isDatapathOnly 0
set isPipelined 0
set isPipelined_legacy 0
set pipeline_type dataflow
set FunctionProtocol ap_ctrl_chain
set isOneStateSeq 0
set ProfileFlag 0
set StallSigGenFlag 0
set isEnableWaveformDebug 1
set hasInterrupt 0
set DLRegFirstOffset 0
set DLRegItemOffset 0
set svuvm_can_support 1
set cdfgNum 8
set C_modelName {softmax}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ gmem0 int 512 regular {axi_master 2}  }
	{ in_r int 64 regular {axi_slave 0}  }
	{ out_r int 64 regular {axi_slave 0}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "gmem0", "interface" : "axi_master", "bitwidth" : 512, "direction" : "READWRITE", "bitSlice":[ {"cElement": [{"cName": "in_r","offset": { "type": "dynamic","port_name": "in_r","bundle": "control"},"direction": "READONLY"},{"cName": "out_r","offset": { "type": "dynamic","port_name": "out_r","bundle": "control"},"direction": "WRITEONLY"}]}]} , 
 	{ "Name" : "in_r", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 64, "direction" : "READONLY", "offset" : {"in":16}, "offset_end" : {"in":27}} , 
 	{ "Name" : "out_r", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 64, "direction" : "READONLY", "offset" : {"in":28}, "offset_end" : {"in":39}} ]}
# RTL Port declarations: 
set portNum 65
set portList { 
	{ s_axi_control_AWVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_AWREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_AWADDR sc_in sc_lv 6 signal -1 } 
	{ s_axi_control_WVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_WREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_WDATA sc_in sc_lv 32 signal -1 } 
	{ s_axi_control_WSTRB sc_in sc_lv 4 signal -1 } 
	{ s_axi_control_ARVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_ARREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_ARADDR sc_in sc_lv 6 signal -1 } 
	{ s_axi_control_RVALID sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_RREADY sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_RDATA sc_out sc_lv 32 signal -1 } 
	{ s_axi_control_RRESP sc_out sc_lv 2 signal -1 } 
	{ s_axi_control_BVALID sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_BREADY sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_BRESP sc_out sc_lv 2 signal -1 } 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst_n sc_in sc_logic 1 reset -1 active_low_sync } 
	{ interrupt sc_out sc_logic 1 signal -1 } 
	{ m_axi_gmem0_AWVALID sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem0_AWREADY sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem0_AWADDR sc_out sc_lv 64 signal 0 } 
	{ m_axi_gmem0_AWID sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem0_AWLEN sc_out sc_lv 8 signal 0 } 
	{ m_axi_gmem0_AWSIZE sc_out sc_lv 3 signal 0 } 
	{ m_axi_gmem0_AWBURST sc_out sc_lv 2 signal 0 } 
	{ m_axi_gmem0_AWLOCK sc_out sc_lv 2 signal 0 } 
	{ m_axi_gmem0_AWCACHE sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem0_AWPROT sc_out sc_lv 3 signal 0 } 
	{ m_axi_gmem0_AWQOS sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem0_AWREGION sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem0_AWUSER sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem0_WVALID sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem0_WREADY sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem0_WDATA sc_out sc_lv 512 signal 0 } 
	{ m_axi_gmem0_WSTRB sc_out sc_lv 64 signal 0 } 
	{ m_axi_gmem0_WLAST sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem0_WID sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem0_WUSER sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem0_ARVALID sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem0_ARREADY sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem0_ARADDR sc_out sc_lv 64 signal 0 } 
	{ m_axi_gmem0_ARID sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem0_ARLEN sc_out sc_lv 8 signal 0 } 
	{ m_axi_gmem0_ARSIZE sc_out sc_lv 3 signal 0 } 
	{ m_axi_gmem0_ARBURST sc_out sc_lv 2 signal 0 } 
	{ m_axi_gmem0_ARLOCK sc_out sc_lv 2 signal 0 } 
	{ m_axi_gmem0_ARCACHE sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem0_ARPROT sc_out sc_lv 3 signal 0 } 
	{ m_axi_gmem0_ARQOS sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem0_ARREGION sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem0_ARUSER sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem0_RVALID sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem0_RREADY sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem0_RDATA sc_in sc_lv 512 signal 0 } 
	{ m_axi_gmem0_RLAST sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem0_RID sc_in sc_lv 1 signal 0 } 
	{ m_axi_gmem0_RUSER sc_in sc_lv 1 signal 0 } 
	{ m_axi_gmem0_RRESP sc_in sc_lv 2 signal 0 } 
	{ m_axi_gmem0_BVALID sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem0_BREADY sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem0_BRESP sc_in sc_lv 2 signal 0 } 
	{ m_axi_gmem0_BID sc_in sc_lv 1 signal 0 } 
	{ m_axi_gmem0_BUSER sc_in sc_lv 1 signal 0 } 
}
set NewPortList {[ 
	{ "name": "s_axi_control_AWADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":6, "type": "signal", "bundle":{"name": "control", "role": "AWADDR" },"address":[{"name":"softmax","role":"start","value":"0","valid_bit":"0"},{"name":"softmax","role":"continue","value":"0","valid_bit":"4"},{"name":"softmax","role":"auto_start","value":"0","valid_bit":"7"},{"name":"in_r","role":"data","value":"16"},{"name":"out_r","role":"data","value":"28"}] },
	{ "name": "s_axi_control_AWVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "AWVALID" } },
	{ "name": "s_axi_control_AWREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "AWREADY" } },
	{ "name": "s_axi_control_WVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "WVALID" } },
	{ "name": "s_axi_control_WREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "WREADY" } },
	{ "name": "s_axi_control_WDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "control", "role": "WDATA" } },
	{ "name": "s_axi_control_WSTRB", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "control", "role": "WSTRB" } },
	{ "name": "s_axi_control_ARADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":6, "type": "signal", "bundle":{"name": "control", "role": "ARADDR" },"address":[{"name":"softmax","role":"start","value":"0","valid_bit":"0"},{"name":"softmax","role":"done","value":"0","valid_bit":"1"},{"name":"softmax","role":"idle","value":"0","valid_bit":"2"},{"name":"softmax","role":"ready","value":"0","valid_bit":"3"},{"name":"softmax","role":"auto_start","value":"0","valid_bit":"7"}] },
	{ "name": "s_axi_control_ARVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "ARVALID" } },
	{ "name": "s_axi_control_ARREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "ARREADY" } },
	{ "name": "s_axi_control_RVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "RVALID" } },
	{ "name": "s_axi_control_RREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "RREADY" } },
	{ "name": "s_axi_control_RDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "control", "role": "RDATA" } },
	{ "name": "s_axi_control_RRESP", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "control", "role": "RRESP" } },
	{ "name": "s_axi_control_BVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "BVALID" } },
	{ "name": "s_axi_control_BREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "BREADY" } },
	{ "name": "s_axi_control_BRESP", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "control", "role": "BRESP" } },
	{ "name": "interrupt", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "interrupt" } }, 
 	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst_n", "role": "default" }} , 
 	{ "name": "m_axi_gmem0_AWVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "AWVALID" }} , 
 	{ "name": "m_axi_gmem0_AWREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "AWREADY" }} , 
 	{ "name": "m_axi_gmem0_AWADDR", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "gmem0", "role": "AWADDR" }} , 
 	{ "name": "m_axi_gmem0_AWID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "AWID" }} , 
 	{ "name": "m_axi_gmem0_AWLEN", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "gmem0", "role": "AWLEN" }} , 
 	{ "name": "m_axi_gmem0_AWSIZE", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem0", "role": "AWSIZE" }} , 
 	{ "name": "m_axi_gmem0_AWBURST", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem0", "role": "AWBURST" }} , 
 	{ "name": "m_axi_gmem0_AWLOCK", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem0", "role": "AWLOCK" }} , 
 	{ "name": "m_axi_gmem0_AWCACHE", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem0", "role": "AWCACHE" }} , 
 	{ "name": "m_axi_gmem0_AWPROT", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem0", "role": "AWPROT" }} , 
 	{ "name": "m_axi_gmem0_AWQOS", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem0", "role": "AWQOS" }} , 
 	{ "name": "m_axi_gmem0_AWREGION", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem0", "role": "AWREGION" }} , 
 	{ "name": "m_axi_gmem0_AWUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "AWUSER" }} , 
 	{ "name": "m_axi_gmem0_WVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "WVALID" }} , 
 	{ "name": "m_axi_gmem0_WREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "WREADY" }} , 
 	{ "name": "m_axi_gmem0_WDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":512, "type": "signal", "bundle":{"name": "gmem0", "role": "WDATA" }} , 
 	{ "name": "m_axi_gmem0_WSTRB", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "gmem0", "role": "WSTRB" }} , 
 	{ "name": "m_axi_gmem0_WLAST", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "WLAST" }} , 
 	{ "name": "m_axi_gmem0_WID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "WID" }} , 
 	{ "name": "m_axi_gmem0_WUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "WUSER" }} , 
 	{ "name": "m_axi_gmem0_ARVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "ARVALID" }} , 
 	{ "name": "m_axi_gmem0_ARREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "ARREADY" }} , 
 	{ "name": "m_axi_gmem0_ARADDR", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "gmem0", "role": "ARADDR" }} , 
 	{ "name": "m_axi_gmem0_ARID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "ARID" }} , 
 	{ "name": "m_axi_gmem0_ARLEN", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "gmem0", "role": "ARLEN" }} , 
 	{ "name": "m_axi_gmem0_ARSIZE", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem0", "role": "ARSIZE" }} , 
 	{ "name": "m_axi_gmem0_ARBURST", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem0", "role": "ARBURST" }} , 
 	{ "name": "m_axi_gmem0_ARLOCK", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem0", "role": "ARLOCK" }} , 
 	{ "name": "m_axi_gmem0_ARCACHE", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem0", "role": "ARCACHE" }} , 
 	{ "name": "m_axi_gmem0_ARPROT", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem0", "role": "ARPROT" }} , 
 	{ "name": "m_axi_gmem0_ARQOS", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem0", "role": "ARQOS" }} , 
 	{ "name": "m_axi_gmem0_ARREGION", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem0", "role": "ARREGION" }} , 
 	{ "name": "m_axi_gmem0_ARUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "ARUSER" }} , 
 	{ "name": "m_axi_gmem0_RVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "RVALID" }} , 
 	{ "name": "m_axi_gmem0_RREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "RREADY" }} , 
 	{ "name": "m_axi_gmem0_RDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":512, "type": "signal", "bundle":{"name": "gmem0", "role": "RDATA" }} , 
 	{ "name": "m_axi_gmem0_RLAST", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "RLAST" }} , 
 	{ "name": "m_axi_gmem0_RID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "RID" }} , 
 	{ "name": "m_axi_gmem0_RUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "RUSER" }} , 
 	{ "name": "m_axi_gmem0_RRESP", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem0", "role": "RRESP" }} , 
 	{ "name": "m_axi_gmem0_BVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "BVALID" }} , 
 	{ "name": "m_axi_gmem0_BREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "BREADY" }} , 
 	{ "name": "m_axi_gmem0_BRESP", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem0", "role": "BRESP" }} , 
 	{ "name": "m_axi_gmem0_BID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "BID" }} , 
 	{ "name": "m_axi_gmem0_BUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "BUSER" }}  ]}

set ArgLastReadFirstWriteLatency {
	softmax {
		gmem0 {Type IO LastRead 75 FirstWrite -1}
		in_r {Type I LastRead 0 FirstWrite -1}
		out_r {Type I LastRead 0 FirstWrite -1}}
	entry_proc {
		out_r {Type I LastRead 0 FirstWrite -1}
		out_r_c {Type O LastRead -1 FirstWrite 0}}
	load_input {
		gmem0 {Type I LastRead 75 FirstWrite -1}
		in_r {Type I LastRead 0 FirstWrite -1}}
	compute_stats {
		p_read {Type I LastRead 0 FirstWrite -1}
		p_read1 {Type I LastRead 0 FirstWrite -1}
		p_read2 {Type I LastRead 0 FirstWrite -1}
		p_read3 {Type I LastRead 0 FirstWrite -1}
		p_read4 {Type I LastRead 0 FirstWrite -1}
		p_read5 {Type I LastRead 0 FirstWrite -1}
		p_read6 {Type I LastRead 0 FirstWrite -1}
		p_read7 {Type I LastRead 0 FirstWrite -1}
		p_read8 {Type I LastRead 0 FirstWrite -1}
		p_read9 {Type I LastRead 0 FirstWrite -1}
		p_read10 {Type I LastRead 0 FirstWrite -1}
		p_read11 {Type I LastRead 0 FirstWrite -1}
		p_read12 {Type I LastRead 0 FirstWrite -1}
		p_read13 {Type I LastRead 0 FirstWrite -1}
		p_read14 {Type I LastRead 0 FirstWrite -1}
		p_read15 {Type I LastRead 0 FirstWrite -1}
		p_read16 {Type I LastRead 0 FirstWrite -1}
		p_read17 {Type I LastRead 0 FirstWrite -1}
		p_read18 {Type I LastRead 0 FirstWrite -1}
		p_read19 {Type I LastRead 0 FirstWrite -1}
		p_read20 {Type I LastRead 0 FirstWrite -1}
		p_read21 {Type I LastRead 0 FirstWrite -1}
		p_read22 {Type I LastRead 0 FirstWrite -1}
		p_read23 {Type I LastRead 0 FirstWrite -1}
		p_read24 {Type I LastRead 0 FirstWrite -1}
		p_read25 {Type I LastRead 0 FirstWrite -1}
		p_read26 {Type I LastRead 0 FirstWrite -1}
		p_read27 {Type I LastRead 0 FirstWrite -1}
		p_read28 {Type I LastRead 0 FirstWrite -1}
		p_read29 {Type I LastRead 0 FirstWrite -1}
		p_read30 {Type I LastRead 0 FirstWrite -1}
		p_read31 {Type I LastRead 0 FirstWrite -1}
		p_read32 {Type I LastRead 0 FirstWrite -1}
		p_read33 {Type I LastRead 0 FirstWrite -1}
		p_read34 {Type I LastRead 0 FirstWrite -1}
		p_read35 {Type I LastRead 0 FirstWrite -1}
		p_read36 {Type I LastRead 0 FirstWrite -1}
		p_read37 {Type I LastRead 0 FirstWrite -1}
		p_read38 {Type I LastRead 0 FirstWrite -1}
		p_read39 {Type I LastRead 0 FirstWrite -1}
		p_read40 {Type I LastRead 0 FirstWrite -1}
		p_read41 {Type I LastRead 0 FirstWrite -1}
		p_read42 {Type I LastRead 0 FirstWrite -1}
		p_read43 {Type I LastRead 0 FirstWrite -1}
		p_read44 {Type I LastRead 0 FirstWrite -1}
		p_read45 {Type I LastRead 0 FirstWrite -1}
		p_read46 {Type I LastRead 0 FirstWrite -1}
		p_read47 {Type I LastRead 0 FirstWrite -1}
		p_read48 {Type I LastRead 0 FirstWrite -1}
		p_read49 {Type I LastRead 0 FirstWrite -1}
		p_read50 {Type I LastRead 0 FirstWrite -1}
		p_read51 {Type I LastRead 0 FirstWrite -1}
		p_read52 {Type I LastRead 0 FirstWrite -1}
		p_read53 {Type I LastRead 0 FirstWrite -1}
		p_read54 {Type I LastRead 0 FirstWrite -1}
		p_read55 {Type I LastRead 0 FirstWrite -1}
		p_read56 {Type I LastRead 0 FirstWrite -1}
		p_read57 {Type I LastRead 0 FirstWrite -1}
		p_read58 {Type I LastRead 0 FirstWrite -1}
		p_read59 {Type I LastRead 0 FirstWrite -1}
		p_read60 {Type I LastRead 0 FirstWrite -1}
		p_read61 {Type I LastRead 0 FirstWrite -1}
		p_read62 {Type I LastRead 0 FirstWrite -1}
		p_read63 {Type I LastRead 0 FirstWrite -1}
		p_read64 {Type I LastRead 0 FirstWrite -1}
		p_read65 {Type I LastRead 0 FirstWrite -1}
		p_read66 {Type I LastRead 0 FirstWrite -1}
		p_read67 {Type I LastRead 0 FirstWrite -1}
		p_read68 {Type I LastRead 0 FirstWrite -1}
		p_read69 {Type I LastRead 0 FirstWrite -1}
		p_read70 {Type I LastRead 0 FirstWrite -1}
		p_read71 {Type I LastRead 0 FirstWrite -1}
		p_read72 {Type I LastRead 0 FirstWrite -1}
		p_read73 {Type I LastRead 0 FirstWrite -1}
		p_read74 {Type I LastRead 0 FirstWrite -1}
		p_read75 {Type I LastRead 0 FirstWrite -1}
		p_read76 {Type I LastRead 0 FirstWrite -1}
		p_read77 {Type I LastRead 0 FirstWrite -1}
		p_read78 {Type I LastRead 0 FirstWrite -1}
		p_read79 {Type I LastRead 0 FirstWrite -1}
		p_read80 {Type I LastRead 0 FirstWrite -1}
		p_read81 {Type I LastRead 0 FirstWrite -1}
		p_read82 {Type I LastRead 0 FirstWrite -1}
		p_read83 {Type I LastRead 0 FirstWrite -1}
		p_read84 {Type I LastRead 0 FirstWrite -1}
		p_read85 {Type I LastRead 0 FirstWrite -1}
		p_read86 {Type I LastRead 0 FirstWrite -1}
		p_read87 {Type I LastRead 0 FirstWrite -1}
		p_read88 {Type I LastRead 0 FirstWrite -1}
		p_read89 {Type I LastRead 0 FirstWrite -1}
		p_read90 {Type I LastRead 0 FirstWrite -1}
		p_read91 {Type I LastRead 0 FirstWrite -1}
		p_read92 {Type I LastRead 0 FirstWrite -1}
		p_read93 {Type I LastRead 0 FirstWrite -1}
		p_read94 {Type I LastRead 0 FirstWrite -1}
		p_read95 {Type I LastRead 0 FirstWrite -1}
		p_read96 {Type I LastRead 0 FirstWrite -1}
		p_read97 {Type I LastRead 0 FirstWrite -1}
		p_read98 {Type I LastRead 0 FirstWrite -1}
		p_read99 {Type I LastRead 0 FirstWrite -1}
		p_read100 {Type I LastRead 0 FirstWrite -1}
		p_read101 {Type I LastRead 0 FirstWrite -1}
		p_read102 {Type I LastRead 0 FirstWrite -1}
		p_read103 {Type I LastRead 0 FirstWrite -1}
		p_read104 {Type I LastRead 0 FirstWrite -1}
		p_read105 {Type I LastRead 0 FirstWrite -1}
		p_read106 {Type I LastRead 0 FirstWrite -1}
		p_read107 {Type I LastRead 0 FirstWrite -1}
		p_read108 {Type I LastRead 0 FirstWrite -1}
		p_read109 {Type I LastRead 0 FirstWrite -1}
		p_read110 {Type I LastRead 0 FirstWrite -1}
		p_read111 {Type I LastRead 0 FirstWrite -1}
		p_read112 {Type I LastRead 0 FirstWrite -1}
		p_read113 {Type I LastRead 0 FirstWrite -1}
		p_read114 {Type I LastRead 0 FirstWrite -1}
		p_read115 {Type I LastRead 0 FirstWrite -1}
		p_read116 {Type I LastRead 0 FirstWrite -1}
		p_read117 {Type I LastRead 0 FirstWrite -1}
		p_read118 {Type I LastRead 0 FirstWrite -1}
		p_read119 {Type I LastRead 0 FirstWrite -1}
		p_read120 {Type I LastRead 0 FirstWrite -1}
		p_read121 {Type I LastRead 0 FirstWrite -1}
		p_read122 {Type I LastRead 0 FirstWrite -1}
		p_read123 {Type I LastRead 0 FirstWrite -1}
		p_read124 {Type I LastRead 0 FirstWrite -1}
		p_read125 {Type I LastRead 0 FirstWrite -1}
		p_read126 {Type I LastRead 0 FirstWrite -1}
		p_read127 {Type I LastRead 0 FirstWrite -1}
		local_in_c {Type O LastRead -1 FirstWrite 0}
		local_in_1_c {Type O LastRead -1 FirstWrite 0}
		local_in_2_c {Type O LastRead -1 FirstWrite 0}
		local_in_3_c {Type O LastRead -1 FirstWrite 0}
		local_in_4_c {Type O LastRead -1 FirstWrite 0}
		local_in_5_c {Type O LastRead -1 FirstWrite 0}
		local_in_6_c {Type O LastRead -1 FirstWrite 0}
		local_in_7_c {Type O LastRead -1 FirstWrite 0}
		local_in_8_c {Type O LastRead -1 FirstWrite 0}
		local_in_9_c {Type O LastRead -1 FirstWrite 0}
		local_in_10_c {Type O LastRead -1 FirstWrite 0}
		local_in_11_c {Type O LastRead -1 FirstWrite 0}
		local_in_12_c {Type O LastRead -1 FirstWrite 0}
		local_in_13_c {Type O LastRead -1 FirstWrite 0}
		local_in_14_c {Type O LastRead -1 FirstWrite 0}
		local_in_15_c {Type O LastRead -1 FirstWrite 0}
		local_in_16_c {Type O LastRead -1 FirstWrite 0}
		local_in_17_c {Type O LastRead -1 FirstWrite 0}
		local_in_18_c {Type O LastRead -1 FirstWrite 0}
		local_in_19_c {Type O LastRead -1 FirstWrite 0}
		local_in_20_c {Type O LastRead -1 FirstWrite 0}
		local_in_21_c {Type O LastRead -1 FirstWrite 0}
		local_in_22_c {Type O LastRead -1 FirstWrite 0}
		local_in_23_c {Type O LastRead -1 FirstWrite 0}
		local_in_24_c {Type O LastRead -1 FirstWrite 0}
		local_in_25_c {Type O LastRead -1 FirstWrite 0}
		local_in_26_c {Type O LastRead -1 FirstWrite 0}
		local_in_27_c {Type O LastRead -1 FirstWrite 0}
		local_in_28_c {Type O LastRead -1 FirstWrite 0}
		local_in_29_c {Type O LastRead -1 FirstWrite 0}
		local_in_30_c {Type O LastRead -1 FirstWrite 0}
		local_in_31_c {Type O LastRead -1 FirstWrite 0}
		local_in_32_c {Type O LastRead -1 FirstWrite 0}
		local_in_33_c {Type O LastRead -1 FirstWrite 0}
		local_in_34_c {Type O LastRead -1 FirstWrite 0}
		local_in_35_c {Type O LastRead -1 FirstWrite 0}
		local_in_36_c {Type O LastRead -1 FirstWrite 0}
		local_in_37_c {Type O LastRead -1 FirstWrite 0}
		local_in_38_c {Type O LastRead -1 FirstWrite 0}
		local_in_39_c {Type O LastRead -1 FirstWrite 0}
		local_in_40_c {Type O LastRead -1 FirstWrite 0}
		local_in_41_c {Type O LastRead -1 FirstWrite 0}
		local_in_42_c {Type O LastRead -1 FirstWrite 0}
		local_in_43_c {Type O LastRead -1 FirstWrite 0}
		local_in_44_c {Type O LastRead -1 FirstWrite 0}
		local_in_45_c {Type O LastRead -1 FirstWrite 0}
		local_in_46_c {Type O LastRead -1 FirstWrite 0}
		local_in_47_c {Type O LastRead -1 FirstWrite 0}
		local_in_48_c {Type O LastRead -1 FirstWrite 0}
		local_in_49_c {Type O LastRead -1 FirstWrite 0}
		local_in_50_c {Type O LastRead -1 FirstWrite 0}
		local_in_51_c {Type O LastRead -1 FirstWrite 0}
		local_in_52_c {Type O LastRead -1 FirstWrite 0}
		local_in_53_c {Type O LastRead -1 FirstWrite 0}
		local_in_54_c {Type O LastRead -1 FirstWrite 0}
		local_in_55_c {Type O LastRead -1 FirstWrite 0}
		local_in_56_c {Type O LastRead -1 FirstWrite 0}
		local_in_57_c {Type O LastRead -1 FirstWrite 0}
		local_in_58_c {Type O LastRead -1 FirstWrite 0}
		local_in_59_c {Type O LastRead -1 FirstWrite 0}
		local_in_60_c {Type O LastRead -1 FirstWrite 0}
		local_in_61_c {Type O LastRead -1 FirstWrite 0}
		local_in_62_c {Type O LastRead -1 FirstWrite 0}
		local_in_63_c {Type O LastRead -1 FirstWrite 0}
		local_in_64_c {Type O LastRead -1 FirstWrite 0}
		local_in_65_c {Type O LastRead -1 FirstWrite 0}
		local_in_66_c {Type O LastRead -1 FirstWrite 0}
		local_in_67_c {Type O LastRead -1 FirstWrite 0}
		local_in_68_c {Type O LastRead -1 FirstWrite 0}
		local_in_69_c {Type O LastRead -1 FirstWrite 0}
		local_in_70_c {Type O LastRead -1 FirstWrite 0}
		local_in_71_c {Type O LastRead -1 FirstWrite 0}
		local_in_72_c {Type O LastRead -1 FirstWrite 0}
		local_in_73_c {Type O LastRead -1 FirstWrite 0}
		local_in_74_c {Type O LastRead -1 FirstWrite 0}
		local_in_75_c {Type O LastRead -1 FirstWrite 0}
		local_in_76_c {Type O LastRead -1 FirstWrite 0}
		local_in_77_c {Type O LastRead -1 FirstWrite 0}
		local_in_78_c {Type O LastRead -1 FirstWrite 0}
		local_in_79_c {Type O LastRead -1 FirstWrite 0}
		local_in_80_c {Type O LastRead -1 FirstWrite 0}
		local_in_81_c {Type O LastRead -1 FirstWrite 0}
		local_in_82_c {Type O LastRead -1 FirstWrite 0}
		local_in_83_c {Type O LastRead -1 FirstWrite 0}
		local_in_84_c {Type O LastRead -1 FirstWrite 0}
		local_in_85_c {Type O LastRead -1 FirstWrite 0}
		local_in_86_c {Type O LastRead -1 FirstWrite 0}
		local_in_87_c {Type O LastRead -1 FirstWrite 0}
		local_in_88_c {Type O LastRead -1 FirstWrite 0}
		local_in_89_c {Type O LastRead -1 FirstWrite 0}
		local_in_90_c {Type O LastRead -1 FirstWrite 0}
		local_in_91_c {Type O LastRead -1 FirstWrite 0}
		local_in_92_c {Type O LastRead -1 FirstWrite 0}
		local_in_93_c {Type O LastRead -1 FirstWrite 0}
		local_in_94_c {Type O LastRead -1 FirstWrite 0}
		local_in_95_c {Type O LastRead -1 FirstWrite 0}
		local_in_96_c {Type O LastRead -1 FirstWrite 0}
		local_in_97_c {Type O LastRead -1 FirstWrite 0}
		local_in_98_c {Type O LastRead -1 FirstWrite 0}
		local_in_99_c {Type O LastRead -1 FirstWrite 0}
		local_in_100_c {Type O LastRead -1 FirstWrite 0}
		local_in_101_c {Type O LastRead -1 FirstWrite 0}
		local_in_102_c {Type O LastRead -1 FirstWrite 0}
		local_in_103_c {Type O LastRead -1 FirstWrite 0}
		local_in_104_c {Type O LastRead -1 FirstWrite 0}
		local_in_105_c {Type O LastRead -1 FirstWrite 0}
		local_in_106_c {Type O LastRead -1 FirstWrite 0}
		local_in_107_c {Type O LastRead -1 FirstWrite 0}
		local_in_108_c {Type O LastRead -1 FirstWrite 0}
		local_in_109_c {Type O LastRead -1 FirstWrite 0}
		local_in_110_c {Type O LastRead -1 FirstWrite 0}
		local_in_111_c {Type O LastRead -1 FirstWrite 0}
		local_in_112_c {Type O LastRead -1 FirstWrite 0}
		local_in_113_c {Type O LastRead -1 FirstWrite 0}
		local_in_114_c {Type O LastRead -1 FirstWrite 0}
		local_in_115_c {Type O LastRead -1 FirstWrite 0}
		local_in_116_c {Type O LastRead -1 FirstWrite 0}
		local_in_117_c {Type O LastRead -1 FirstWrite 0}
		local_in_118_c {Type O LastRead -1 FirstWrite 0}
		local_in_119_c {Type O LastRead -1 FirstWrite 0}
		local_in_120_c {Type O LastRead -1 FirstWrite 0}
		local_in_121_c {Type O LastRead -1 FirstWrite 0}
		local_in_122_c {Type O LastRead -1 FirstWrite 0}
		local_in_123_c {Type O LastRead -1 FirstWrite 0}
		local_in_124_c {Type O LastRead -1 FirstWrite 0}
		local_in_125_c {Type O LastRead -1 FirstWrite 0}
		local_in_126_c {Type O LastRead -1 FirstWrite 0}
		local_in_127_c {Type O LastRead -1 FirstWrite 0}}
	compute_stats_Pipeline_VITIS_LOOP_19_1 {
		p_read {Type I LastRead 0 FirstWrite -1}
		p_read1 {Type I LastRead 0 FirstWrite -1}
		p_read2 {Type I LastRead 0 FirstWrite -1}
		p_read3 {Type I LastRead 0 FirstWrite -1}
		p_read4 {Type I LastRead 0 FirstWrite -1}
		p_read5 {Type I LastRead 0 FirstWrite -1}
		p_read6 {Type I LastRead 0 FirstWrite -1}
		p_read7 {Type I LastRead 0 FirstWrite -1}
		p_read8 {Type I LastRead 0 FirstWrite -1}
		p_read9 {Type I LastRead 0 FirstWrite -1}
		p_read10 {Type I LastRead 0 FirstWrite -1}
		p_read11 {Type I LastRead 0 FirstWrite -1}
		p_read12 {Type I LastRead 0 FirstWrite -1}
		p_read13 {Type I LastRead 0 FirstWrite -1}
		p_read14 {Type I LastRead 0 FirstWrite -1}
		p_read15 {Type I LastRead 0 FirstWrite -1}
		p_read16 {Type I LastRead 0 FirstWrite -1}
		p_read17 {Type I LastRead 0 FirstWrite -1}
		p_read18 {Type I LastRead 0 FirstWrite -1}
		p_read19 {Type I LastRead 0 FirstWrite -1}
		p_read20 {Type I LastRead 0 FirstWrite -1}
		p_read21 {Type I LastRead 0 FirstWrite -1}
		p_read22 {Type I LastRead 0 FirstWrite -1}
		p_read23 {Type I LastRead 0 FirstWrite -1}
		p_read24 {Type I LastRead 0 FirstWrite -1}
		p_read25 {Type I LastRead 0 FirstWrite -1}
		p_read26 {Type I LastRead 0 FirstWrite -1}
		p_read27 {Type I LastRead 0 FirstWrite -1}
		p_read28 {Type I LastRead 0 FirstWrite -1}
		p_read29 {Type I LastRead 0 FirstWrite -1}
		p_read30 {Type I LastRead 0 FirstWrite -1}
		p_read31 {Type I LastRead 0 FirstWrite -1}
		p_read32 {Type I LastRead 0 FirstWrite -1}
		p_read33 {Type I LastRead 0 FirstWrite -1}
		p_read34 {Type I LastRead 0 FirstWrite -1}
		p_read35 {Type I LastRead 0 FirstWrite -1}
		p_read36 {Type I LastRead 0 FirstWrite -1}
		p_read37 {Type I LastRead 0 FirstWrite -1}
		p_read38 {Type I LastRead 0 FirstWrite -1}
		p_read39 {Type I LastRead 0 FirstWrite -1}
		p_read40 {Type I LastRead 0 FirstWrite -1}
		p_read41 {Type I LastRead 0 FirstWrite -1}
		p_read42 {Type I LastRead 0 FirstWrite -1}
		p_read43 {Type I LastRead 0 FirstWrite -1}
		p_read44 {Type I LastRead 0 FirstWrite -1}
		p_read45 {Type I LastRead 0 FirstWrite -1}
		p_read46 {Type I LastRead 0 FirstWrite -1}
		p_read47 {Type I LastRead 0 FirstWrite -1}
		p_read48 {Type I LastRead 0 FirstWrite -1}
		p_read49 {Type I LastRead 0 FirstWrite -1}
		p_read50 {Type I LastRead 0 FirstWrite -1}
		p_read51 {Type I LastRead 0 FirstWrite -1}
		p_read52 {Type I LastRead 0 FirstWrite -1}
		p_read53 {Type I LastRead 0 FirstWrite -1}
		p_read54 {Type I LastRead 0 FirstWrite -1}
		p_read55 {Type I LastRead 0 FirstWrite -1}
		p_read56 {Type I LastRead 0 FirstWrite -1}
		p_read57 {Type I LastRead 0 FirstWrite -1}
		p_read58 {Type I LastRead 0 FirstWrite -1}
		p_read59 {Type I LastRead 0 FirstWrite -1}
		p_read60 {Type I LastRead 0 FirstWrite -1}
		p_read61 {Type I LastRead 0 FirstWrite -1}
		p_read62 {Type I LastRead 0 FirstWrite -1}
		p_read63 {Type I LastRead 0 FirstWrite -1}
		p_read64 {Type I LastRead 0 FirstWrite -1}
		p_read65 {Type I LastRead 0 FirstWrite -1}
		p_read66 {Type I LastRead 0 FirstWrite -1}
		p_read67 {Type I LastRead 0 FirstWrite -1}
		p_read68 {Type I LastRead 0 FirstWrite -1}
		p_read69 {Type I LastRead 0 FirstWrite -1}
		p_read70 {Type I LastRead 0 FirstWrite -1}
		p_read71 {Type I LastRead 0 FirstWrite -1}
		p_read72 {Type I LastRead 0 FirstWrite -1}
		p_read73 {Type I LastRead 0 FirstWrite -1}
		p_read74 {Type I LastRead 0 FirstWrite -1}
		p_read75 {Type I LastRead 0 FirstWrite -1}
		p_read76 {Type I LastRead 0 FirstWrite -1}
		p_read77 {Type I LastRead 0 FirstWrite -1}
		p_read78 {Type I LastRead 0 FirstWrite -1}
		p_read79 {Type I LastRead 0 FirstWrite -1}
		p_read80 {Type I LastRead 0 FirstWrite -1}
		p_read81 {Type I LastRead 0 FirstWrite -1}
		p_read82 {Type I LastRead 0 FirstWrite -1}
		p_read83 {Type I LastRead 0 FirstWrite -1}
		p_read84 {Type I LastRead 0 FirstWrite -1}
		p_read85 {Type I LastRead 0 FirstWrite -1}
		p_read86 {Type I LastRead 0 FirstWrite -1}
		p_read87 {Type I LastRead 0 FirstWrite -1}
		p_read88 {Type I LastRead 0 FirstWrite -1}
		p_read89 {Type I LastRead 0 FirstWrite -1}
		p_read90 {Type I LastRead 0 FirstWrite -1}
		p_read91 {Type I LastRead 0 FirstWrite -1}
		p_read92 {Type I LastRead 0 FirstWrite -1}
		p_read93 {Type I LastRead 0 FirstWrite -1}
		p_read94 {Type I LastRead 0 FirstWrite -1}
		p_read95 {Type I LastRead 0 FirstWrite -1}
		p_read96 {Type I LastRead 0 FirstWrite -1}
		p_read97 {Type I LastRead 0 FirstWrite -1}
		p_read98 {Type I LastRead 0 FirstWrite -1}
		p_read99 {Type I LastRead 0 FirstWrite -1}
		p_read100 {Type I LastRead 0 FirstWrite -1}
		p_read101 {Type I LastRead 0 FirstWrite -1}
		p_read102 {Type I LastRead 0 FirstWrite -1}
		p_read103 {Type I LastRead 0 FirstWrite -1}
		p_read104 {Type I LastRead 0 FirstWrite -1}
		p_read105 {Type I LastRead 0 FirstWrite -1}
		p_read106 {Type I LastRead 0 FirstWrite -1}
		p_read107 {Type I LastRead 0 FirstWrite -1}
		p_read108 {Type I LastRead 0 FirstWrite -1}
		p_read109 {Type I LastRead 0 FirstWrite -1}
		p_read110 {Type I LastRead 0 FirstWrite -1}
		p_read111 {Type I LastRead 0 FirstWrite -1}
		p_read112 {Type I LastRead 0 FirstWrite -1}
		p_read113 {Type I LastRead 0 FirstWrite -1}
		p_read114 {Type I LastRead 0 FirstWrite -1}
		p_read115 {Type I LastRead 0 FirstWrite -1}
		p_read116 {Type I LastRead 0 FirstWrite -1}
		p_read117 {Type I LastRead 0 FirstWrite -1}
		p_read118 {Type I LastRead 0 FirstWrite -1}
		p_read119 {Type I LastRead 0 FirstWrite -1}
		p_read120 {Type I LastRead 0 FirstWrite -1}
		p_read121 {Type I LastRead 0 FirstWrite -1}
		p_read122 {Type I LastRead 0 FirstWrite -1}
		p_read123 {Type I LastRead 0 FirstWrite -1}
		p_read124 {Type I LastRead 0 FirstWrite -1}
		p_read125 {Type I LastRead 0 FirstWrite -1}
		p_read126 {Type I LastRead 0 FirstWrite -1}
		p_read127 {Type I LastRead 0 FirstWrite -1}
		sum_1_out {Type O LastRead -1 FirstWrite 3}
		sum_sq_1_out {Type O LastRead -1 FirstWrite 3}}
	normalize_and_store {
		local_in_0 {Type I LastRead 0 FirstWrite -1}
		local_in_1 {Type I LastRead 0 FirstWrite -1}
		local_in_2 {Type I LastRead 0 FirstWrite -1}
		local_in_3 {Type I LastRead 0 FirstWrite -1}
		local_in_4 {Type I LastRead 0 FirstWrite -1}
		local_in_5 {Type I LastRead 0 FirstWrite -1}
		local_in_6 {Type I LastRead 0 FirstWrite -1}
		local_in_7 {Type I LastRead 0 FirstWrite -1}
		local_in_8 {Type I LastRead 0 FirstWrite -1}
		local_in_9 {Type I LastRead 0 FirstWrite -1}
		local_in_10 {Type I LastRead 0 FirstWrite -1}
		local_in_11 {Type I LastRead 0 FirstWrite -1}
		local_in_12 {Type I LastRead 0 FirstWrite -1}
		local_in_13 {Type I LastRead 0 FirstWrite -1}
		local_in_14 {Type I LastRead 0 FirstWrite -1}
		local_in_15 {Type I LastRead 0 FirstWrite -1}
		local_in_16 {Type I LastRead 0 FirstWrite -1}
		local_in_17 {Type I LastRead 0 FirstWrite -1}
		local_in_18 {Type I LastRead 0 FirstWrite -1}
		local_in_19 {Type I LastRead 0 FirstWrite -1}
		local_in_20 {Type I LastRead 0 FirstWrite -1}
		local_in_21 {Type I LastRead 0 FirstWrite -1}
		local_in_22 {Type I LastRead 0 FirstWrite -1}
		local_in_23 {Type I LastRead 0 FirstWrite -1}
		local_in_24 {Type I LastRead 0 FirstWrite -1}
		local_in_25 {Type I LastRead 0 FirstWrite -1}
		local_in_26 {Type I LastRead 0 FirstWrite -1}
		local_in_27 {Type I LastRead 0 FirstWrite -1}
		local_in_28 {Type I LastRead 0 FirstWrite -1}
		local_in_29 {Type I LastRead 0 FirstWrite -1}
		local_in_30 {Type I LastRead 0 FirstWrite -1}
		local_in_31 {Type I LastRead 0 FirstWrite -1}
		local_in_32 {Type I LastRead 0 FirstWrite -1}
		local_in_33 {Type I LastRead 0 FirstWrite -1}
		local_in_34 {Type I LastRead 0 FirstWrite -1}
		local_in_35 {Type I LastRead 0 FirstWrite -1}
		local_in_36 {Type I LastRead 0 FirstWrite -1}
		local_in_37 {Type I LastRead 0 FirstWrite -1}
		local_in_38 {Type I LastRead 0 FirstWrite -1}
		local_in_39 {Type I LastRead 0 FirstWrite -1}
		local_in_40 {Type I LastRead 0 FirstWrite -1}
		local_in_41 {Type I LastRead 0 FirstWrite -1}
		local_in_42 {Type I LastRead 0 FirstWrite -1}
		local_in_43 {Type I LastRead 0 FirstWrite -1}
		local_in_44 {Type I LastRead 0 FirstWrite -1}
		local_in_45 {Type I LastRead 0 FirstWrite -1}
		local_in_46 {Type I LastRead 0 FirstWrite -1}
		local_in_47 {Type I LastRead 0 FirstWrite -1}
		local_in_48 {Type I LastRead 0 FirstWrite -1}
		local_in_49 {Type I LastRead 0 FirstWrite -1}
		local_in_50 {Type I LastRead 0 FirstWrite -1}
		local_in_51 {Type I LastRead 0 FirstWrite -1}
		local_in_52 {Type I LastRead 0 FirstWrite -1}
		local_in_53 {Type I LastRead 0 FirstWrite -1}
		local_in_54 {Type I LastRead 0 FirstWrite -1}
		local_in_55 {Type I LastRead 0 FirstWrite -1}
		local_in_56 {Type I LastRead 0 FirstWrite -1}
		local_in_57 {Type I LastRead 0 FirstWrite -1}
		local_in_58 {Type I LastRead 0 FirstWrite -1}
		local_in_59 {Type I LastRead 0 FirstWrite -1}
		local_in_60 {Type I LastRead 0 FirstWrite -1}
		local_in_61 {Type I LastRead 0 FirstWrite -1}
		local_in_62 {Type I LastRead 0 FirstWrite -1}
		local_in_63 {Type I LastRead 0 FirstWrite -1}
		local_in_64 {Type I LastRead 0 FirstWrite -1}
		local_in_65 {Type I LastRead 0 FirstWrite -1}
		local_in_66 {Type I LastRead 0 FirstWrite -1}
		local_in_67 {Type I LastRead 0 FirstWrite -1}
		local_in_68 {Type I LastRead 0 FirstWrite -1}
		local_in_69 {Type I LastRead 0 FirstWrite -1}
		local_in_70 {Type I LastRead 0 FirstWrite -1}
		local_in_71 {Type I LastRead 0 FirstWrite -1}
		local_in_72 {Type I LastRead 0 FirstWrite -1}
		local_in_73 {Type I LastRead 0 FirstWrite -1}
		local_in_74 {Type I LastRead 0 FirstWrite -1}
		local_in_75 {Type I LastRead 0 FirstWrite -1}
		local_in_76 {Type I LastRead 0 FirstWrite -1}
		local_in_77 {Type I LastRead 0 FirstWrite -1}
		local_in_78 {Type I LastRead 0 FirstWrite -1}
		local_in_79 {Type I LastRead 0 FirstWrite -1}
		local_in_80 {Type I LastRead 0 FirstWrite -1}
		local_in_81 {Type I LastRead 0 FirstWrite -1}
		local_in_82 {Type I LastRead 0 FirstWrite -1}
		local_in_83 {Type I LastRead 0 FirstWrite -1}
		local_in_84 {Type I LastRead 0 FirstWrite -1}
		local_in_85 {Type I LastRead 0 FirstWrite -1}
		local_in_86 {Type I LastRead 0 FirstWrite -1}
		local_in_87 {Type I LastRead 0 FirstWrite -1}
		local_in_88 {Type I LastRead 0 FirstWrite -1}
		local_in_89 {Type I LastRead 0 FirstWrite -1}
		local_in_90 {Type I LastRead 0 FirstWrite -1}
		local_in_91 {Type I LastRead 0 FirstWrite -1}
		local_in_92 {Type I LastRead 0 FirstWrite -1}
		local_in_93 {Type I LastRead 0 FirstWrite -1}
		local_in_94 {Type I LastRead 0 FirstWrite -1}
		local_in_95 {Type I LastRead 0 FirstWrite -1}
		local_in_96 {Type I LastRead 0 FirstWrite -1}
		local_in_97 {Type I LastRead 0 FirstWrite -1}
		local_in_98 {Type I LastRead 0 FirstWrite -1}
		local_in_99 {Type I LastRead 0 FirstWrite -1}
		local_in_100 {Type I LastRead 0 FirstWrite -1}
		local_in_101 {Type I LastRead 0 FirstWrite -1}
		local_in_102 {Type I LastRead 0 FirstWrite -1}
		local_in_103 {Type I LastRead 0 FirstWrite -1}
		local_in_104 {Type I LastRead 0 FirstWrite -1}
		local_in_105 {Type I LastRead 0 FirstWrite -1}
		local_in_106 {Type I LastRead 0 FirstWrite -1}
		local_in_107 {Type I LastRead 0 FirstWrite -1}
		local_in_108 {Type I LastRead 0 FirstWrite -1}
		local_in_109 {Type I LastRead 0 FirstWrite -1}
		local_in_110 {Type I LastRead 0 FirstWrite -1}
		local_in_111 {Type I LastRead 0 FirstWrite -1}
		local_in_112 {Type I LastRead 0 FirstWrite -1}
		local_in_113 {Type I LastRead 0 FirstWrite -1}
		local_in_114 {Type I LastRead 0 FirstWrite -1}
		local_in_115 {Type I LastRead 0 FirstWrite -1}
		local_in_116 {Type I LastRead 0 FirstWrite -1}
		local_in_117 {Type I LastRead 0 FirstWrite -1}
		local_in_118 {Type I LastRead 0 FirstWrite -1}
		local_in_119 {Type I LastRead 0 FirstWrite -1}
		local_in_120 {Type I LastRead 0 FirstWrite -1}
		local_in_121 {Type I LastRead 0 FirstWrite -1}
		local_in_122 {Type I LastRead 0 FirstWrite -1}
		local_in_123 {Type I LastRead 0 FirstWrite -1}
		local_in_124 {Type I LastRead 0 FirstWrite -1}
		local_in_125 {Type I LastRead 0 FirstWrite -1}
		local_in_126 {Type I LastRead 0 FirstWrite -1}
		local_in_127 {Type I LastRead 0 FirstWrite -1}
		p_read {Type I LastRead 30 FirstWrite -1}
		p_read1 {Type I LastRead 0 FirstWrite -1}
		gmem0 {Type O LastRead 32 FirstWrite 3}
		out_r {Type I LastRead 0 FirstWrite -1}}
	normalize_and_store_Pipeline_VITIS_LOOP_32_1 {
		gmem0 {Type O LastRead -1 FirstWrite 3}
		sext_ln32 {Type I LastRead 0 FirstWrite -1}
		local_in_0_load {Type I LastRead 0 FirstWrite -1}
		local_in_1_load {Type I LastRead 0 FirstWrite -1}
		local_in_2_load {Type I LastRead 0 FirstWrite -1}
		local_in_3_load {Type I LastRead 0 FirstWrite -1}
		local_in_4_load {Type I LastRead 0 FirstWrite -1}
		local_in_5_load {Type I LastRead 0 FirstWrite -1}
		local_in_6_load {Type I LastRead 0 FirstWrite -1}
		local_in_7_load {Type I LastRead 0 FirstWrite -1}
		local_in_8_load {Type I LastRead 0 FirstWrite -1}
		local_in_9_load {Type I LastRead 0 FirstWrite -1}
		local_in_10_load {Type I LastRead 0 FirstWrite -1}
		local_in_11_load {Type I LastRead 0 FirstWrite -1}
		local_in_12_load {Type I LastRead 0 FirstWrite -1}
		local_in_13_load {Type I LastRead 0 FirstWrite -1}
		local_in_14_load {Type I LastRead 0 FirstWrite -1}
		local_in_15_load {Type I LastRead 0 FirstWrite -1}
		local_in_16_load {Type I LastRead 0 FirstWrite -1}
		local_in_17_load {Type I LastRead 0 FirstWrite -1}
		local_in_18_load {Type I LastRead 0 FirstWrite -1}
		local_in_19_load {Type I LastRead 0 FirstWrite -1}
		local_in_20_load {Type I LastRead 0 FirstWrite -1}
		local_in_21_load {Type I LastRead 0 FirstWrite -1}
		local_in_22_load {Type I LastRead 0 FirstWrite -1}
		local_in_23_load {Type I LastRead 0 FirstWrite -1}
		local_in_24_load {Type I LastRead 0 FirstWrite -1}
		local_in_25_load {Type I LastRead 0 FirstWrite -1}
		local_in_26_load {Type I LastRead 0 FirstWrite -1}
		local_in_27_load {Type I LastRead 0 FirstWrite -1}
		local_in_28_load {Type I LastRead 0 FirstWrite -1}
		local_in_29_load {Type I LastRead 0 FirstWrite -1}
		local_in_30_load {Type I LastRead 0 FirstWrite -1}
		local_in_31_load {Type I LastRead 0 FirstWrite -1}
		local_in_32_load {Type I LastRead 0 FirstWrite -1}
		local_in_33_load {Type I LastRead 0 FirstWrite -1}
		local_in_34_load {Type I LastRead 0 FirstWrite -1}
		local_in_35_load {Type I LastRead 0 FirstWrite -1}
		local_in_36_load {Type I LastRead 0 FirstWrite -1}
		local_in_37_load {Type I LastRead 0 FirstWrite -1}
		local_in_38_load {Type I LastRead 0 FirstWrite -1}
		local_in_39_load {Type I LastRead 0 FirstWrite -1}
		local_in_40_load {Type I LastRead 0 FirstWrite -1}
		local_in_41_load {Type I LastRead 0 FirstWrite -1}
		local_in_42_load {Type I LastRead 0 FirstWrite -1}
		local_in_43_load {Type I LastRead 0 FirstWrite -1}
		local_in_44_load {Type I LastRead 0 FirstWrite -1}
		local_in_45_load {Type I LastRead 0 FirstWrite -1}
		local_in_46_load {Type I LastRead 0 FirstWrite -1}
		local_in_47_load {Type I LastRead 0 FirstWrite -1}
		local_in_48_load {Type I LastRead 0 FirstWrite -1}
		local_in_49_load {Type I LastRead 0 FirstWrite -1}
		local_in_50_load {Type I LastRead 0 FirstWrite -1}
		local_in_51_load {Type I LastRead 0 FirstWrite -1}
		local_in_52_load {Type I LastRead 0 FirstWrite -1}
		local_in_53_load {Type I LastRead 0 FirstWrite -1}
		local_in_54_load {Type I LastRead 0 FirstWrite -1}
		local_in_55_load {Type I LastRead 0 FirstWrite -1}
		local_in_56_load {Type I LastRead 0 FirstWrite -1}
		local_in_57_load {Type I LastRead 0 FirstWrite -1}
		local_in_58_load {Type I LastRead 0 FirstWrite -1}
		local_in_59_load {Type I LastRead 0 FirstWrite -1}
		local_in_60_load {Type I LastRead 0 FirstWrite -1}
		local_in_61_load {Type I LastRead 0 FirstWrite -1}
		local_in_62_load {Type I LastRead 0 FirstWrite -1}
		local_in_63_load {Type I LastRead 0 FirstWrite -1}
		local_in_64_load {Type I LastRead 0 FirstWrite -1}
		local_in_65_load {Type I LastRead 0 FirstWrite -1}
		local_in_66_load {Type I LastRead 0 FirstWrite -1}
		local_in_67_load {Type I LastRead 0 FirstWrite -1}
		local_in_68_load {Type I LastRead 0 FirstWrite -1}
		local_in_69_load {Type I LastRead 0 FirstWrite -1}
		local_in_70_load {Type I LastRead 0 FirstWrite -1}
		local_in_71_load {Type I LastRead 0 FirstWrite -1}
		local_in_72_load {Type I LastRead 0 FirstWrite -1}
		local_in_73_load {Type I LastRead 0 FirstWrite -1}
		local_in_74_load {Type I LastRead 0 FirstWrite -1}
		local_in_75_load {Type I LastRead 0 FirstWrite -1}
		local_in_76_load {Type I LastRead 0 FirstWrite -1}
		local_in_77_load {Type I LastRead 0 FirstWrite -1}
		local_in_78_load {Type I LastRead 0 FirstWrite -1}
		local_in_79_load {Type I LastRead 0 FirstWrite -1}
		local_in_80_load {Type I LastRead 0 FirstWrite -1}
		local_in_81_load {Type I LastRead 0 FirstWrite -1}
		local_in_82_load {Type I LastRead 0 FirstWrite -1}
		local_in_83_load {Type I LastRead 0 FirstWrite -1}
		local_in_84_load {Type I LastRead 0 FirstWrite -1}
		local_in_85_load {Type I LastRead 0 FirstWrite -1}
		local_in_86_load {Type I LastRead 0 FirstWrite -1}
		local_in_87_load {Type I LastRead 0 FirstWrite -1}
		local_in_88_load {Type I LastRead 0 FirstWrite -1}
		local_in_89_load {Type I LastRead 0 FirstWrite -1}
		local_in_90_load {Type I LastRead 0 FirstWrite -1}
		local_in_91_load {Type I LastRead 0 FirstWrite -1}
		local_in_92_load {Type I LastRead 0 FirstWrite -1}
		local_in_93_load {Type I LastRead 0 FirstWrite -1}
		local_in_94_load {Type I LastRead 0 FirstWrite -1}
		local_in_95_load {Type I LastRead 0 FirstWrite -1}
		local_in_96_load {Type I LastRead 0 FirstWrite -1}
		local_in_97_load {Type I LastRead 0 FirstWrite -1}
		local_in_98_load {Type I LastRead 0 FirstWrite -1}
		local_in_99_load {Type I LastRead 0 FirstWrite -1}
		local_in_100_load {Type I LastRead 0 FirstWrite -1}
		local_in_101_load {Type I LastRead 0 FirstWrite -1}
		local_in_102_load {Type I LastRead 0 FirstWrite -1}
		local_in_103_load {Type I LastRead 0 FirstWrite -1}
		local_in_104_load {Type I LastRead 0 FirstWrite -1}
		local_in_105_load {Type I LastRead 0 FirstWrite -1}
		local_in_106_load {Type I LastRead 0 FirstWrite -1}
		local_in_107_load {Type I LastRead 0 FirstWrite -1}
		local_in_108_load {Type I LastRead 0 FirstWrite -1}
		local_in_109_load {Type I LastRead 0 FirstWrite -1}
		local_in_110_load {Type I LastRead 0 FirstWrite -1}
		local_in_111_load {Type I LastRead 0 FirstWrite -1}
		local_in_112_load {Type I LastRead 0 FirstWrite -1}
		local_in_113_load {Type I LastRead 0 FirstWrite -1}
		local_in_114_load {Type I LastRead 0 FirstWrite -1}
		local_in_115_load {Type I LastRead 0 FirstWrite -1}
		local_in_116_load {Type I LastRead 0 FirstWrite -1}
		local_in_117_load {Type I LastRead 0 FirstWrite -1}
		local_in_118_load {Type I LastRead 0 FirstWrite -1}
		local_in_119_load {Type I LastRead 0 FirstWrite -1}
		local_in_120_load {Type I LastRead 0 FirstWrite -1}
		local_in_121_load {Type I LastRead 0 FirstWrite -1}
		local_in_122_load {Type I LastRead 0 FirstWrite -1}
		local_in_123_load {Type I LastRead 0 FirstWrite -1}
		local_in_124_load {Type I LastRead 0 FirstWrite -1}
		local_in_125_load {Type I LastRead 0 FirstWrite -1}
		local_in_126_load {Type I LastRead 0 FirstWrite -1}
		local_in_127_load {Type I LastRead 0 FirstWrite -1}
		p_read {Type I LastRead 0 FirstWrite -1}
		inv_std {Type I LastRead 0 FirstWrite -1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "583", "Max" : "583"}
	, {"Name" : "Interval", "Min" : "238", "Max" : "238"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	gmem0 { m_axi {  { m_axi_gmem0_AWVALID VALID 1 1 }  { m_axi_gmem0_AWREADY READY 0 1 }  { m_axi_gmem0_AWADDR ADDR 1 64 }  { m_axi_gmem0_AWID ID 1 1 }  { m_axi_gmem0_AWLEN SIZE 1 8 }  { m_axi_gmem0_AWSIZE BURST 1 3 }  { m_axi_gmem0_AWBURST LOCK 1 2 }  { m_axi_gmem0_AWLOCK CACHE 1 2 }  { m_axi_gmem0_AWCACHE PROT 1 4 }  { m_axi_gmem0_AWPROT QOS 1 3 }  { m_axi_gmem0_AWQOS REGION 1 4 }  { m_axi_gmem0_AWREGION USER 1 4 }  { m_axi_gmem0_AWUSER DATA 1 1 }  { m_axi_gmem0_WVALID VALID 1 1 }  { m_axi_gmem0_WREADY READY 0 1 }  { m_axi_gmem0_WDATA FIFONUM 1 512 }  { m_axi_gmem0_WSTRB STRB 1 64 }  { m_axi_gmem0_WLAST LAST 1 1 }  { m_axi_gmem0_WID ID 1 1 }  { m_axi_gmem0_WUSER DATA 1 1 }  { m_axi_gmem0_ARVALID VALID 1 1 }  { m_axi_gmem0_ARREADY READY 0 1 }  { m_axi_gmem0_ARADDR ADDR 1 64 }  { m_axi_gmem0_ARID ID 1 1 }  { m_axi_gmem0_ARLEN SIZE 1 8 }  { m_axi_gmem0_ARSIZE BURST 1 3 }  { m_axi_gmem0_ARBURST LOCK 1 2 }  { m_axi_gmem0_ARLOCK CACHE 1 2 }  { m_axi_gmem0_ARCACHE PROT 1 4 }  { m_axi_gmem0_ARPROT QOS 1 3 }  { m_axi_gmem0_ARQOS REGION 1 4 }  { m_axi_gmem0_ARREGION USER 1 4 }  { m_axi_gmem0_ARUSER DATA 1 1 }  { m_axi_gmem0_RVALID VALID 0 1 }  { m_axi_gmem0_RREADY READY 1 1 }  { m_axi_gmem0_RDATA FIFONUM 0 512 }  { m_axi_gmem0_RLAST LAST 0 1 }  { m_axi_gmem0_RID ID 0 1 }  { m_axi_gmem0_RUSER DATA 0 1 }  { m_axi_gmem0_RRESP RESP 0 2 }  { m_axi_gmem0_BVALID VALID 0 1 }  { m_axi_gmem0_BREADY READY 1 1 }  { m_axi_gmem0_BRESP RESP 0 2 }  { m_axi_gmem0_BID ID 0 1 }  { m_axi_gmem0_BUSER DATA 0 1 } } }
}

set maxi_interface_dict [dict create]
dict set maxi_interface_dict gmem0 { CHANNEL_NUM 0 BUNDLE gmem0 NUM_READ_OUTSTANDING 16 NUM_WRITE_OUTSTANDING 16 MAX_READ_BURST_LENGTH 16 MAX_WRITE_BURST_LENGTH 16 READ_WRITE_MODE READ_WRITE}

# RTL port scheduling information:
set fifoSchedulingInfoList { 
}

# RTL bus port read request latency information:
set busReadReqLatencyList { 
	{ gmem0 64 }
}

# RTL bus port write response latency information:
set busWriteResLatencyList { 
	{ gmem0 64 }
}

# RTL array port load latency information:
set memoryLoadLatencyList { 
}
