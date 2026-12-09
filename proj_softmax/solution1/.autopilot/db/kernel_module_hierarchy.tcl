set ModuleHierarchy {[{
"Name" : "layernorm", "RefName" : "layernorm","ID" : "0","Type" : "sequential",
"SubInsts" : [
	{"Name" : "grp_layernorm_Pipeline_SUM_LOOP_fu_50", "RefName" : "layernorm_Pipeline_SUM_LOOP","ID" : "1","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "SUM_LOOP","RefName" : "SUM_LOOP","ID" : "2","Type" : "pipeline"},]},
	{"Name" : "grp_layernorm_Pipeline_VARIANCE_LOOP_fu_57", "RefName" : "layernorm_Pipeline_VARIANCE_LOOP","ID" : "3","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "VARIANCE_LOOP","RefName" : "VARIANCE_LOOP","ID" : "4","Type" : "pipeline"},]},
	{"Name" : "grp_layernorm_Pipeline_NORMALIZE_LOOP_fu_65", "RefName" : "layernorm_Pipeline_NORMALIZE_LOOP","ID" : "5","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "NORMALIZE_LOOP","RefName" : "NORMALIZE_LOOP","ID" : "6","Type" : "pipeline"},]},]
}]}