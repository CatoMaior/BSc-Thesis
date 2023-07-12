set moduleName MADS_Pipeline_VITIS_LOOP_17_1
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
set C_modelName {MADS_Pipeline_VITIS_LOOP_17_1}
set C_modelType { void 0 }
set C_modelArgList {
	{ arrayidx4179_load_0_i19_lcssa24 int 32 regular  }
	{ p_lcssa22 int 32 regular  }
	{ pollMatrix int 32 regular {array 8 { 1 1 } 1 1 }  }
	{ p_read int 32 regular  }
	{ p_read1 int 32 regular  }
	{ lastD int 32 regular  }
	{ par_vIn int 18 regular  }
	{ p_read2 int 32 regular  }
	{ arrayidx4179_load_0_i20_out int 32 regular {pointer 1}  }
	{ p_out int 32 regular {pointer 1}  }
	{ optimum_V_0 int 31 regular {pointer 1} {global 1}  }
	{ optimum_V_1 int 31 regular {pointer 1} {global 1}  }
	{ success int 1 regular {pointer 1} {global 1}  }
}
set C_modelArgMapList {[ 
	{ "Name" : "arrayidx4179_load_0_i19_lcssa24", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "p_lcssa22", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "pollMatrix", "interface" : "memory", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "p_read", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "p_read1", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "lastD", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "par_vIn", "interface" : "wire", "bitwidth" : 18, "direction" : "READONLY"} , 
 	{ "Name" : "p_read2", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "arrayidx4179_load_0_i20_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "p_out", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "optimum_V_0", "interface" : "wire", "bitwidth" : 31, "direction" : "WRITEONLY", "extern" : 0} , 
 	{ "Name" : "optimum_V_1", "interface" : "wire", "bitwidth" : 31, "direction" : "WRITEONLY", "extern" : 0} , 
 	{ "Name" : "success", "interface" : "wire", "bitwidth" : 1, "direction" : "WRITEONLY", "extern" : 0} ]}
# RTL Port declarations: 
set portNum 42
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ arrayidx4179_load_0_i19_lcssa24 sc_in sc_lv 32 signal 0 } 
	{ p_lcssa22 sc_in sc_lv 32 signal 1 } 
	{ pollMatrix_address0 sc_out sc_lv 3 signal 2 } 
	{ pollMatrix_ce0 sc_out sc_logic 1 signal 2 } 
	{ pollMatrix_q0 sc_in sc_lv 32 signal 2 } 
	{ pollMatrix_address1 sc_out sc_lv 3 signal 2 } 
	{ pollMatrix_ce1 sc_out sc_logic 1 signal 2 } 
	{ pollMatrix_q1 sc_in sc_lv 32 signal 2 } 
	{ p_read sc_in sc_lv 32 signal 3 } 
	{ p_read1 sc_in sc_lv 32 signal 4 } 
	{ lastD sc_in sc_lv 32 signal 5 } 
	{ par_vIn sc_in sc_lv 18 signal 6 } 
	{ p_read2 sc_in sc_lv 32 signal 7 } 
	{ arrayidx4179_load_0_i20_out sc_out sc_lv 32 signal 8 } 
	{ arrayidx4179_load_0_i20_out_ap_vld sc_out sc_logic 1 outvld 8 } 
	{ p_out sc_out sc_lv 32 signal 9 } 
	{ p_out_ap_vld sc_out sc_logic 1 outvld 9 } 
	{ optimum_V_0 sc_out sc_lv 31 signal 10 } 
	{ optimum_V_0_ap_vld sc_out sc_logic 1 outvld 10 } 
	{ optimum_V_1 sc_out sc_lv 31 signal 11 } 
	{ optimum_V_1_ap_vld sc_out sc_logic 1 outvld 11 } 
	{ success sc_out sc_lv 1 signal 12 } 
	{ success_ap_vld sc_out sc_logic 1 outvld 12 } 
	{ grp_costFunction_fu_136_p_din1 sc_out sc_lv 31 signal -1 } 
	{ grp_costFunction_fu_136_p_din2 sc_out sc_lv 31 signal -1 } 
	{ grp_costFunction_fu_136_p_din3 sc_out sc_lv 32 signal -1 } 
	{ grp_costFunction_fu_136_p_din4 sc_out sc_lv 32 signal -1 } 
	{ grp_costFunction_fu_136_p_din5 sc_out sc_lv 32 signal -1 } 
	{ grp_costFunction_fu_136_p_din6 sc_out sc_lv 18 signal -1 } 
	{ grp_costFunction_fu_136_p_din7 sc_out sc_lv 32 signal -1 } 
	{ grp_costFunction_fu_136_p_dout0_0 sc_in sc_lv 32 signal -1 } 
	{ grp_costFunction_fu_136_p_dout0_1 sc_in sc_lv 32 signal -1 } 
	{ grp_costFunction_fu_136_p_start sc_out sc_logic 1 signal -1 } 
	{ grp_costFunction_fu_136_p_ready sc_in sc_logic 1 signal -1 } 
	{ grp_costFunction_fu_136_p_done sc_in sc_logic 1 signal -1 } 
	{ grp_costFunction_fu_136_p_idle sc_in sc_logic 1 signal -1 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "arrayidx4179_load_0_i19_lcssa24", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "arrayidx4179_load_0_i19_lcssa24", "role": "default" }} , 
 	{ "name": "p_lcssa22", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "p_lcssa22", "role": "default" }} , 
 	{ "name": "pollMatrix_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "pollMatrix", "role": "address0" }} , 
 	{ "name": "pollMatrix_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "pollMatrix", "role": "ce0" }} , 
 	{ "name": "pollMatrix_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "pollMatrix", "role": "q0" }} , 
 	{ "name": "pollMatrix_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "pollMatrix", "role": "address1" }} , 
 	{ "name": "pollMatrix_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "pollMatrix", "role": "ce1" }} , 
 	{ "name": "pollMatrix_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "pollMatrix", "role": "q1" }} , 
 	{ "name": "p_read", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "p_read", "role": "default" }} , 
 	{ "name": "p_read1", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "p_read1", "role": "default" }} , 
 	{ "name": "lastD", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "lastD", "role": "default" }} , 
 	{ "name": "par_vIn", "direction": "in", "datatype": "sc_lv", "bitwidth":18, "type": "signal", "bundle":{"name": "par_vIn", "role": "default" }} , 
 	{ "name": "p_read2", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "p_read2", "role": "default" }} , 
 	{ "name": "arrayidx4179_load_0_i20_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "arrayidx4179_load_0_i20_out", "role": "default" }} , 
 	{ "name": "arrayidx4179_load_0_i20_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "arrayidx4179_load_0_i20_out", "role": "ap_vld" }} , 
 	{ "name": "p_out", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "p_out", "role": "default" }} , 
 	{ "name": "p_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "p_out", "role": "ap_vld" }} , 
 	{ "name": "optimum_V_0", "direction": "out", "datatype": "sc_lv", "bitwidth":31, "type": "signal", "bundle":{"name": "optimum_V_0", "role": "default" }} , 
 	{ "name": "optimum_V_0_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "optimum_V_0", "role": "ap_vld" }} , 
 	{ "name": "optimum_V_1", "direction": "out", "datatype": "sc_lv", "bitwidth":31, "type": "signal", "bundle":{"name": "optimum_V_1", "role": "default" }} , 
 	{ "name": "optimum_V_1_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "optimum_V_1", "role": "ap_vld" }} , 
 	{ "name": "success", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "success", "role": "default" }} , 
 	{ "name": "success_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "success", "role": "ap_vld" }} , 
 	{ "name": "grp_costFunction_fu_136_p_din1", "direction": "out", "datatype": "sc_lv", "bitwidth":31, "type": "signal", "bundle":{"name": "grp_costFunction_fu_136_p_din1", "role": "default" }} , 
 	{ "name": "grp_costFunction_fu_136_p_din2", "direction": "out", "datatype": "sc_lv", "bitwidth":31, "type": "signal", "bundle":{"name": "grp_costFunction_fu_136_p_din2", "role": "default" }} , 
 	{ "name": "grp_costFunction_fu_136_p_din3", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_costFunction_fu_136_p_din3", "role": "default" }} , 
 	{ "name": "grp_costFunction_fu_136_p_din4", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_costFunction_fu_136_p_din4", "role": "default" }} , 
 	{ "name": "grp_costFunction_fu_136_p_din5", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_costFunction_fu_136_p_din5", "role": "default" }} , 
 	{ "name": "grp_costFunction_fu_136_p_din6", "direction": "out", "datatype": "sc_lv", "bitwidth":18, "type": "signal", "bundle":{"name": "grp_costFunction_fu_136_p_din6", "role": "default" }} , 
 	{ "name": "grp_costFunction_fu_136_p_din7", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_costFunction_fu_136_p_din7", "role": "default" }} , 
 	{ "name": "grp_costFunction_fu_136_p_dout0_0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_costFunction_fu_136_p_dout0_0", "role": "default" }} , 
 	{ "name": "grp_costFunction_fu_136_p_dout0_1", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "grp_costFunction_fu_136_p_dout0_1", "role": "default" }} , 
 	{ "name": "grp_costFunction_fu_136_p_start", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_costFunction_fu_136_p_start", "role": "default" }} , 
 	{ "name": "grp_costFunction_fu_136_p_ready", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_costFunction_fu_136_p_ready", "role": "default" }} , 
 	{ "name": "grp_costFunction_fu_136_p_done", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_costFunction_fu_136_p_done", "role": "default" }} , 
 	{ "name": "grp_costFunction_fu_136_p_idle", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_costFunction_fu_136_p_idle", "role": "default" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "",
		"CDFG" : "MADS_Pipeline_VITIS_LOOP_17_1",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "937", "EstimateLatencyMax" : "202509",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"Port" : [
			{"Name" : "arrayidx4179_load_0_i19_lcssa24", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_lcssa22", "Type" : "None", "Direction" : "I"},
			{"Name" : "pollMatrix", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "p_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read1", "Type" : "None", "Direction" : "I"},
			{"Name" : "lastD", "Type" : "None", "Direction" : "I"},
			{"Name" : "par_vIn", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read2", "Type" : "None", "Direction" : "I"},
			{"Name" : "arrayidx4179_load_0_i20_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "optimum_V_0", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "optimum_V_1", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "success", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_17_1", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "7", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state7"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]}]}


set ArgLastReadFirstWriteLatency {
	MADS_Pipeline_VITIS_LOOP_17_1 {
		arrayidx4179_load_0_i19_lcssa24 {Type I LastRead 0 FirstWrite -1}
		p_lcssa22 {Type I LastRead 0 FirstWrite -1}
		pollMatrix {Type I LastRead 2 FirstWrite -1}
		p_read {Type I LastRead 0 FirstWrite -1}
		p_read1 {Type I LastRead 0 FirstWrite -1}
		lastD {Type I LastRead 0 FirstWrite -1}
		par_vIn {Type I LastRead 0 FirstWrite -1}
		p_read2 {Type I LastRead 0 FirstWrite -1}
		arrayidx4179_load_0_i20_out {Type O LastRead -1 FirstWrite 1}
		p_out {Type O LastRead -1 FirstWrite 1}
		optimum_V_0 {Type O LastRead -1 FirstWrite 6}
		optimum_V_1 {Type O LastRead -1 FirstWrite 6}
		success {Type O LastRead -1 FirstWrite 6}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "937", "Max" : "202509"}
	, {"Name" : "Interval", "Min" : "937", "Max" : "202509"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	arrayidx4179_load_0_i19_lcssa24 { ap_none {  { arrayidx4179_load_0_i19_lcssa24 in_data 0 32 } } }
	p_lcssa22 { ap_none {  { p_lcssa22 in_data 0 32 } } }
	pollMatrix { ap_memory {  { pollMatrix_address0 mem_address 1 3 }  { pollMatrix_ce0 mem_ce 1 1 }  { pollMatrix_q0 mem_dout 0 32 }  { pollMatrix_address1 MemPortADDR2 1 3 }  { pollMatrix_ce1 MemPortCE2 1 1 }  { pollMatrix_q1 MemPortDOUT2 0 32 } } }
	p_read { ap_none {  { p_read in_data 0 32 } } }
	p_read1 { ap_none {  { p_read1 in_data 0 32 } } }
	lastD { ap_none {  { lastD in_data 0 32 } } }
	par_vIn { ap_none {  { par_vIn in_data 0 18 } } }
	p_read2 { ap_none {  { p_read2 in_data 0 32 } } }
	arrayidx4179_load_0_i20_out { ap_vld {  { arrayidx4179_load_0_i20_out out_data 1 32 }  { arrayidx4179_load_0_i20_out_ap_vld out_vld 1 1 } } }
	p_out { ap_vld {  { p_out out_data 1 32 }  { p_out_ap_vld out_vld 1 1 } } }
	optimum_V_0 { ap_vld {  { optimum_V_0 out_data 1 31 }  { optimum_V_0_ap_vld out_vld 1 1 } } }
	optimum_V_1 { ap_vld {  { optimum_V_1 out_data 1 31 }  { optimum_V_1_ap_vld out_vld 1 1 } } }
	success { ap_vld {  { success out_data 1 1 }  { success_ap_vld out_vld 1 1 } } }
}
