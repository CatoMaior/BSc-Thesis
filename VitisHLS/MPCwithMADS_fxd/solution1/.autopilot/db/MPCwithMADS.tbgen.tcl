set moduleName MPCwithMADS
set isTopModule 1
set isCombinational 0
set isDatapathOnly 0
set isPipelined 0
set pipeline_type none
set FunctionProtocol ap_ctrl_hs
set isOneStateSeq 0
set ProfileFlag 0
set StallSigGenFlag 0
set isEnableWaveformDebug 1
set C_modelName {MPCwithMADS}
set C_modelType { void 0 }
set C_modelArgList {
	{ x_0 int 32 regular {pointer 0}  }
	{ x_1 int 32 regular {pointer 0}  }
	{ lastD int 32 regular  }
	{ par int 64 regular  }
	{ ref int 32 regular {pointer 0}  }
	{ uOpt int 32 regular {pointer 1}  }
}
set C_modelArgMapList {[ 
	{ "Name" : "x_0", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "x_1", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "lastD", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "par", "interface" : "wire", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "ref", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "uOpt", "interface" : "wire", "bitwidth" : 32, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 13
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ x_0 sc_in sc_lv 32 signal 0 } 
	{ x_1 sc_in sc_lv 32 signal 1 } 
	{ lastD sc_in sc_lv 32 signal 2 } 
	{ par sc_in sc_lv 64 signal 3 } 
	{ ref sc_in sc_lv 32 signal 4 } 
	{ uOpt sc_out sc_lv 32 signal 5 } 
	{ uOpt_ap_vld sc_out sc_logic 1 outvld 5 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "x_0", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "x_0", "role": "default" }} , 
 	{ "name": "x_1", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "x_1", "role": "default" }} , 
 	{ "name": "lastD", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "lastD", "role": "default" }} , 
 	{ "name": "par", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "par", "role": "default" }} , 
 	{ "name": "ref", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "ref", "role": "default" }} , 
 	{ "name": "uOpt", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "uOpt", "role": "default" }} , 
 	{ "name": "uOpt_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "uOpt", "role": "ap_vld" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "3", "125", "126"],
		"CDFG" : "MPCwithMADS",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11043", "EstimateLatencyMax" : "2077172",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"Port" : [
			{"Name" : "x_0", "Type" : "None", "Direction" : "I"},
			{"Name" : "x_1", "Type" : "None", "Direction" : "I"},
			{"Name" : "lastD", "Type" : "None", "Direction" : "I"},
			{"Name" : "par", "Type" : "None", "Direction" : "I"},
			{"Name" : "ref", "Type" : "None", "Direction" : "I"},
			{"Name" : "uOpt", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "firstCall", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "optimum_V_0", "Type" : "OVld", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_MPCwithMADS_Pipeline_VITIS_LOOP_39_2_fu_135", "Port" : "optimum_V_0", "Inst_start_state" : "10", "Inst_end_state" : "11"},
					{"ID" : "3", "SubInstance" : "grp_MADS_fu_143", "Port" : "optimum_V_0", "Inst_start_state" : "13", "Inst_end_state" : "14"}]},
			{"Name" : "optimum_V_1", "Type" : "OVld", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_MPCwithMADS_Pipeline_VITIS_LOOP_39_2_fu_135", "Port" : "optimum_V_1", "Inst_start_state" : "10", "Inst_end_state" : "11"},
					{"ID" : "3", "SubInstance" : "grp_MADS_fu_143", "Port" : "optimum_V_1", "Inst_start_state" : "13", "Inst_end_state" : "14"}]},
			{"Name" : "R1_V", "Type" : "OVld", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "grp_MADS_fu_143", "Port" : "R1_V", "Inst_start_state" : "13", "Inst_end_state" : "14"}]},
			{"Name" : "R2_V", "Type" : "OVld", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "grp_MADS_fu_143", "Port" : "R2_V", "Inst_start_state" : "13", "Inst_end_state" : "14"}]},
			{"Name" : "success", "Type" : "OVld", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "3", "SubInstance" : "grp_MADS_fu_143", "Port" : "success", "Inst_start_state" : "13", "Inst_end_state" : "14"}]}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_MPCwithMADS_Pipeline_VITIS_LOOP_39_2_fu_135", "Parent" : "0", "Child" : ["2"],
		"CDFG" : "MPCwithMADS_Pipeline_VITIS_LOOP_39_2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "4", "EstimateLatencyMax" : "4",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"Port" : [
			{"Name" : "optimum_V_0", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "optimum_V_1", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_39_2", "PipelineType" : "NotSupport"}]},
	{"ID" : "2", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_MPCwithMADS_Pipeline_VITIS_LOOP_39_2_fu_135.flow_control_loop_pipe_sequential_init_U", "Parent" : "1"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143", "Parent" : "0", "Child" : ["4", "5", "113", "115", "124"],
		"CDFG" : "MADS",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "11031", "EstimateLatencyMax" : "2077154",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"Port" : [
			{"Name" : "p_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read1", "Type" : "None", "Direction" : "I"},
			{"Name" : "lastD", "Type" : "None", "Direction" : "I"},
			{"Name" : "par_vIn", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read2", "Type" : "None", "Direction" : "I"},
			{"Name" : "optimum_V_0", "Type" : "OVld", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "115", "SubInstance" : "grp_generatePollMatrix_fu_162", "Port" : "optimum_V_0", "Inst_start_state" : "6", "Inst_end_state" : "7"},
					{"ID" : "124", "SubInstance" : "grp_MADS_Pipeline_VITIS_LOOP_17_1_fu_179", "Port" : "optimum_V_0", "Inst_start_state" : "8", "Inst_end_state" : "9"}]},
			{"Name" : "optimum_V_1", "Type" : "OVld", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "115", "SubInstance" : "grp_generatePollMatrix_fu_162", "Port" : "optimum_V_1", "Inst_start_state" : "6", "Inst_end_state" : "7"},
					{"ID" : "124", "SubInstance" : "grp_MADS_Pipeline_VITIS_LOOP_17_1_fu_179", "Port" : "optimum_V_1", "Inst_start_state" : "8", "Inst_end_state" : "9"}]},
			{"Name" : "R1_V", "Type" : "OVld", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "115", "SubInstance" : "grp_generatePollMatrix_fu_162", "Port" : "R1_V", "Inst_start_state" : "6", "Inst_end_state" : "7"}]},
			{"Name" : "R2_V", "Type" : "OVld", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "115", "SubInstance" : "grp_generatePollMatrix_fu_162", "Port" : "R2_V", "Inst_start_state" : "6", "Inst_end_state" : "7"}]},
			{"Name" : "success", "Type" : "OVld", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "124", "SubInstance" : "grp_MADS_Pipeline_VITIS_LOOP_17_1_fu_179", "Port" : "success", "Inst_start_state" : "8", "Inst_end_state" : "9"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_26_2", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "10", "FirstState" : "ap_ST_fsm_state4", "LastState" : ["ap_ST_fsm_state10"], "QuitState" : ["ap_ST_fsm_state4"], "PreState" : ["ap_ST_fsm_state3"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "4", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.pollMatrix_U", "Parent" : "3"},
	{"ID" : "5", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136", "Parent" : "3", "Child" : ["6", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40", "41", "42", "43", "44", "45", "46", "47", "48", "49", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "60", "61", "62", "63", "64", "65", "66", "67", "68", "69", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "110", "111", "112"],
		"CDFG" : "costFunction",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "228", "EstimateLatencyMax" : "50621",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"Port" : [
			{"Name" : "p_read2", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read7", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read8", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read13", "Type" : "None", "Direction" : "I"},
			{"Name" : "lastD", "Type" : "None", "Direction" : "I"},
			{"Name" : "par_vIn", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read24", "Type" : "None", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_106_4", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "1862", "FirstState" : "ap_ST_fsm_state41", "LastState" : ["ap_ST_fsm_state203"], "QuitState" : ["ap_ST_fsm_state41"], "PreState" : ["ap_ST_fsm_state40"], "PostState" : ["ap_ST_fsm_state204"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_150_5", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "1862", "FirstState" : "ap_ST_fsm_state252", "LastState" : ["ap_ST_fsm_state413"], "QuitState" : ["ap_ST_fsm_state252"], "PreState" : ["ap_ST_fsm_state251"], "PostState" : ["ap_ST_fsm_state414"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_106_4", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "1862", "FirstState" : "ap_ST_fsm_state453", "LastState" : ["ap_ST_fsm_state615"], "QuitState" : ["ap_ST_fsm_state453"], "PreState" : ["ap_ST_fsm_state452"], "PostState" : ["ap_ST_fsm_state616"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_150_5", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "1862", "FirstState" : "ap_ST_fsm_state664", "LastState" : ["ap_ST_fsm_state825"], "QuitState" : ["ap_ST_fsm_state664"], "PreState" : ["ap_ST_fsm_state663"], "PostState" : ["ap_ST_fsm_state826"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_106_4", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "1862", "FirstState" : "ap_ST_fsm_state831", "LastState" : ["ap_ST_fsm_state993"], "QuitState" : ["ap_ST_fsm_state831"], "PreState" : ["ap_ST_fsm_state830"], "PostState" : ["ap_ST_fsm_state994"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_150_5", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "1862", "FirstState" : "ap_ST_fsm_state1008", "LastState" : ["ap_ST_fsm_state1169"], "QuitState" : ["ap_ST_fsm_state1008"], "PreState" : ["ap_ST_fsm_state1007"], "PostState" : ["ap_ST_fsm_state1170"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_106_4", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "1862", "FirstState" : "ap_ST_fsm_state1175", "LastState" : ["ap_ST_fsm_state1337"], "QuitState" : ["ap_ST_fsm_state1175"], "PreState" : ["ap_ST_fsm_state1174"], "PostState" : ["ap_ST_fsm_state1338"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_150_5", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "1862", "FirstState" : "ap_ST_fsm_state1352", "LastState" : ["ap_ST_fsm_state1513"], "QuitState" : ["ap_ST_fsm_state1352"], "PreState" : ["ap_ST_fsm_state1351"], "PostState" : ["ap_ST_fsm_state1514"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_106_4", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "1862", "FirstState" : "ap_ST_fsm_state1519", "LastState" : ["ap_ST_fsm_state1681"], "QuitState" : ["ap_ST_fsm_state1519"], "PreState" : ["ap_ST_fsm_state1518"], "PostState" : ["ap_ST_fsm_state1682"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_150_5", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "1862", "FirstState" : "ap_ST_fsm_state1696", "LastState" : ["ap_ST_fsm_state1857"], "QuitState" : ["ap_ST_fsm_state1696"], "PreState" : ["ap_ST_fsm_state1695"], "PostState" : ["ap_ST_fsm_state1858"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "6", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.grp_varL_fu_509", "Parent" : "5", "Child" : ["7", "9", "10", "11", "12"],
		"CDFG" : "varL",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "0", "ap_start" : "0", "ap_ready" : "0", "ap_done" : "0", "ap_continue" : "0", "ap_idle" : "0", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "96", "EstimateLatencyMin" : "96", "EstimateLatencyMax" : "96",
		"Combinational" : "0",
		"Datapath" : "1",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"Port" : [
			{"Name" : "i", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "7", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.grp_varL_fu_509.grp_generic_atan_32_8_s_fu_58", "Parent" : "6", "Child" : ["8"],
		"CDFG" : "generic_atan_32_8_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "0", "ap_start" : "0", "ap_ready" : "0", "ap_done" : "0", "ap_continue" : "0", "ap_idle" : "0", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "84", "EstimateLatencyMin" : "84", "EstimateLatencyMax" : "84",
		"Combinational" : "0",
		"Datapath" : "1",
		"ClockEnable" : "1",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"Port" : [
			{"Name" : "in_r", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "8", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.grp_varL_fu_509.grp_generic_atan_32_8_s_fu_58.ddiv_64ns_64ns_64_59_no_dsp_1_U3", "Parent" : "7"},
	{"ID" : "9", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.grp_varL_fu_509.mul_33s_26ns_56_2_0_U6", "Parent" : "6"},
	{"ID" : "10", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.grp_varL_fu_509.mul_26s_25ns_51_1_0_U7", "Parent" : "6"},
	{"ID" : "11", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.grp_varL_fu_509.mul_28s_24ns_51_3_0_U8", "Parent" : "6"},
	{"ID" : "12", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.grp_varL_fu_509.mul_27s_33ns_58_2_0_U9", "Parent" : "6"},
	{"ID" : "13", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.udiv_32ns_5ns_32_36_1_U15", "Parent" : "5"},
	{"ID" : "14", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_28s_14ns_42_3_1_U16", "Parent" : "5"},
	{"ID" : "15", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_33s_8ns_41_2_1_U17", "Parent" : "5"},
	{"ID" : "16", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.udiv_53ns_54s_32_57_1_U18", "Parent" : "5"},
	{"ID" : "17", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_16s_47_2_1_U19", "Parent" : "5"},
	{"ID" : "18", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_17ns_48_2_1_U20", "Parent" : "5"},
	{"ID" : "19", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_48s_27ns_72_5_1_U21", "Parent" : "5"},
	{"ID" : "20", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_31s_32s_56_2_1_U22", "Parent" : "5"},
	{"ID" : "21", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.sdiv_37ns_6ns_37_41_1_U23", "Parent" : "5"},
	{"ID" : "22", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_17ns_48_2_1_U24", "Parent" : "5"},
	{"ID" : "23", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_53s_56ns_108_5_1_U25", "Parent" : "5"},
	{"ID" : "24", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_49s_32ns_81_5_1_U26", "Parent" : "5"},
	{"ID" : "25", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32ns_9ns_40_2_1_U27", "Parent" : "5"},
	{"ID" : "26", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32ns_14ns_45_2_1_U28", "Parent" : "5"},
	{"ID" : "27", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_21ns_53_2_1_U29", "Parent" : "5"},
	{"ID" : "28", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_25ns_56_2_1_U30", "Parent" : "5"},
	{"ID" : "29", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_17ns_48_2_1_U31", "Parent" : "5"},
	{"ID" : "30", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.udiv_53ns_54s_32_57_1_U32", "Parent" : "5"},
	{"ID" : "31", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_13s_44_2_1_U33", "Parent" : "5"},
	{"ID" : "32", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_48s_28s_72_5_1_U34", "Parent" : "5"},
	{"ID" : "33", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_32s_56_2_1_U35", "Parent" : "5"},
	{"ID" : "34", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_28s_32s_56_2_1_U36", "Parent" : "5"},
	{"ID" : "35", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.udiv_32ns_5ns_32_36_1_U37", "Parent" : "5"},
	{"ID" : "36", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_32s_60_2_1_U38", "Parent" : "5"},
	{"ID" : "37", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_32s_64_2_1_U39", "Parent" : "5"},
	{"ID" : "38", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_33s_8ns_41_2_1_U40", "Parent" : "5"},
	{"ID" : "39", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.udiv_53ns_54s_32_57_1_U41", "Parent" : "5"},
	{"ID" : "40", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_16s_47_2_1_U42", "Parent" : "5"},
	{"ID" : "41", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_17ns_48_2_1_U43", "Parent" : "5"},
	{"ID" : "42", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_48s_27ns_72_5_1_U44", "Parent" : "5"},
	{"ID" : "43", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_31s_32s_56_2_1_U45", "Parent" : "5"},
	{"ID" : "44", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.sdiv_37ns_6ns_37_41_1_U46", "Parent" : "5"},
	{"ID" : "45", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_17ns_48_2_1_U47", "Parent" : "5"},
	{"ID" : "46", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_53s_56ns_108_5_1_U48", "Parent" : "5"},
	{"ID" : "47", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_49s_32ns_81_5_1_U49", "Parent" : "5"},
	{"ID" : "48", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32ns_9ns_40_2_1_U50", "Parent" : "5"},
	{"ID" : "49", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32ns_14ns_45_2_1_U51", "Parent" : "5"},
	{"ID" : "50", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_17ns_48_2_1_U52", "Parent" : "5"},
	{"ID" : "51", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_21ns_53_2_1_U53", "Parent" : "5"},
	{"ID" : "52", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_25ns_56_2_1_U54", "Parent" : "5"},
	{"ID" : "53", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.udiv_53ns_54s_32_57_1_U55", "Parent" : "5"},
	{"ID" : "54", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_13s_44_2_1_U56", "Parent" : "5"},
	{"ID" : "55", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_48s_28s_72_5_1_U57", "Parent" : "5"},
	{"ID" : "56", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_32s_56_2_1_U58", "Parent" : "5"},
	{"ID" : "57", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_28s_32s_56_2_1_U59", "Parent" : "5"},
	{"ID" : "58", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_32s_60_2_1_U60", "Parent" : "5"},
	{"ID" : "59", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_32s_63_2_1_U61", "Parent" : "5"},
	{"ID" : "60", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.udiv_53ns_54s_32_57_1_U62", "Parent" : "5"},
	{"ID" : "61", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_16s_47_2_1_U63", "Parent" : "5"},
	{"ID" : "62", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_17ns_48_2_1_U64", "Parent" : "5"},
	{"ID" : "63", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_48s_27ns_72_5_1_U65", "Parent" : "5"},
	{"ID" : "64", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_31s_32s_56_2_1_U66", "Parent" : "5"},
	{"ID" : "65", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_17ns_48_2_1_U67", "Parent" : "5"},
	{"ID" : "66", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_53s_56ns_108_5_1_U68", "Parent" : "5"},
	{"ID" : "67", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_17ns_48_2_1_U69", "Parent" : "5"},
	{"ID" : "68", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_21ns_53_2_1_U70", "Parent" : "5"},
	{"ID" : "69", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_25ns_56_2_1_U71", "Parent" : "5"},
	{"ID" : "70", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.udiv_53ns_54s_32_57_1_U72", "Parent" : "5"},
	{"ID" : "71", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_13s_44_2_1_U73", "Parent" : "5"},
	{"ID" : "72", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_48s_28s_72_5_1_U74", "Parent" : "5"},
	{"ID" : "73", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_32s_56_2_1_U75", "Parent" : "5"},
	{"ID" : "74", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_28s_32s_56_2_1_U76", "Parent" : "5"},
	{"ID" : "75", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_32s_60_2_1_U77", "Parent" : "5"},
	{"ID" : "76", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.udiv_53ns_54s_32_57_1_U78", "Parent" : "5"},
	{"ID" : "77", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_16s_47_2_1_U79", "Parent" : "5"},
	{"ID" : "78", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_17ns_48_2_1_U80", "Parent" : "5"},
	{"ID" : "79", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_48s_27ns_72_5_1_U81", "Parent" : "5"},
	{"ID" : "80", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_31s_32s_56_2_1_U82", "Parent" : "5"},
	{"ID" : "81", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_17ns_48_2_1_U83", "Parent" : "5"},
	{"ID" : "82", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_53s_56ns_108_5_1_U84", "Parent" : "5"},
	{"ID" : "83", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_17ns_48_2_1_U85", "Parent" : "5"},
	{"ID" : "84", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_21ns_53_2_1_U86", "Parent" : "5"},
	{"ID" : "85", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_25ns_56_2_1_U87", "Parent" : "5"},
	{"ID" : "86", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.udiv_53ns_54s_32_57_1_U88", "Parent" : "5"},
	{"ID" : "87", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_13s_44_2_1_U89", "Parent" : "5"},
	{"ID" : "88", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_48s_28s_72_5_1_U90", "Parent" : "5"},
	{"ID" : "89", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_32s_56_2_1_U91", "Parent" : "5"},
	{"ID" : "90", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_28s_32s_56_2_1_U92", "Parent" : "5"},
	{"ID" : "91", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_32s_60_2_1_U93", "Parent" : "5"},
	{"ID" : "92", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.udiv_53ns_54s_32_57_1_U94", "Parent" : "5"},
	{"ID" : "93", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_16s_47_2_1_U95", "Parent" : "5"},
	{"ID" : "94", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_17ns_48_2_1_U96", "Parent" : "5"},
	{"ID" : "95", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_48s_27ns_72_5_1_U97", "Parent" : "5"},
	{"ID" : "96", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_31s_32s_56_2_1_U98", "Parent" : "5"},
	{"ID" : "97", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_17ns_48_2_1_U99", "Parent" : "5"},
	{"ID" : "98", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_53s_56ns_108_5_1_U100", "Parent" : "5"},
	{"ID" : "99", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_21ns_53_2_1_U101", "Parent" : "5"},
	{"ID" : "100", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_25ns_56_2_1_U102", "Parent" : "5"},
	{"ID" : "101", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_17ns_48_2_1_U103", "Parent" : "5"},
	{"ID" : "102", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.udiv_53ns_54s_32_57_1_U104", "Parent" : "5"},
	{"ID" : "103", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_13s_44_2_1_U105", "Parent" : "5"},
	{"ID" : "104", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_48s_28s_72_5_1_U106", "Parent" : "5"},
	{"ID" : "105", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_32s_56_2_1_U107", "Parent" : "5"},
	{"ID" : "106", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_28s_32s_56_2_1_U108", "Parent" : "5"},
	{"ID" : "107", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_32s_32s_60_2_1_U109", "Parent" : "5"},
	{"ID" : "108", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_mul_22s_5ns_27_4_1_U110", "Parent" : "5"},
	{"ID" : "109", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_mul_22s_5ns_27_4_1_U111", "Parent" : "5"},
	{"ID" : "110", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_mul_22s_5ns_27_4_1_U112", "Parent" : "5"},
	{"ID" : "111", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_mul_22s_5ns_27_4_1_U113", "Parent" : "5"},
	{"ID" : "112", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_costFunction_fu_136.mul_mul_22s_5ns_27_4_1_U114", "Parent" : "5"},
	{"ID" : "113", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_MADS_Pipeline_VITIS_LOOP_29_3_fu_152", "Parent" : "3", "Child" : ["114"],
		"CDFG" : "MADS_Pipeline_VITIS_LOOP_29_3",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "3", "EstimateLatencyMax" : "4",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"Port" : [
			{"Name" : "meshIdx_V_1_061", "Type" : "None", "Direction" : "I"},
			{"Name" : "meshIdx_V_0_060", "Type" : "None", "Direction" : "I"},
			{"Name" : "frameIdx_V_1_2", "Type" : "None", "Direction" : "I"},
			{"Name" : "frameIdx_V_0_2", "Type" : "None", "Direction" : "I"},
			{"Name" : "meshIdx_V_1_1_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "meshIdx_V_0_1_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_29_3", "PipelineType" : "NotSupport"}]},
	{"ID" : "114", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_MADS_Pipeline_VITIS_LOOP_29_3_fu_152.flow_control_loop_pipe_sequential_init_U", "Parent" : "113"},
	{"ID" : "115", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_generatePollMatrix_fu_162", "Parent" : "3", "Child" : ["116", "117", "121", "122", "123"],
		"CDFG" : "generatePollMatrix",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "133", "EstimateLatencyMax" : "133",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"Port" : [
			{"Name" : "p_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read1", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read2", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read3", "Type" : "None", "Direction" : "I"},
			{"Name" : "pollMatrix", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "optimum_V_0", "Type" : "None", "Direction" : "I"},
			{"Name" : "optimum_V_1", "Type" : "None", "Direction" : "I"},
			{"Name" : "R1_V", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "R2_V", "Type" : "OVld", "Direction" : "IO"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_18_1", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "15", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state3"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_27_1", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "15", "FirstState" : "ap_ST_fsm_state7", "LastState" : ["ap_ST_fsm_state7"], "QuitState" : ["ap_ST_fsm_state7"], "PreState" : ["ap_ST_fsm_state6"], "PostState" : ["ap_ST_fsm_state8"], "OneDepthLoop" : "1", "OneStateBlock": "ap_ST_fsm_state7_blk"}},
			{"Name" : "VITIS_LOOP_38_3", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "15", "FirstState" : "ap_ST_fsm_state10", "LastState" : ["ap_ST_fsm_state15"], "QuitState" : ["ap_ST_fsm_state10"], "PreState" : ["ap_ST_fsm_state9"], "PostState" : ["ap_ST_fsm_state9"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_37_2", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "15", "FirstState" : "ap_ST_fsm_state9", "LastState" : ["ap_ST_fsm_state10"], "QuitState" : ["ap_ST_fsm_state9"], "PreState" : ["ap_ST_fsm_state8"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "116", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_generatePollMatrix_fu_162.directions_U", "Parent" : "115"},
	{"ID" : "117", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_generatePollMatrix_fu_162.grp_generatePollDirections_fu_177", "Parent" : "115", "Child" : ["118", "119", "120"],
		"CDFG" : "generatePollDirections",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "68", "EstimateLatencyMax" : "68",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"Port" : [
			{"Name" : "p_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read1", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read2", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read3", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read4", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_read5", "Type" : "None", "Direction" : "I"},
			{"Name" : "directions", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_19_1", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "18", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state3"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_51_2", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "18", "FirstState" : "ap_ST_fsm_state5", "LastState" : ["ap_ST_fsm_state9"], "QuitState" : ["ap_ST_fsm_state5"], "PreState" : ["ap_ST_fsm_state4"], "PostState" : ["ap_ST_fsm_state4"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_50_1", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "18", "FirstState" : "ap_ST_fsm_state4", "LastState" : ["ap_ST_fsm_state5"], "QuitState" : ["ap_ST_fsm_state4"], "PreState" : ["ap_ST_fsm_state2"], "PostState" : ["ap_ST_fsm_state10"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_30_3", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "18", "FirstState" : "ap_ST_fsm_state11", "LastState" : ["ap_ST_fsm_state16"], "QuitState" : ["ap_ST_fsm_state11"], "PreState" : ["ap_ST_fsm_state10"], "PostState" : ["ap_ST_fsm_state10"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_29_2", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "18", "FirstState" : "ap_ST_fsm_state10", "LastState" : ["ap_ST_fsm_state11"], "QuitState" : ["ap_ST_fsm_state10"], "PreState" : ["ap_ST_fsm_state4"], "PostState" : ["ap_ST_fsm_state17"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_40_5", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "18", "FirstState" : "ap_ST_fsm_state18", "LastState" : ["ap_ST_fsm_state18"], "QuitState" : ["ap_ST_fsm_state18"], "PreState" : ["ap_ST_fsm_state17"], "PostState" : ["ap_ST_fsm_state17"], "OneDepthLoop" : "1", "OneStateBlock": "ap_ST_fsm_state18_blk"}},
			{"Name" : "VITIS_LOOP_39_4", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "18", "FirstState" : "ap_ST_fsm_state17", "LastState" : ["ap_ST_fsm_state18"], "QuitState" : ["ap_ST_fsm_state17"], "PreState" : ["ap_ST_fsm_state10"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "118", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_generatePollMatrix_fu_162.grp_generatePollDirections_fu_177.grp_round_fixed_54_15_s_fu_270", "Parent" : "117",
		"CDFG" : "round_fixed_54_15_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "0", "ap_start" : "0", "ap_ready" : "0", "ap_done" : "0", "ap_continue" : "0", "ap_idle" : "0", "real_start" : "0",
		"Pipeline" : "Aligned", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "1", "EstimateLatencyMin" : "1", "EstimateLatencyMax" : "1",
		"Combinational" : "0",
		"Datapath" : "1",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"Port" : [
			{"Name" : "x", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "119", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_generatePollMatrix_fu_162.grp_generatePollDirections_fu_177.mul_36ns_16s_51_2_1_U152", "Parent" : "117"},
	{"ID" : "120", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_generatePollMatrix_fu_162.grp_generatePollDirections_fu_177.mul_mul_20s_18s_33_4_1_U153", "Parent" : "117"},
	{"ID" : "121", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_generatePollMatrix_fu_162.mul_mul_20s_5ns_20_4_1_U163", "Parent" : "115"},
	{"ID" : "122", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_generatePollMatrix_fu_162.mul_mul_20s_5ns_20_4_1_U164", "Parent" : "115"},
	{"ID" : "123", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_generatePollMatrix_fu_162.mul_mul_25s_12s_25_4_1_U165", "Parent" : "115"},
	{"ID" : "124", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_MADS_fu_143.grp_MADS_Pipeline_VITIS_LOOP_17_1_fu_179", "Parent" : "3",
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
				"LoopDec" : {"FSMBitwidth" : "7", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state7"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "125", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mul_32s_17ns_48_2_1_U197", "Parent" : "0"},
	{"ID" : "126", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mul_53s_56ns_108_5_1_U198", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	MPCwithMADS {
		x_0 {Type I LastRead 0 FirstWrite -1}
		x_1 {Type I LastRead 9 FirstWrite -1}
		lastD {Type I LastRead 9 FirstWrite -1}
		par {Type I LastRead 2 FirstWrite -1}
		ref {Type I LastRead 9 FirstWrite -1}
		uOpt {Type O LastRead -1 FirstWrite 14}
		firstCall {Type IO LastRead -1 FirstWrite -1}
		optimum_V_0 {Type IO LastRead -1 FirstWrite -1}
		optimum_V_1 {Type IO LastRead -1 FirstWrite -1}
		R1_V {Type IO LastRead -1 FirstWrite -1}
		R2_V {Type IO LastRead -1 FirstWrite -1}
		success {Type IO LastRead -1 FirstWrite -1}}
	MPCwithMADS_Pipeline_VITIS_LOOP_39_2 {
		optimum_V_0 {Type O LastRead -1 FirstWrite 0}
		optimum_V_1 {Type O LastRead -1 FirstWrite 0}}
	MADS {
		p_read {Type I LastRead 0 FirstWrite -1}
		p_read1 {Type I LastRead 0 FirstWrite -1}
		lastD {Type I LastRead 0 FirstWrite -1}
		par_vIn {Type I LastRead 0 FirstWrite -1}
		p_read2 {Type I LastRead 0 FirstWrite -1}
		optimum_V_0 {Type IO LastRead 0 FirstWrite -1}
		optimum_V_1 {Type IO LastRead 0 FirstWrite -1}
		R1_V {Type IO LastRead -1 FirstWrite -1}
		R2_V {Type IO LastRead -1 FirstWrite -1}
		success {Type IO LastRead -1 FirstWrite -1}}
	costFunction {
		p_read2 {Type I LastRead 0 FirstWrite -1}
		p_read7 {Type I LastRead 39 FirstWrite -1}
		p_read8 {Type I LastRead 39 FirstWrite -1}
		p_read13 {Type I LastRead 39 FirstWrite -1}
		lastD {Type I LastRead 39 FirstWrite -1}
		par_vIn {Type I LastRead 35 FirstWrite -1}
		p_read24 {Type I LastRead 39 FirstWrite -1}}
	varL {
		i {Type I LastRead 0 FirstWrite -1}}
	generic_atan_32_8_s {
		in_r {Type I LastRead 0 FirstWrite -1}}
	MADS_Pipeline_VITIS_LOOP_29_3 {
		meshIdx_V_1_061 {Type I LastRead 0 FirstWrite -1}
		meshIdx_V_0_060 {Type I LastRead 0 FirstWrite -1}
		frameIdx_V_1_2 {Type I LastRead 0 FirstWrite -1}
		frameIdx_V_0_2 {Type I LastRead 0 FirstWrite -1}
		meshIdx_V_1_1_out {Type O LastRead -1 FirstWrite 0}
		meshIdx_V_0_1_out {Type O LastRead -1 FirstWrite 0}}
	generatePollMatrix {
		p_read {Type I LastRead 0 FirstWrite -1}
		p_read1 {Type I LastRead 0 FirstWrite -1}
		p_read2 {Type I LastRead 0 FirstWrite -1}
		p_read3 {Type I LastRead 0 FirstWrite -1}
		pollMatrix {Type O LastRead -1 FirstWrite 13}
		optimum_V_0 {Type I LastRead 0 FirstWrite -1}
		optimum_V_1 {Type I LastRead 0 FirstWrite -1}
		R1_V {Type IO LastRead -1 FirstWrite -1}
		R2_V {Type IO LastRead -1 FirstWrite -1}}
	generatePollDirections {
		p_read {Type I LastRead 0 FirstWrite -1}
		p_read1 {Type I LastRead 0 FirstWrite -1}
		p_read2 {Type I LastRead 0 FirstWrite -1}
		p_read3 {Type I LastRead 0 FirstWrite -1}
		p_read4 {Type I LastRead 0 FirstWrite -1}
		p_read5 {Type I LastRead 0 FirstWrite -1}
		directions {Type O LastRead -1 FirstWrite 5}}
	round_fixed_54_15_s {
		x {Type I LastRead 0 FirstWrite -1}}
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
	{"Name" : "Latency", "Min" : "11043", "Max" : "2077172"}
	, {"Name" : "Interval", "Min" : "11044", "Max" : "2077173"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	x_0 { ap_none {  { x_0 in_data 0 32 } } }
	x_1 { ap_none {  { x_1 in_data 0 32 } } }
	lastD { ap_none {  { lastD in_data 0 32 } } }
	par { ap_none {  { par in_data 0 64 } } }
	ref { ap_none {  { ref in_data 0 32 } } }
	uOpt { ap_vld {  { uOpt out_data 1 32 }  { uOpt_ap_vld out_vld 1 1 } } }
}

set busDeadlockParameterList { 
}

# RTL port scheduling information:
set fifoSchedulingInfoList { 
}

# RTL bus port read request latency information:
set busReadReqLatencyList { 
}

# RTL bus port write response latency information:
set busWriteResLatencyList { 
}

# RTL array port load latency information:
set memoryLoadLatencyList { 
}
