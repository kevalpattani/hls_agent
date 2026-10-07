set moduleName normalize_and_store_Pipeline_VITIS_LOOP_32_1
set isTopModule 0
set isCombinational 0
set isDatapathOnly 0
set isPipelined 1
set isPipelined_legacy 1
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
set cdfgNum 8
set C_modelName {normalize_and_store_Pipeline_VITIS_LOOP_32_1}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ gmem0 int 512 regular {axi_master 1}  }
	{ sext_ln32 int 58 regular  }
	{ local_in_0_load float 32 regular  }
	{ local_in_1_load float 32 regular  }
	{ local_in_2_load float 32 regular  }
	{ local_in_3_load float 32 regular  }
	{ local_in_4_load float 32 regular  }
	{ local_in_5_load float 32 regular  }
	{ local_in_6_load float 32 regular  }
	{ local_in_7_load float 32 regular  }
	{ local_in_8_load float 32 regular  }
	{ local_in_9_load float 32 regular  }
	{ local_in_10_load float 32 regular  }
	{ local_in_11_load float 32 regular  }
	{ local_in_12_load float 32 regular  }
	{ local_in_13_load float 32 regular  }
	{ local_in_14_load float 32 regular  }
	{ local_in_15_load float 32 regular  }
	{ local_in_16_load float 32 regular  }
	{ local_in_17_load float 32 regular  }
	{ local_in_18_load float 32 regular  }
	{ local_in_19_load float 32 regular  }
	{ local_in_20_load float 32 regular  }
	{ local_in_21_load float 32 regular  }
	{ local_in_22_load float 32 regular  }
	{ local_in_23_load float 32 regular  }
	{ local_in_24_load float 32 regular  }
	{ local_in_25_load float 32 regular  }
	{ local_in_26_load float 32 regular  }
	{ local_in_27_load float 32 regular  }
	{ local_in_28_load float 32 regular  }
	{ local_in_29_load float 32 regular  }
	{ local_in_30_load float 32 regular  }
	{ local_in_31_load float 32 regular  }
	{ local_in_32_load float 32 regular  }
	{ local_in_33_load float 32 regular  }
	{ local_in_34_load float 32 regular  }
	{ local_in_35_load float 32 regular  }
	{ local_in_36_load float 32 regular  }
	{ local_in_37_load float 32 regular  }
	{ local_in_38_load float 32 regular  }
	{ local_in_39_load float 32 regular  }
	{ local_in_40_load float 32 regular  }
	{ local_in_41_load float 32 regular  }
	{ local_in_42_load float 32 regular  }
	{ local_in_43_load float 32 regular  }
	{ local_in_44_load float 32 regular  }
	{ local_in_45_load float 32 regular  }
	{ local_in_46_load float 32 regular  }
	{ local_in_47_load float 32 regular  }
	{ local_in_48_load float 32 regular  }
	{ local_in_49_load float 32 regular  }
	{ local_in_50_load float 32 regular  }
	{ local_in_51_load float 32 regular  }
	{ local_in_52_load float 32 regular  }
	{ local_in_53_load float 32 regular  }
	{ local_in_54_load float 32 regular  }
	{ local_in_55_load float 32 regular  }
	{ local_in_56_load float 32 regular  }
	{ local_in_57_load float 32 regular  }
	{ local_in_58_load float 32 regular  }
	{ local_in_59_load float 32 regular  }
	{ local_in_60_load float 32 regular  }
	{ local_in_61_load float 32 regular  }
	{ local_in_62_load float 32 regular  }
	{ local_in_63_load float 32 regular  }
	{ local_in_64_load float 32 regular  }
	{ local_in_65_load float 32 regular  }
	{ local_in_66_load float 32 regular  }
	{ local_in_67_load float 32 regular  }
	{ local_in_68_load float 32 regular  }
	{ local_in_69_load float 32 regular  }
	{ local_in_70_load float 32 regular  }
	{ local_in_71_load float 32 regular  }
	{ local_in_72_load float 32 regular  }
	{ local_in_73_load float 32 regular  }
	{ local_in_74_load float 32 regular  }
	{ local_in_75_load float 32 regular  }
	{ local_in_76_load float 32 regular  }
	{ local_in_77_load float 32 regular  }
	{ local_in_78_load float 32 regular  }
	{ local_in_79_load float 32 regular  }
	{ local_in_80_load float 32 regular  }
	{ local_in_81_load float 32 regular  }
	{ local_in_82_load float 32 regular  }
	{ local_in_83_load float 32 regular  }
	{ local_in_84_load float 32 regular  }
	{ local_in_85_load float 32 regular  }
	{ local_in_86_load float 32 regular  }
	{ local_in_87_load float 32 regular  }
	{ local_in_88_load float 32 regular  }
	{ local_in_89_load float 32 regular  }
	{ local_in_90_load float 32 regular  }
	{ local_in_91_load float 32 regular  }
	{ local_in_92_load float 32 regular  }
	{ local_in_93_load float 32 regular  }
	{ local_in_94_load float 32 regular  }
	{ local_in_95_load float 32 regular  }
	{ local_in_96_load float 32 regular  }
	{ local_in_97_load float 32 regular  }
	{ local_in_98_load float 32 regular  }
	{ local_in_99_load float 32 regular  }
	{ local_in_100_load float 32 regular  }
	{ local_in_101_load float 32 regular  }
	{ local_in_102_load float 32 regular  }
	{ local_in_103_load float 32 regular  }
	{ local_in_104_load float 32 regular  }
	{ local_in_105_load float 32 regular  }
	{ local_in_106_load float 32 regular  }
	{ local_in_107_load float 32 regular  }
	{ local_in_108_load float 32 regular  }
	{ local_in_109_load float 32 regular  }
	{ local_in_110_load float 32 regular  }
	{ local_in_111_load float 32 regular  }
	{ local_in_112_load float 32 regular  }
	{ local_in_113_load float 32 regular  }
	{ local_in_114_load float 32 regular  }
	{ local_in_115_load float 32 regular  }
	{ local_in_116_load float 32 regular  }
	{ local_in_117_load float 32 regular  }
	{ local_in_118_load float 32 regular  }
	{ local_in_119_load float 32 regular  }
	{ local_in_120_load float 32 regular  }
	{ local_in_121_load float 32 regular  }
	{ local_in_122_load float 32 regular  }
	{ local_in_123_load float 32 regular  }
	{ local_in_124_load float 32 regular  }
	{ local_in_125_load float 32 regular  }
	{ local_in_126_load float 32 regular  }
	{ local_in_127_load float 32 regular  }
	{ p_read float 32 regular  }
	{ inv_std float 32 regular  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "gmem0", "interface" : "axi_master", "bitwidth" : 512, "direction" : "WRITEONLY", "bitSlice":[ {"cElement": [{"cName": "in_r","offset": { "type": "dynamic","port_name": "in_r","bundle": "control"},"direction": "READONLY"},{"cName": "out_r","offset": { "type": "dynamic","port_name": "out_r","bundle": "control"},"direction": "WRITEONLY"}]}]} , 
 	{ "Name" : "sext_ln32", "interface" : "wire", "bitwidth" : 58, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_0_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_1_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_2_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_3_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_4_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_5_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_6_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_7_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_8_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_9_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_10_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_11_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_12_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_13_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_14_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_15_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_16_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_17_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_18_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_19_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_20_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_21_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_22_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_23_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_24_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_25_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_26_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_27_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_28_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_29_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_30_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_31_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_32_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_33_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_34_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_35_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_36_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_37_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_38_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_39_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_40_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_41_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_42_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_43_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_44_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_45_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_46_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_47_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_48_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_49_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_50_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_51_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_52_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_53_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_54_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_55_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_56_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_57_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_58_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_59_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_60_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_61_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_62_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_63_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_64_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_65_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_66_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_67_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_68_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_69_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_70_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_71_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_72_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_73_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_74_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_75_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_76_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_77_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_78_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_79_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_80_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_81_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_82_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_83_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_84_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_85_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_86_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_87_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_88_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_89_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_90_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_91_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_92_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_93_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_94_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_95_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_96_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_97_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_98_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_99_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_100_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_101_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_102_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_103_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_104_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_105_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_106_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_107_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_108_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_109_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_110_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_111_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_112_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_113_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_114_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_115_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_116_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_117_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_118_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_119_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_120_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_121_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_122_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_123_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_124_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_125_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_126_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "local_in_127_load", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "p_read", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "inv_std", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} ]}
# RTL Port declarations: 
set portNum 183
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ m_axi_gmem0_0_AWVALID sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem0_0_AWREADY sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem0_0_AWADDR sc_out sc_lv 64 signal 0 } 
	{ m_axi_gmem0_0_AWID sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem0_0_AWLEN sc_out sc_lv 32 signal 0 } 
	{ m_axi_gmem0_0_AWSIZE sc_out sc_lv 3 signal 0 } 
	{ m_axi_gmem0_0_AWBURST sc_out sc_lv 2 signal 0 } 
	{ m_axi_gmem0_0_AWLOCK sc_out sc_lv 2 signal 0 } 
	{ m_axi_gmem0_0_AWCACHE sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem0_0_AWPROT sc_out sc_lv 3 signal 0 } 
	{ m_axi_gmem0_0_AWQOS sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem0_0_AWREGION sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem0_0_AWUSER sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem0_0_WVALID sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem0_0_WREADY sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem0_0_WDATA sc_out sc_lv 512 signal 0 } 
	{ m_axi_gmem0_0_WSTRB sc_out sc_lv 64 signal 0 } 
	{ m_axi_gmem0_0_WLAST sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem0_0_WID sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem0_0_WUSER sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem0_0_ARVALID sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem0_0_ARREADY sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem0_0_ARADDR sc_out sc_lv 64 signal 0 } 
	{ m_axi_gmem0_0_ARID sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem0_0_ARLEN sc_out sc_lv 32 signal 0 } 
	{ m_axi_gmem0_0_ARSIZE sc_out sc_lv 3 signal 0 } 
	{ m_axi_gmem0_0_ARBURST sc_out sc_lv 2 signal 0 } 
	{ m_axi_gmem0_0_ARLOCK sc_out sc_lv 2 signal 0 } 
	{ m_axi_gmem0_0_ARCACHE sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem0_0_ARPROT sc_out sc_lv 3 signal 0 } 
	{ m_axi_gmem0_0_ARQOS sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem0_0_ARREGION sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem0_0_ARUSER sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem0_0_RVALID sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem0_0_RREADY sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem0_0_RDATA sc_in sc_lv 512 signal 0 } 
	{ m_axi_gmem0_0_RLAST sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem0_0_RID sc_in sc_lv 1 signal 0 } 
	{ m_axi_gmem0_0_RFIFONUM sc_in sc_lv 9 signal 0 } 
	{ m_axi_gmem0_0_RUSER sc_in sc_lv 1 signal 0 } 
	{ m_axi_gmem0_0_RRESP sc_in sc_lv 2 signal 0 } 
	{ m_axi_gmem0_0_BVALID sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem0_0_BREADY sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem0_0_BRESP sc_in sc_lv 2 signal 0 } 
	{ m_axi_gmem0_0_BID sc_in sc_lv 1 signal 0 } 
	{ m_axi_gmem0_0_BUSER sc_in sc_lv 1 signal 0 } 
	{ sext_ln32 sc_in sc_lv 58 signal 1 } 
	{ local_in_0_load sc_in sc_lv 32 signal 2 } 
	{ local_in_1_load sc_in sc_lv 32 signal 3 } 
	{ local_in_2_load sc_in sc_lv 32 signal 4 } 
	{ local_in_3_load sc_in sc_lv 32 signal 5 } 
	{ local_in_4_load sc_in sc_lv 32 signal 6 } 
	{ local_in_5_load sc_in sc_lv 32 signal 7 } 
	{ local_in_6_load sc_in sc_lv 32 signal 8 } 
	{ local_in_7_load sc_in sc_lv 32 signal 9 } 
	{ local_in_8_load sc_in sc_lv 32 signal 10 } 
	{ local_in_9_load sc_in sc_lv 32 signal 11 } 
	{ local_in_10_load sc_in sc_lv 32 signal 12 } 
	{ local_in_11_load sc_in sc_lv 32 signal 13 } 
	{ local_in_12_load sc_in sc_lv 32 signal 14 } 
	{ local_in_13_load sc_in sc_lv 32 signal 15 } 
	{ local_in_14_load sc_in sc_lv 32 signal 16 } 
	{ local_in_15_load sc_in sc_lv 32 signal 17 } 
	{ local_in_16_load sc_in sc_lv 32 signal 18 } 
	{ local_in_17_load sc_in sc_lv 32 signal 19 } 
	{ local_in_18_load sc_in sc_lv 32 signal 20 } 
	{ local_in_19_load sc_in sc_lv 32 signal 21 } 
	{ local_in_20_load sc_in sc_lv 32 signal 22 } 
	{ local_in_21_load sc_in sc_lv 32 signal 23 } 
	{ local_in_22_load sc_in sc_lv 32 signal 24 } 
	{ local_in_23_load sc_in sc_lv 32 signal 25 } 
	{ local_in_24_load sc_in sc_lv 32 signal 26 } 
	{ local_in_25_load sc_in sc_lv 32 signal 27 } 
	{ local_in_26_load sc_in sc_lv 32 signal 28 } 
	{ local_in_27_load sc_in sc_lv 32 signal 29 } 
	{ local_in_28_load sc_in sc_lv 32 signal 30 } 
	{ local_in_29_load sc_in sc_lv 32 signal 31 } 
	{ local_in_30_load sc_in sc_lv 32 signal 32 } 
	{ local_in_31_load sc_in sc_lv 32 signal 33 } 
	{ local_in_32_load sc_in sc_lv 32 signal 34 } 
	{ local_in_33_load sc_in sc_lv 32 signal 35 } 
	{ local_in_34_load sc_in sc_lv 32 signal 36 } 
	{ local_in_35_load sc_in sc_lv 32 signal 37 } 
	{ local_in_36_load sc_in sc_lv 32 signal 38 } 
	{ local_in_37_load sc_in sc_lv 32 signal 39 } 
	{ local_in_38_load sc_in sc_lv 32 signal 40 } 
	{ local_in_39_load sc_in sc_lv 32 signal 41 } 
	{ local_in_40_load sc_in sc_lv 32 signal 42 } 
	{ local_in_41_load sc_in sc_lv 32 signal 43 } 
	{ local_in_42_load sc_in sc_lv 32 signal 44 } 
	{ local_in_43_load sc_in sc_lv 32 signal 45 } 
	{ local_in_44_load sc_in sc_lv 32 signal 46 } 
	{ local_in_45_load sc_in sc_lv 32 signal 47 } 
	{ local_in_46_load sc_in sc_lv 32 signal 48 } 
	{ local_in_47_load sc_in sc_lv 32 signal 49 } 
	{ local_in_48_load sc_in sc_lv 32 signal 50 } 
	{ local_in_49_load sc_in sc_lv 32 signal 51 } 
	{ local_in_50_load sc_in sc_lv 32 signal 52 } 
	{ local_in_51_load sc_in sc_lv 32 signal 53 } 
	{ local_in_52_load sc_in sc_lv 32 signal 54 } 
	{ local_in_53_load sc_in sc_lv 32 signal 55 } 
	{ local_in_54_load sc_in sc_lv 32 signal 56 } 
	{ local_in_55_load sc_in sc_lv 32 signal 57 } 
	{ local_in_56_load sc_in sc_lv 32 signal 58 } 
	{ local_in_57_load sc_in sc_lv 32 signal 59 } 
	{ local_in_58_load sc_in sc_lv 32 signal 60 } 
	{ local_in_59_load sc_in sc_lv 32 signal 61 } 
	{ local_in_60_load sc_in sc_lv 32 signal 62 } 
	{ local_in_61_load sc_in sc_lv 32 signal 63 } 
	{ local_in_62_load sc_in sc_lv 32 signal 64 } 
	{ local_in_63_load sc_in sc_lv 32 signal 65 } 
	{ local_in_64_load sc_in sc_lv 32 signal 66 } 
	{ local_in_65_load sc_in sc_lv 32 signal 67 } 
	{ local_in_66_load sc_in sc_lv 32 signal 68 } 
	{ local_in_67_load sc_in sc_lv 32 signal 69 } 
	{ local_in_68_load sc_in sc_lv 32 signal 70 } 
	{ local_in_69_load sc_in sc_lv 32 signal 71 } 
	{ local_in_70_load sc_in sc_lv 32 signal 72 } 
	{ local_in_71_load sc_in sc_lv 32 signal 73 } 
	{ local_in_72_load sc_in sc_lv 32 signal 74 } 
	{ local_in_73_load sc_in sc_lv 32 signal 75 } 
	{ local_in_74_load sc_in sc_lv 32 signal 76 } 
	{ local_in_75_load sc_in sc_lv 32 signal 77 } 
	{ local_in_76_load sc_in sc_lv 32 signal 78 } 
	{ local_in_77_load sc_in sc_lv 32 signal 79 } 
	{ local_in_78_load sc_in sc_lv 32 signal 80 } 
	{ local_in_79_load sc_in sc_lv 32 signal 81 } 
	{ local_in_80_load sc_in sc_lv 32 signal 82 } 
	{ local_in_81_load sc_in sc_lv 32 signal 83 } 
	{ local_in_82_load sc_in sc_lv 32 signal 84 } 
	{ local_in_83_load sc_in sc_lv 32 signal 85 } 
	{ local_in_84_load sc_in sc_lv 32 signal 86 } 
	{ local_in_85_load sc_in sc_lv 32 signal 87 } 
	{ local_in_86_load sc_in sc_lv 32 signal 88 } 
	{ local_in_87_load sc_in sc_lv 32 signal 89 } 
	{ local_in_88_load sc_in sc_lv 32 signal 90 } 
	{ local_in_89_load sc_in sc_lv 32 signal 91 } 
	{ local_in_90_load sc_in sc_lv 32 signal 92 } 
	{ local_in_91_load sc_in sc_lv 32 signal 93 } 
	{ local_in_92_load sc_in sc_lv 32 signal 94 } 
	{ local_in_93_load sc_in sc_lv 32 signal 95 } 
	{ local_in_94_load sc_in sc_lv 32 signal 96 } 
	{ local_in_95_load sc_in sc_lv 32 signal 97 } 
	{ local_in_96_load sc_in sc_lv 32 signal 98 } 
	{ local_in_97_load sc_in sc_lv 32 signal 99 } 
	{ local_in_98_load sc_in sc_lv 32 signal 100 } 
	{ local_in_99_load sc_in sc_lv 32 signal 101 } 
	{ local_in_100_load sc_in sc_lv 32 signal 102 } 
	{ local_in_101_load sc_in sc_lv 32 signal 103 } 
	{ local_in_102_load sc_in sc_lv 32 signal 104 } 
	{ local_in_103_load sc_in sc_lv 32 signal 105 } 
	{ local_in_104_load sc_in sc_lv 32 signal 106 } 
	{ local_in_105_load sc_in sc_lv 32 signal 107 } 
	{ local_in_106_load sc_in sc_lv 32 signal 108 } 
	{ local_in_107_load sc_in sc_lv 32 signal 109 } 
	{ local_in_108_load sc_in sc_lv 32 signal 110 } 
	{ local_in_109_load sc_in sc_lv 32 signal 111 } 
	{ local_in_110_load sc_in sc_lv 32 signal 112 } 
	{ local_in_111_load sc_in sc_lv 32 signal 113 } 
	{ local_in_112_load sc_in sc_lv 32 signal 114 } 
	{ local_in_113_load sc_in sc_lv 32 signal 115 } 
	{ local_in_114_load sc_in sc_lv 32 signal 116 } 
	{ local_in_115_load sc_in sc_lv 32 signal 117 } 
	{ local_in_116_load sc_in sc_lv 32 signal 118 } 
	{ local_in_117_load sc_in sc_lv 32 signal 119 } 
	{ local_in_118_load sc_in sc_lv 32 signal 120 } 
	{ local_in_119_load sc_in sc_lv 32 signal 121 } 
	{ local_in_120_load sc_in sc_lv 32 signal 122 } 
	{ local_in_121_load sc_in sc_lv 32 signal 123 } 
	{ local_in_122_load sc_in sc_lv 32 signal 124 } 
	{ local_in_123_load sc_in sc_lv 32 signal 125 } 
	{ local_in_124_load sc_in sc_lv 32 signal 126 } 
	{ local_in_125_load sc_in sc_lv 32 signal 127 } 
	{ local_in_126_load sc_in sc_lv 32 signal 128 } 
	{ local_in_127_load sc_in sc_lv 32 signal 129 } 
	{ p_read sc_in sc_lv 32 signal 130 } 
	{ inv_std sc_in sc_lv 32 signal 131 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "m_axi_gmem0_0_AWVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "0_AWVALID" }} , 
 	{ "name": "m_axi_gmem0_0_AWREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "0_AWREADY" }} , 
 	{ "name": "m_axi_gmem0_0_AWADDR", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "gmem0", "role": "0_AWADDR" }} , 
 	{ "name": "m_axi_gmem0_0_AWID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "0_AWID" }} , 
 	{ "name": "m_axi_gmem0_0_AWLEN", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "gmem0", "role": "0_AWLEN" }} , 
 	{ "name": "m_axi_gmem0_0_AWSIZE", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem0", "role": "0_AWSIZE" }} , 
 	{ "name": "m_axi_gmem0_0_AWBURST", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem0", "role": "0_AWBURST" }} , 
 	{ "name": "m_axi_gmem0_0_AWLOCK", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem0", "role": "0_AWLOCK" }} , 
 	{ "name": "m_axi_gmem0_0_AWCACHE", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem0", "role": "0_AWCACHE" }} , 
 	{ "name": "m_axi_gmem0_0_AWPROT", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem0", "role": "0_AWPROT" }} , 
 	{ "name": "m_axi_gmem0_0_AWQOS", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem0", "role": "0_AWQOS" }} , 
 	{ "name": "m_axi_gmem0_0_AWREGION", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem0", "role": "0_AWREGION" }} , 
 	{ "name": "m_axi_gmem0_0_AWUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "0_AWUSER" }} , 
 	{ "name": "m_axi_gmem0_0_WVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "0_WVALID" }} , 
 	{ "name": "m_axi_gmem0_0_WREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "0_WREADY" }} , 
 	{ "name": "m_axi_gmem0_0_WDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":512, "type": "signal", "bundle":{"name": "gmem0", "role": "0_WDATA" }} , 
 	{ "name": "m_axi_gmem0_0_WSTRB", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "gmem0", "role": "0_WSTRB" }} , 
 	{ "name": "m_axi_gmem0_0_WLAST", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "0_WLAST" }} , 
 	{ "name": "m_axi_gmem0_0_WID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "0_WID" }} , 
 	{ "name": "m_axi_gmem0_0_WUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "0_WUSER" }} , 
 	{ "name": "m_axi_gmem0_0_ARVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "0_ARVALID" }} , 
 	{ "name": "m_axi_gmem0_0_ARREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "0_ARREADY" }} , 
 	{ "name": "m_axi_gmem0_0_ARADDR", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "gmem0", "role": "0_ARADDR" }} , 
 	{ "name": "m_axi_gmem0_0_ARID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "0_ARID" }} , 
 	{ "name": "m_axi_gmem0_0_ARLEN", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "gmem0", "role": "0_ARLEN" }} , 
 	{ "name": "m_axi_gmem0_0_ARSIZE", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem0", "role": "0_ARSIZE" }} , 
 	{ "name": "m_axi_gmem0_0_ARBURST", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem0", "role": "0_ARBURST" }} , 
 	{ "name": "m_axi_gmem0_0_ARLOCK", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem0", "role": "0_ARLOCK" }} , 
 	{ "name": "m_axi_gmem0_0_ARCACHE", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem0", "role": "0_ARCACHE" }} , 
 	{ "name": "m_axi_gmem0_0_ARPROT", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem0", "role": "0_ARPROT" }} , 
 	{ "name": "m_axi_gmem0_0_ARQOS", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem0", "role": "0_ARQOS" }} , 
 	{ "name": "m_axi_gmem0_0_ARREGION", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem0", "role": "0_ARREGION" }} , 
 	{ "name": "m_axi_gmem0_0_ARUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "0_ARUSER" }} , 
 	{ "name": "m_axi_gmem0_0_RVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "0_RVALID" }} , 
 	{ "name": "m_axi_gmem0_0_RREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "0_RREADY" }} , 
 	{ "name": "m_axi_gmem0_0_RDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":512, "type": "signal", "bundle":{"name": "gmem0", "role": "0_RDATA" }} , 
 	{ "name": "m_axi_gmem0_0_RLAST", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "0_RLAST" }} , 
 	{ "name": "m_axi_gmem0_0_RID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "0_RID" }} , 
 	{ "name": "m_axi_gmem0_0_RFIFONUM", "direction": "in", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "gmem0", "role": "0_RFIFONUM" }} , 
 	{ "name": "m_axi_gmem0_0_RUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "0_RUSER" }} , 
 	{ "name": "m_axi_gmem0_0_RRESP", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem0", "role": "0_RRESP" }} , 
 	{ "name": "m_axi_gmem0_0_BVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "0_BVALID" }} , 
 	{ "name": "m_axi_gmem0_0_BREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "0_BREADY" }} , 
 	{ "name": "m_axi_gmem0_0_BRESP", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem0", "role": "0_BRESP" }} , 
 	{ "name": "m_axi_gmem0_0_BID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "0_BID" }} , 
 	{ "name": "m_axi_gmem0_0_BUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "0_BUSER" }} , 
 	{ "name": "sext_ln32", "direction": "in", "datatype": "sc_lv", "bitwidth":58, "type": "signal", "bundle":{"name": "sext_ln32", "role": "default" }} , 
 	{ "name": "local_in_0_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_0_load", "role": "default" }} , 
 	{ "name": "local_in_1_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_1_load", "role": "default" }} , 
 	{ "name": "local_in_2_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_2_load", "role": "default" }} , 
 	{ "name": "local_in_3_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_3_load", "role": "default" }} , 
 	{ "name": "local_in_4_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_4_load", "role": "default" }} , 
 	{ "name": "local_in_5_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_5_load", "role": "default" }} , 
 	{ "name": "local_in_6_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_6_load", "role": "default" }} , 
 	{ "name": "local_in_7_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_7_load", "role": "default" }} , 
 	{ "name": "local_in_8_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_8_load", "role": "default" }} , 
 	{ "name": "local_in_9_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_9_load", "role": "default" }} , 
 	{ "name": "local_in_10_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_10_load", "role": "default" }} , 
 	{ "name": "local_in_11_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_11_load", "role": "default" }} , 
 	{ "name": "local_in_12_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_12_load", "role": "default" }} , 
 	{ "name": "local_in_13_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_13_load", "role": "default" }} , 
 	{ "name": "local_in_14_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_14_load", "role": "default" }} , 
 	{ "name": "local_in_15_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_15_load", "role": "default" }} , 
 	{ "name": "local_in_16_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_16_load", "role": "default" }} , 
 	{ "name": "local_in_17_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_17_load", "role": "default" }} , 
 	{ "name": "local_in_18_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_18_load", "role": "default" }} , 
 	{ "name": "local_in_19_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_19_load", "role": "default" }} , 
 	{ "name": "local_in_20_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_20_load", "role": "default" }} , 
 	{ "name": "local_in_21_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_21_load", "role": "default" }} , 
 	{ "name": "local_in_22_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_22_load", "role": "default" }} , 
 	{ "name": "local_in_23_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_23_load", "role": "default" }} , 
 	{ "name": "local_in_24_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_24_load", "role": "default" }} , 
 	{ "name": "local_in_25_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_25_load", "role": "default" }} , 
 	{ "name": "local_in_26_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_26_load", "role": "default" }} , 
 	{ "name": "local_in_27_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_27_load", "role": "default" }} , 
 	{ "name": "local_in_28_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_28_load", "role": "default" }} , 
 	{ "name": "local_in_29_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_29_load", "role": "default" }} , 
 	{ "name": "local_in_30_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_30_load", "role": "default" }} , 
 	{ "name": "local_in_31_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_31_load", "role": "default" }} , 
 	{ "name": "local_in_32_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_32_load", "role": "default" }} , 
 	{ "name": "local_in_33_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_33_load", "role": "default" }} , 
 	{ "name": "local_in_34_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_34_load", "role": "default" }} , 
 	{ "name": "local_in_35_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_35_load", "role": "default" }} , 
 	{ "name": "local_in_36_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_36_load", "role": "default" }} , 
 	{ "name": "local_in_37_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_37_load", "role": "default" }} , 
 	{ "name": "local_in_38_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_38_load", "role": "default" }} , 
 	{ "name": "local_in_39_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_39_load", "role": "default" }} , 
 	{ "name": "local_in_40_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_40_load", "role": "default" }} , 
 	{ "name": "local_in_41_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_41_load", "role": "default" }} , 
 	{ "name": "local_in_42_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_42_load", "role": "default" }} , 
 	{ "name": "local_in_43_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_43_load", "role": "default" }} , 
 	{ "name": "local_in_44_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_44_load", "role": "default" }} , 
 	{ "name": "local_in_45_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_45_load", "role": "default" }} , 
 	{ "name": "local_in_46_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_46_load", "role": "default" }} , 
 	{ "name": "local_in_47_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_47_load", "role": "default" }} , 
 	{ "name": "local_in_48_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_48_load", "role": "default" }} , 
 	{ "name": "local_in_49_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_49_load", "role": "default" }} , 
 	{ "name": "local_in_50_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_50_load", "role": "default" }} , 
 	{ "name": "local_in_51_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_51_load", "role": "default" }} , 
 	{ "name": "local_in_52_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_52_load", "role": "default" }} , 
 	{ "name": "local_in_53_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_53_load", "role": "default" }} , 
 	{ "name": "local_in_54_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_54_load", "role": "default" }} , 
 	{ "name": "local_in_55_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_55_load", "role": "default" }} , 
 	{ "name": "local_in_56_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_56_load", "role": "default" }} , 
 	{ "name": "local_in_57_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_57_load", "role": "default" }} , 
 	{ "name": "local_in_58_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_58_load", "role": "default" }} , 
 	{ "name": "local_in_59_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_59_load", "role": "default" }} , 
 	{ "name": "local_in_60_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_60_load", "role": "default" }} , 
 	{ "name": "local_in_61_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_61_load", "role": "default" }} , 
 	{ "name": "local_in_62_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_62_load", "role": "default" }} , 
 	{ "name": "local_in_63_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_63_load", "role": "default" }} , 
 	{ "name": "local_in_64_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_64_load", "role": "default" }} , 
 	{ "name": "local_in_65_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_65_load", "role": "default" }} , 
 	{ "name": "local_in_66_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_66_load", "role": "default" }} , 
 	{ "name": "local_in_67_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_67_load", "role": "default" }} , 
 	{ "name": "local_in_68_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_68_load", "role": "default" }} , 
 	{ "name": "local_in_69_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_69_load", "role": "default" }} , 
 	{ "name": "local_in_70_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_70_load", "role": "default" }} , 
 	{ "name": "local_in_71_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_71_load", "role": "default" }} , 
 	{ "name": "local_in_72_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_72_load", "role": "default" }} , 
 	{ "name": "local_in_73_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_73_load", "role": "default" }} , 
 	{ "name": "local_in_74_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_74_load", "role": "default" }} , 
 	{ "name": "local_in_75_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_75_load", "role": "default" }} , 
 	{ "name": "local_in_76_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_76_load", "role": "default" }} , 
 	{ "name": "local_in_77_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_77_load", "role": "default" }} , 
 	{ "name": "local_in_78_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_78_load", "role": "default" }} , 
 	{ "name": "local_in_79_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_79_load", "role": "default" }} , 
 	{ "name": "local_in_80_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_80_load", "role": "default" }} , 
 	{ "name": "local_in_81_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_81_load", "role": "default" }} , 
 	{ "name": "local_in_82_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_82_load", "role": "default" }} , 
 	{ "name": "local_in_83_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_83_load", "role": "default" }} , 
 	{ "name": "local_in_84_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_84_load", "role": "default" }} , 
 	{ "name": "local_in_85_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_85_load", "role": "default" }} , 
 	{ "name": "local_in_86_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_86_load", "role": "default" }} , 
 	{ "name": "local_in_87_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_87_load", "role": "default" }} , 
 	{ "name": "local_in_88_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_88_load", "role": "default" }} , 
 	{ "name": "local_in_89_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_89_load", "role": "default" }} , 
 	{ "name": "local_in_90_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_90_load", "role": "default" }} , 
 	{ "name": "local_in_91_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_91_load", "role": "default" }} , 
 	{ "name": "local_in_92_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_92_load", "role": "default" }} , 
 	{ "name": "local_in_93_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_93_load", "role": "default" }} , 
 	{ "name": "local_in_94_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_94_load", "role": "default" }} , 
 	{ "name": "local_in_95_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_95_load", "role": "default" }} , 
 	{ "name": "local_in_96_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_96_load", "role": "default" }} , 
 	{ "name": "local_in_97_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_97_load", "role": "default" }} , 
 	{ "name": "local_in_98_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_98_load", "role": "default" }} , 
 	{ "name": "local_in_99_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_99_load", "role": "default" }} , 
 	{ "name": "local_in_100_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_100_load", "role": "default" }} , 
 	{ "name": "local_in_101_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_101_load", "role": "default" }} , 
 	{ "name": "local_in_102_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_102_load", "role": "default" }} , 
 	{ "name": "local_in_103_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_103_load", "role": "default" }} , 
 	{ "name": "local_in_104_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_104_load", "role": "default" }} , 
 	{ "name": "local_in_105_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_105_load", "role": "default" }} , 
 	{ "name": "local_in_106_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_106_load", "role": "default" }} , 
 	{ "name": "local_in_107_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_107_load", "role": "default" }} , 
 	{ "name": "local_in_108_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_108_load", "role": "default" }} , 
 	{ "name": "local_in_109_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_109_load", "role": "default" }} , 
 	{ "name": "local_in_110_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_110_load", "role": "default" }} , 
 	{ "name": "local_in_111_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_111_load", "role": "default" }} , 
 	{ "name": "local_in_112_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_112_load", "role": "default" }} , 
 	{ "name": "local_in_113_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_113_load", "role": "default" }} , 
 	{ "name": "local_in_114_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_114_load", "role": "default" }} , 
 	{ "name": "local_in_115_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_115_load", "role": "default" }} , 
 	{ "name": "local_in_116_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_116_load", "role": "default" }} , 
 	{ "name": "local_in_117_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_117_load", "role": "default" }} , 
 	{ "name": "local_in_118_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_118_load", "role": "default" }} , 
 	{ "name": "local_in_119_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_119_load", "role": "default" }} , 
 	{ "name": "local_in_120_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_120_load", "role": "default" }} , 
 	{ "name": "local_in_121_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_121_load", "role": "default" }} , 
 	{ "name": "local_in_122_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_122_load", "role": "default" }} , 
 	{ "name": "local_in_123_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_123_load", "role": "default" }} , 
 	{ "name": "local_in_124_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_124_load", "role": "default" }} , 
 	{ "name": "local_in_125_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_125_load", "role": "default" }} , 
 	{ "name": "local_in_126_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_126_load", "role": "default" }} , 
 	{ "name": "local_in_127_load", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "local_in_127_load", "role": "default" }} , 
 	{ "name": "p_read", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "p_read", "role": "default" }} , 
 	{ "name": "inv_std", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "inv_std", "role": "default" }}  ]}

set ArgLastReadFirstWriteLatency {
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
	{"Name" : "Latency", "Min" : "132", "Max" : "132"}
	, {"Name" : "Interval", "Min" : "132", "Max" : "132"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	 { m_axi {  { m_axi_gmem0_0_AWVALID VALID 1 1 }  { m_axi_gmem0_0_AWREADY READY 0 1 }  { m_axi_gmem0_0_AWADDR ADDR 1 64 }  { m_axi_gmem0_0_AWID ID 1 1 }  { m_axi_gmem0_0_AWLEN SIZE 1 32 }  { m_axi_gmem0_0_AWSIZE BURST 1 3 }  { m_axi_gmem0_0_AWBURST LOCK 1 2 }  { m_axi_gmem0_0_AWLOCK CACHE 1 2 }  { m_axi_gmem0_0_AWCACHE PROT 1 4 }  { m_axi_gmem0_0_AWPROT QOS 1 3 }  { m_axi_gmem0_0_AWQOS REGION 1 4 }  { m_axi_gmem0_0_AWREGION USER 1 4 }  { m_axi_gmem0_0_AWUSER DATA 1 1 }  { m_axi_gmem0_0_WVALID VALID 1 1 }  { m_axi_gmem0_0_WREADY READY 0 1 }  { m_axi_gmem0_0_WDATA FIFONUM 1 512 }  { m_axi_gmem0_0_WSTRB STRB 1 64 }  { m_axi_gmem0_0_WLAST LAST 1 1 }  { m_axi_gmem0_0_WID ID 1 1 }  { m_axi_gmem0_0_WUSER DATA 1 1 }  { m_axi_gmem0_0_ARVALID VALID 1 1 }  { m_axi_gmem0_0_ARREADY READY 0 1 }  { m_axi_gmem0_0_ARADDR ADDR 1 64 }  { m_axi_gmem0_0_ARID ID 1 1 }  { m_axi_gmem0_0_ARLEN SIZE 1 32 }  { m_axi_gmem0_0_ARSIZE BURST 1 3 }  { m_axi_gmem0_0_ARBURST LOCK 1 2 }  { m_axi_gmem0_0_ARLOCK CACHE 1 2 }  { m_axi_gmem0_0_ARCACHE PROT 1 4 }  { m_axi_gmem0_0_ARPROT QOS 1 3 }  { m_axi_gmem0_0_ARQOS REGION 1 4 }  { m_axi_gmem0_0_ARREGION USER 1 4 }  { m_axi_gmem0_0_ARUSER DATA 1 1 }  { m_axi_gmem0_0_RVALID VALID 0 1 }  { m_axi_gmem0_0_RREADY READY 1 1 }  { m_axi_gmem0_0_RDATA FIFONUM 0 512 }  { m_axi_gmem0_0_RLAST LAST 0 1 }  { m_axi_gmem0_0_RID ID 0 1 }  { m_axi_gmem0_0_RFIFONUM LEN 0 9 }  { m_axi_gmem0_0_RUSER DATA 0 1 }  { m_axi_gmem0_0_RRESP RESP 0 2 }  { m_axi_gmem0_0_BVALID VALID 0 1 }  { m_axi_gmem0_0_BREADY READY 1 1 }  { m_axi_gmem0_0_BRESP RESP 0 2 }  { m_axi_gmem0_0_BID ID 0 1 }  { m_axi_gmem0_0_BUSER DATA 0 1 } } }
	sext_ln32 { ap_none {  { sext_ln32 in_data 0 58 } } }
	local_in_0_load { ap_none {  { local_in_0_load in_data 0 32 } } }
	local_in_1_load { ap_none {  { local_in_1_load in_data 0 32 } } }
	local_in_2_load { ap_none {  { local_in_2_load in_data 0 32 } } }
	local_in_3_load { ap_none {  { local_in_3_load in_data 0 32 } } }
	local_in_4_load { ap_none {  { local_in_4_load in_data 0 32 } } }
	local_in_5_load { ap_none {  { local_in_5_load in_data 0 32 } } }
	local_in_6_load { ap_none {  { local_in_6_load in_data 0 32 } } }
	local_in_7_load { ap_none {  { local_in_7_load in_data 0 32 } } }
	local_in_8_load { ap_none {  { local_in_8_load in_data 0 32 } } }
	local_in_9_load { ap_none {  { local_in_9_load in_data 0 32 } } }
	local_in_10_load { ap_none {  { local_in_10_load in_data 0 32 } } }
	local_in_11_load { ap_none {  { local_in_11_load in_data 0 32 } } }
	local_in_12_load { ap_none {  { local_in_12_load in_data 0 32 } } }
	local_in_13_load { ap_none {  { local_in_13_load in_data 0 32 } } }
	local_in_14_load { ap_none {  { local_in_14_load in_data 0 32 } } }
	local_in_15_load { ap_none {  { local_in_15_load in_data 0 32 } } }
	local_in_16_load { ap_none {  { local_in_16_load in_data 0 32 } } }
	local_in_17_load { ap_none {  { local_in_17_load in_data 0 32 } } }
	local_in_18_load { ap_none {  { local_in_18_load in_data 0 32 } } }
	local_in_19_load { ap_none {  { local_in_19_load in_data 0 32 } } }
	local_in_20_load { ap_none {  { local_in_20_load in_data 0 32 } } }
	local_in_21_load { ap_none {  { local_in_21_load in_data 0 32 } } }
	local_in_22_load { ap_none {  { local_in_22_load in_data 0 32 } } }
	local_in_23_load { ap_none {  { local_in_23_load in_data 0 32 } } }
	local_in_24_load { ap_none {  { local_in_24_load in_data 0 32 } } }
	local_in_25_load { ap_none {  { local_in_25_load in_data 0 32 } } }
	local_in_26_load { ap_none {  { local_in_26_load in_data 0 32 } } }
	local_in_27_load { ap_none {  { local_in_27_load in_data 0 32 } } }
	local_in_28_load { ap_none {  { local_in_28_load in_data 0 32 } } }
	local_in_29_load { ap_none {  { local_in_29_load in_data 0 32 } } }
	local_in_30_load { ap_none {  { local_in_30_load in_data 0 32 } } }
	local_in_31_load { ap_none {  { local_in_31_load in_data 0 32 } } }
	local_in_32_load { ap_none {  { local_in_32_load in_data 0 32 } } }
	local_in_33_load { ap_none {  { local_in_33_load in_data 0 32 } } }
	local_in_34_load { ap_none {  { local_in_34_load in_data 0 32 } } }
	local_in_35_load { ap_none {  { local_in_35_load in_data 0 32 } } }
	local_in_36_load { ap_none {  { local_in_36_load in_data 0 32 } } }
	local_in_37_load { ap_none {  { local_in_37_load in_data 0 32 } } }
	local_in_38_load { ap_none {  { local_in_38_load in_data 0 32 } } }
	local_in_39_load { ap_none {  { local_in_39_load in_data 0 32 } } }
	local_in_40_load { ap_none {  { local_in_40_load in_data 0 32 } } }
	local_in_41_load { ap_none {  { local_in_41_load in_data 0 32 } } }
	local_in_42_load { ap_none {  { local_in_42_load in_data 0 32 } } }
	local_in_43_load { ap_none {  { local_in_43_load in_data 0 32 } } }
	local_in_44_load { ap_none {  { local_in_44_load in_data 0 32 } } }
	local_in_45_load { ap_none {  { local_in_45_load in_data 0 32 } } }
	local_in_46_load { ap_none {  { local_in_46_load in_data 0 32 } } }
	local_in_47_load { ap_none {  { local_in_47_load in_data 0 32 } } }
	local_in_48_load { ap_none {  { local_in_48_load in_data 0 32 } } }
	local_in_49_load { ap_none {  { local_in_49_load in_data 0 32 } } }
	local_in_50_load { ap_none {  { local_in_50_load in_data 0 32 } } }
	local_in_51_load { ap_none {  { local_in_51_load in_data 0 32 } } }
	local_in_52_load { ap_none {  { local_in_52_load in_data 0 32 } } }
	local_in_53_load { ap_none {  { local_in_53_load in_data 0 32 } } }
	local_in_54_load { ap_none {  { local_in_54_load in_data 0 32 } } }
	local_in_55_load { ap_none {  { local_in_55_load in_data 0 32 } } }
	local_in_56_load { ap_none {  { local_in_56_load in_data 0 32 } } }
	local_in_57_load { ap_none {  { local_in_57_load in_data 0 32 } } }
	local_in_58_load { ap_none {  { local_in_58_load in_data 0 32 } } }
	local_in_59_load { ap_none {  { local_in_59_load in_data 0 32 } } }
	local_in_60_load { ap_none {  { local_in_60_load in_data 0 32 } } }
	local_in_61_load { ap_none {  { local_in_61_load in_data 0 32 } } }
	local_in_62_load { ap_none {  { local_in_62_load in_data 0 32 } } }
	local_in_63_load { ap_none {  { local_in_63_load in_data 0 32 } } }
	local_in_64_load { ap_none {  { local_in_64_load in_data 0 32 } } }
	local_in_65_load { ap_none {  { local_in_65_load in_data 0 32 } } }
	local_in_66_load { ap_none {  { local_in_66_load in_data 0 32 } } }
	local_in_67_load { ap_none {  { local_in_67_load in_data 0 32 } } }
	local_in_68_load { ap_none {  { local_in_68_load in_data 0 32 } } }
	local_in_69_load { ap_none {  { local_in_69_load in_data 0 32 } } }
	local_in_70_load { ap_none {  { local_in_70_load in_data 0 32 } } }
	local_in_71_load { ap_none {  { local_in_71_load in_data 0 32 } } }
	local_in_72_load { ap_none {  { local_in_72_load in_data 0 32 } } }
	local_in_73_load { ap_none {  { local_in_73_load in_data 0 32 } } }
	local_in_74_load { ap_none {  { local_in_74_load in_data 0 32 } } }
	local_in_75_load { ap_none {  { local_in_75_load in_data 0 32 } } }
	local_in_76_load { ap_none {  { local_in_76_load in_data 0 32 } } }
	local_in_77_load { ap_none {  { local_in_77_load in_data 0 32 } } }
	local_in_78_load { ap_none {  { local_in_78_load in_data 0 32 } } }
	local_in_79_load { ap_none {  { local_in_79_load in_data 0 32 } } }
	local_in_80_load { ap_none {  { local_in_80_load in_data 0 32 } } }
	local_in_81_load { ap_none {  { local_in_81_load in_data 0 32 } } }
	local_in_82_load { ap_none {  { local_in_82_load in_data 0 32 } } }
	local_in_83_load { ap_none {  { local_in_83_load in_data 0 32 } } }
	local_in_84_load { ap_none {  { local_in_84_load in_data 0 32 } } }
	local_in_85_load { ap_none {  { local_in_85_load in_data 0 32 } } }
	local_in_86_load { ap_none {  { local_in_86_load in_data 0 32 } } }
	local_in_87_load { ap_none {  { local_in_87_load in_data 0 32 } } }
	local_in_88_load { ap_none {  { local_in_88_load in_data 0 32 } } }
	local_in_89_load { ap_none {  { local_in_89_load in_data 0 32 } } }
	local_in_90_load { ap_none {  { local_in_90_load in_data 0 32 } } }
	local_in_91_load { ap_none {  { local_in_91_load in_data 0 32 } } }
	local_in_92_load { ap_none {  { local_in_92_load in_data 0 32 } } }
	local_in_93_load { ap_none {  { local_in_93_load in_data 0 32 } } }
	local_in_94_load { ap_none {  { local_in_94_load in_data 0 32 } } }
	local_in_95_load { ap_none {  { local_in_95_load in_data 0 32 } } }
	local_in_96_load { ap_none {  { local_in_96_load in_data 0 32 } } }
	local_in_97_load { ap_none {  { local_in_97_load in_data 0 32 } } }
	local_in_98_load { ap_none {  { local_in_98_load in_data 0 32 } } }
	local_in_99_load { ap_none {  { local_in_99_load in_data 0 32 } } }
	local_in_100_load { ap_none {  { local_in_100_load in_data 0 32 } } }
	local_in_101_load { ap_none {  { local_in_101_load in_data 0 32 } } }
	local_in_102_load { ap_none {  { local_in_102_load in_data 0 32 } } }
	local_in_103_load { ap_none {  { local_in_103_load in_data 0 32 } } }
	local_in_104_load { ap_none {  { local_in_104_load in_data 0 32 } } }
	local_in_105_load { ap_none {  { local_in_105_load in_data 0 32 } } }
	local_in_106_load { ap_none {  { local_in_106_load in_data 0 32 } } }
	local_in_107_load { ap_none {  { local_in_107_load in_data 0 32 } } }
	local_in_108_load { ap_none {  { local_in_108_load in_data 0 32 } } }
	local_in_109_load { ap_none {  { local_in_109_load in_data 0 32 } } }
	local_in_110_load { ap_none {  { local_in_110_load in_data 0 32 } } }
	local_in_111_load { ap_none {  { local_in_111_load in_data 0 32 } } }
	local_in_112_load { ap_none {  { local_in_112_load in_data 0 32 } } }
	local_in_113_load { ap_none {  { local_in_113_load in_data 0 32 } } }
	local_in_114_load { ap_none {  { local_in_114_load in_data 0 32 } } }
	local_in_115_load { ap_none {  { local_in_115_load in_data 0 32 } } }
	local_in_116_load { ap_none {  { local_in_116_load in_data 0 32 } } }
	local_in_117_load { ap_none {  { local_in_117_load in_data 0 32 } } }
	local_in_118_load { ap_none {  { local_in_118_load in_data 0 32 } } }
	local_in_119_load { ap_none {  { local_in_119_load in_data 0 32 } } }
	local_in_120_load { ap_none {  { local_in_120_load in_data 0 32 } } }
	local_in_121_load { ap_none {  { local_in_121_load in_data 0 32 } } }
	local_in_122_load { ap_none {  { local_in_122_load in_data 0 32 } } }
	local_in_123_load { ap_none {  { local_in_123_load in_data 0 32 } } }
	local_in_124_load { ap_none {  { local_in_124_load in_data 0 32 } } }
	local_in_125_load { ap_none {  { local_in_125_load in_data 0 32 } } }
	local_in_126_load { ap_none {  { local_in_126_load in_data 0 32 } } }
	local_in_127_load { ap_none {  { local_in_127_load in_data 0 32 } } }
	p_read { ap_none {  { p_read in_data 0 32 } } }
	inv_std { ap_none {  { inv_std in_data 0 32 } } }
}
