set SynModuleInfo {
  {SRCNAME entry_proc MODELNAME entry_proc RTLNAME softmax_entry_proc}
  {SRCNAME load_input MODELNAME load_input RTLNAME softmax_load_input
    SUBMODULES {
      {MODELNAME softmax_flow_control_loop_delay_pipe RTLNAME softmax_flow_control_loop_delay_pipe BINDTYPE interface TYPE internal_upc_flow_control INSTNAME softmax_flow_control_loop_delay_pipe_U}
    }
  }
  {SRCNAME compute_stats_Pipeline_VITIS_LOOP_19_1 MODELNAME compute_stats_Pipeline_VITIS_LOOP_19_1 RTLNAME softmax_compute_stats_Pipeline_VITIS_LOOP_19_1
    SUBMODULES {
      {MODELNAME softmax_sparsemux_257_7_32_1_1 RTLNAME softmax_sparsemux_257_7_32_1_1 BINDTYPE op TYPE sparsemux IMPL compactencoding_dontcare}
      {MODELNAME softmax_facc_32ns_32ns_1ns_32_3_primitive_dsp_1 RTLNAME softmax_facc_32ns_32ns_1ns_32_3_primitive_dsp_1 BINDTYPE op TYPE facc IMPL primitivedsp LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME softmax_fmacc_32ns_32ns_32ns_1ns_32_3_primitive_dsp_1 RTLNAME softmax_fmacc_32ns_32ns_32ns_1ns_32_3_primitive_dsp_1 BINDTYPE op TYPE fmacc IMPL primitivedsp LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME softmax_flow_control_loop_pipe_sequential_init RTLNAME softmax_flow_control_loop_pipe_sequential_init BINDTYPE interface TYPE internal_upc_flow_control INSTNAME softmax_flow_control_loop_pipe_sequential_init_U}
    }
  }
  {SRCNAME compute_stats MODELNAME compute_stats RTLNAME softmax_compute_stats
    SUBMODULES {
      {MODELNAME softmax_fmul_32ns_32ns_32_2_primitive_dsp_1 RTLNAME softmax_fmul_32ns_32ns_32_2_primitive_dsp_1 BINDTYPE op TYPE fmul IMPL primitivedsp LATENCY 1 ALLOW_PRAGMA 1}
      {MODELNAME softmax_fmsub_32ns_32ns_32ns_32ns_32_3_primitive_dsp_1 RTLNAME softmax_fmsub_32ns_32ns_32ns_32ns_32_3_primitive_dsp_1 BINDTYPE op TYPE fmsub IMPL primitivedsp LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME normalize_and_store_Pipeline_VITIS_LOOP_32_1 MODELNAME normalize_and_store_Pipeline_VITIS_LOOP_32_1 RTLNAME softmax_normalize_and_store_Pipeline_VITIS_LOOP_32_1
    SUBMODULES {
      {MODELNAME softmax_fsub_32ns_32ns_32_1_primitive_dsp_1 RTLNAME softmax_fsub_32ns_32ns_32_1_primitive_dsp_1 BINDTYPE op TYPE fsub IMPL primitivedsp LATENCY 0 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME normalize_and_store MODELNAME normalize_and_store RTLNAME softmax_normalize_and_store
    SUBMODULES {
      {MODELNAME softmax_fadd_32ns_32ns_32_1_primitive_dsp_1 RTLNAME softmax_fadd_32ns_32ns_32_1_primitive_dsp_1 BINDTYPE op TYPE fadd IMPL primitivedsp LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME softmax_fdiv_32ns_32ns_32_15_no_dsp_1 RTLNAME softmax_fdiv_32ns_32ns_32_15_no_dsp_1 BINDTYPE op TYPE fdiv IMPL fabric LATENCY 14 ALLOW_PRAGMA 1}
      {MODELNAME softmax_fsqrt_32ns_32ns_32_15_no_dsp_1 RTLNAME softmax_fsqrt_32ns_32ns_32_15_no_dsp_1 BINDTYPE op TYPE fsqrt IMPL fabric LATENCY 14 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME softmax MODELNAME softmax RTLNAME softmax IS_TOP 1
    SUBMODULES {
      {MODELNAME softmax_fifo_w64_d4_S RTLNAME softmax_fifo_w64_d4_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME out_r_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_c1_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_1_c2_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_2_c3_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_3_c4_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_4_c5_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_5_c6_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_6_c7_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_7_c8_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_8_c9_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_9_c10_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_10_c11_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_11_c12_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_12_c13_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_13_c14_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_14_c15_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_15_c16_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_16_c17_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_17_c18_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_18_c19_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_19_c20_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_20_c21_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_21_c22_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_22_c23_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_23_c24_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_24_c25_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_25_c26_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_26_c27_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_27_c28_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_28_c29_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_29_c30_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_30_c31_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_31_c32_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_32_c33_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_33_c34_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_34_c35_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_35_c36_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_36_c37_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_37_c38_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_38_c39_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_39_c40_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_40_c41_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_41_c42_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_42_c43_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_43_c44_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_44_c45_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_45_c46_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_46_c47_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_47_c48_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_48_c49_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_49_c50_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_50_c51_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_51_c52_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_52_c53_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_53_c54_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_54_c55_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_55_c56_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_56_c57_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_57_c58_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_58_c59_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_59_c60_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_60_c61_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_61_c62_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_62_c63_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_63_c64_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_64_c65_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_65_c66_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_66_c67_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_67_c68_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_68_c69_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_69_c70_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_70_c71_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_71_c72_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_72_c73_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_73_c74_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_74_c75_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_75_c76_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_76_c77_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_77_c78_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_78_c79_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_79_c80_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_80_c81_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_81_c82_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_82_c83_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_83_c84_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_84_c85_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_85_c86_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_86_c87_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_87_c88_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_88_c89_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_89_c90_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_90_c91_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_91_c92_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_92_c93_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_93_c94_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_94_c95_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_95_c96_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_96_c97_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_97_c98_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_98_c99_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_99_c100_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_100_c101_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_101_c102_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_102_c103_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_103_c104_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_104_c105_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_105_c106_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_106_c107_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_107_c108_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_108_c109_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_109_c110_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_110_c111_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_111_c112_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_112_c113_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_113_c114_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_114_c115_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_115_c116_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_116_c117_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_117_c118_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_118_c119_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_119_c120_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_120_c121_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_121_c122_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_122_c123_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_123_c124_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_124_c125_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_125_c126_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_126_c127_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_127_c128_channel_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_1_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_2_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_3_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_4_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_5_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_6_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_7_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_8_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_9_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_10_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_11_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_12_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_13_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_14_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_15_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_16_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_17_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_18_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_19_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_20_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_21_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_22_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_23_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_24_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_25_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_26_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_27_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_28_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_29_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_30_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_31_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_32_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_33_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_34_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_35_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_36_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_37_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_38_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_39_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_40_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_41_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_42_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_43_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_44_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_45_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_46_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_47_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_48_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_49_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_50_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_51_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_52_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_53_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_54_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_55_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_56_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_57_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_58_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_59_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_60_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_61_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_62_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_63_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_64_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_65_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_66_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_67_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_68_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_69_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_70_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_71_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_72_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_73_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_74_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_75_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_76_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_77_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_78_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_79_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_80_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_81_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_82_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_83_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_84_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_85_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_86_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_87_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_88_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_89_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_90_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_91_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_92_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_93_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_94_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_95_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_96_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_97_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_98_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_99_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_100_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_101_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_102_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_103_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_104_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_105_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_106_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_107_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_108_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_109_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_110_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_111_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_112_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_113_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_114_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_115_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_116_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_117_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_118_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_119_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_120_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_121_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_122_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_123_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_124_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_125_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_126_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME local_in_127_c_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME mean_U}
      {MODELNAME softmax_fifo_w32_d2_S RTLNAME softmax_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME var_r_U}
      {MODELNAME softmax_gmem0_m_axi RTLNAME softmax_gmem0_m_axi BINDTYPE interface TYPE adapter IMPL m_axi}
      {MODELNAME softmax_control_s_axi RTLNAME softmax_control_s_axi BINDTYPE interface TYPE interface_s_axilite}
    }
  }
}
