set ModuleHierarchy {[{
"Name" : "softmax", "RefName" : "softmax","ID" : "0","Type" : "dataflow",
"SubInsts" : [
	{"Name" : "entry_proc_U0", "RefName" : "entry_proc","ID" : "1","Type" : "sequential"},
	{"Name" : "load_input_U0", "RefName" : "load_input","ID" : "2","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "VITIS_LOOP_8_1","RefName" : "VITIS_LOOP_8_1","ID" : "3","Type" : "pipeline"},]},
	{"Name" : "compute_stats_U0", "RefName" : "compute_stats","ID" : "4","Type" : "sequential",
		"SubInsts" : [
		{"Name" : "grp_compute_stats_Pipeline_VITIS_LOOP_19_1_fu_2342", "RefName" : "compute_stats_Pipeline_VITIS_LOOP_19_1","ID" : "5","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_19_1","RefName" : "VITIS_LOOP_19_1","ID" : "6","Type" : "pipeline"},]},]},
	{"Name" : "normalize_and_store_U0", "RefName" : "normalize_and_store","ID" : "7","Type" : "sequential",
		"SubInsts" : [
		{"Name" : "grp_normalize_and_store_Pipeline_VITIS_LOOP_32_1_fu_1114", "RefName" : "normalize_and_store_Pipeline_VITIS_LOOP_32_1","ID" : "8","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_32_1","RefName" : "VITIS_LOOP_32_1","ID" : "9","Type" : "pipeline"},]},]},]
}]}