set SynModuleInfo {
  {SRCNAME layernorm_Pipeline_SUM_LOOP MODELNAME layernorm_Pipeline_SUM_LOOP RTLNAME layernorm_layernorm_Pipeline_SUM_LOOP
    SUBMODULES {
      {MODELNAME layernorm_flow_control_loop_pipe_sequential_init RTLNAME layernorm_flow_control_loop_pipe_sequential_init BINDTYPE interface TYPE internal_upc_flow_control INSTNAME layernorm_flow_control_loop_pipe_sequential_init_U}
    }
  }
  {SRCNAME layernorm_Pipeline_VARIANCE_LOOP MODELNAME layernorm_Pipeline_VARIANCE_LOOP RTLNAME layernorm_layernorm_Pipeline_VARIANCE_LOOP}
  {SRCNAME layernorm_Pipeline_NORMALIZE_LOOP MODELNAME layernorm_Pipeline_NORMALIZE_LOOP RTLNAME layernorm_layernorm_Pipeline_NORMALIZE_LOOP
    SUBMODULES {
      {MODELNAME layernorm_fadd_32ns_32ns_32_3_full_dsp_1 RTLNAME layernorm_fadd_32ns_32ns_32_3_full_dsp_1 BINDTYPE op TYPE fadd IMPL fulldsp LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME layernorm MODELNAME layernorm RTLNAME layernorm IS_TOP 1
    SUBMODULES {
      {MODELNAME layernorm_faddfsub_32ns_32ns_32_3_full_dsp_1 RTLNAME layernorm_faddfsub_32ns_32ns_32_3_full_dsp_1 BINDTYPE op TYPE fadd IMPL fulldsp LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME layernorm_fmul_32ns_32ns_32_2_max_dsp_1 RTLNAME layernorm_fmul_32ns_32ns_32_2_max_dsp_1 BINDTYPE op TYPE fmul IMPL maxdsp LATENCY 1 ALLOW_PRAGMA 1}
      {MODELNAME layernorm_fdiv_32ns_32ns_32_6_no_dsp_1 RTLNAME layernorm_fdiv_32ns_32ns_32_6_no_dsp_1 BINDTYPE op TYPE fdiv IMPL fabric LATENCY 5 ALLOW_PRAGMA 1}
      {MODELNAME layernorm_fsqrt_32ns_32ns_32_6_no_dsp_1 RTLNAME layernorm_fsqrt_32ns_32ns_32_6_no_dsp_1 BINDTYPE op TYPE fsqrt IMPL fabric LATENCY 5 ALLOW_PRAGMA 1}
    }
  }
}
