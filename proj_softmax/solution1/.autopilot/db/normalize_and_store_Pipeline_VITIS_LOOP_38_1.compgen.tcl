# This script segment is generated automatically by AutoPilot

set name softmax_fsub_32ns_32ns_32_1_primitive_dsp_1
if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $name BINDTYPE {op} TYPE {fsub} IMPL {primitivedsp} LATENCY 0 ALLOW_PRAGMA 1
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler softmax_sparsemux_257_7_32_1_1 BINDTYPE {op} TYPE {sparsemux} IMPL {compactencoding_dontcare}
}


# clear list
if {${::AESL::PGuard_autoexp_gen}} {
    cg_default_interface_gen_dc_begin
    cg_default_interface_gen_bundle_begin
    AESL_LIB_XILADAPTER::native_axis_begin
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 272 \
    name gmem0 \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_gmem0 \
    op interface \
    ports { m_axi_gmem0_0_AWVALID { O 1 bit } m_axi_gmem0_0_AWREADY { I 1 bit } m_axi_gmem0_0_AWADDR { O 64 vector } m_axi_gmem0_0_AWID { O 1 vector } m_axi_gmem0_0_AWLEN { O 32 vector } m_axi_gmem0_0_AWSIZE { O 3 vector } m_axi_gmem0_0_AWBURST { O 2 vector } m_axi_gmem0_0_AWLOCK { O 2 vector } m_axi_gmem0_0_AWCACHE { O 4 vector } m_axi_gmem0_0_AWPROT { O 3 vector } m_axi_gmem0_0_AWQOS { O 4 vector } m_axi_gmem0_0_AWREGION { O 4 vector } m_axi_gmem0_0_AWUSER { O 1 vector } m_axi_gmem0_0_WVALID { O 1 bit } m_axi_gmem0_0_WREADY { I 1 bit } m_axi_gmem0_0_WDATA { O 512 vector } m_axi_gmem0_0_WSTRB { O 64 vector } m_axi_gmem0_0_WLAST { O 1 bit } m_axi_gmem0_0_WID { O 1 vector } m_axi_gmem0_0_WUSER { O 1 vector } m_axi_gmem0_0_ARVALID { O 1 bit } m_axi_gmem0_0_ARREADY { I 1 bit } m_axi_gmem0_0_ARADDR { O 64 vector } m_axi_gmem0_0_ARID { O 1 vector } m_axi_gmem0_0_ARLEN { O 32 vector } m_axi_gmem0_0_ARSIZE { O 3 vector } m_axi_gmem0_0_ARBURST { O 2 vector } m_axi_gmem0_0_ARLOCK { O 2 vector } m_axi_gmem0_0_ARCACHE { O 4 vector } m_axi_gmem0_0_ARPROT { O 3 vector } m_axi_gmem0_0_ARQOS { O 4 vector } m_axi_gmem0_0_ARREGION { O 4 vector } m_axi_gmem0_0_ARUSER { O 1 vector } m_axi_gmem0_0_RVALID { I 1 bit } m_axi_gmem0_0_RREADY { O 1 bit } m_axi_gmem0_0_RDATA { I 512 vector } m_axi_gmem0_0_RLAST { I 1 bit } m_axi_gmem0_0_RID { I 1 vector } m_axi_gmem0_0_RFIFONUM { I 9 vector } m_axi_gmem0_0_RUSER { I 1 vector } m_axi_gmem0_0_RRESP { I 2 vector } m_axi_gmem0_0_BVALID { I 1 bit } m_axi_gmem0_0_BREADY { O 1 bit } m_axi_gmem0_0_BRESP { I 2 vector } m_axi_gmem0_0_BID { I 1 vector } m_axi_gmem0_0_BUSER { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 273 \
    name sext_ln38 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_sext_ln38 \
    op interface \
    ports { sext_ln38 { I 58 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 274 \
    name local_in_0_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_0_load \
    op interface \
    ports { local_in_0_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 275 \
    name local_in_1_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_1_load \
    op interface \
    ports { local_in_1_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 276 \
    name local_in_2_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_2_load \
    op interface \
    ports { local_in_2_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 277 \
    name local_in_3_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_3_load \
    op interface \
    ports { local_in_3_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 278 \
    name local_in_4_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_4_load \
    op interface \
    ports { local_in_4_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 279 \
    name local_in_5_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_5_load \
    op interface \
    ports { local_in_5_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 280 \
    name local_in_6_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_6_load \
    op interface \
    ports { local_in_6_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 281 \
    name local_in_7_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_7_load \
    op interface \
    ports { local_in_7_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 282 \
    name local_in_8_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_8_load \
    op interface \
    ports { local_in_8_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 283 \
    name local_in_9_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_9_load \
    op interface \
    ports { local_in_9_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 284 \
    name local_in_10_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_10_load \
    op interface \
    ports { local_in_10_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 285 \
    name local_in_11_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_11_load \
    op interface \
    ports { local_in_11_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 286 \
    name local_in_12_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_12_load \
    op interface \
    ports { local_in_12_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 287 \
    name local_in_13_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_13_load \
    op interface \
    ports { local_in_13_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 288 \
    name local_in_14_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_14_load \
    op interface \
    ports { local_in_14_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 289 \
    name local_in_15_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_15_load \
    op interface \
    ports { local_in_15_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 290 \
    name local_in_16_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_16_load \
    op interface \
    ports { local_in_16_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 291 \
    name local_in_17_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_17_load \
    op interface \
    ports { local_in_17_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 292 \
    name local_in_18_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_18_load \
    op interface \
    ports { local_in_18_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 293 \
    name local_in_19_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_19_load \
    op interface \
    ports { local_in_19_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 294 \
    name local_in_20_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_20_load \
    op interface \
    ports { local_in_20_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 295 \
    name local_in_21_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_21_load \
    op interface \
    ports { local_in_21_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 296 \
    name local_in_22_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_22_load \
    op interface \
    ports { local_in_22_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 297 \
    name local_in_23_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_23_load \
    op interface \
    ports { local_in_23_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 298 \
    name local_in_24_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_24_load \
    op interface \
    ports { local_in_24_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 299 \
    name local_in_25_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_25_load \
    op interface \
    ports { local_in_25_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 300 \
    name local_in_26_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_26_load \
    op interface \
    ports { local_in_26_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 301 \
    name local_in_27_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_27_load \
    op interface \
    ports { local_in_27_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 302 \
    name local_in_28_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_28_load \
    op interface \
    ports { local_in_28_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 303 \
    name local_in_29_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_29_load \
    op interface \
    ports { local_in_29_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 304 \
    name local_in_30_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_30_load \
    op interface \
    ports { local_in_30_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 305 \
    name local_in_31_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_31_load \
    op interface \
    ports { local_in_31_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 306 \
    name local_in_32_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_32_load \
    op interface \
    ports { local_in_32_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 307 \
    name local_in_33_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_33_load \
    op interface \
    ports { local_in_33_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 308 \
    name local_in_34_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_34_load \
    op interface \
    ports { local_in_34_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 309 \
    name local_in_35_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_35_load \
    op interface \
    ports { local_in_35_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 310 \
    name local_in_36_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_36_load \
    op interface \
    ports { local_in_36_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 311 \
    name local_in_37_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_37_load \
    op interface \
    ports { local_in_37_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 312 \
    name local_in_38_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_38_load \
    op interface \
    ports { local_in_38_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 313 \
    name local_in_39_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_39_load \
    op interface \
    ports { local_in_39_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 314 \
    name local_in_40_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_40_load \
    op interface \
    ports { local_in_40_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 315 \
    name local_in_41_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_41_load \
    op interface \
    ports { local_in_41_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 316 \
    name local_in_42_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_42_load \
    op interface \
    ports { local_in_42_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 317 \
    name local_in_43_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_43_load \
    op interface \
    ports { local_in_43_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 318 \
    name local_in_44_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_44_load \
    op interface \
    ports { local_in_44_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 319 \
    name local_in_45_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_45_load \
    op interface \
    ports { local_in_45_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 320 \
    name local_in_46_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_46_load \
    op interface \
    ports { local_in_46_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 321 \
    name local_in_47_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_47_load \
    op interface \
    ports { local_in_47_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 322 \
    name local_in_48_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_48_load \
    op interface \
    ports { local_in_48_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 323 \
    name local_in_49_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_49_load \
    op interface \
    ports { local_in_49_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 324 \
    name local_in_50_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_50_load \
    op interface \
    ports { local_in_50_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 325 \
    name local_in_51_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_51_load \
    op interface \
    ports { local_in_51_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 326 \
    name local_in_52_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_52_load \
    op interface \
    ports { local_in_52_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 327 \
    name local_in_53_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_53_load \
    op interface \
    ports { local_in_53_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 328 \
    name local_in_54_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_54_load \
    op interface \
    ports { local_in_54_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 329 \
    name local_in_55_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_55_load \
    op interface \
    ports { local_in_55_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 330 \
    name local_in_56_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_56_load \
    op interface \
    ports { local_in_56_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 331 \
    name local_in_57_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_57_load \
    op interface \
    ports { local_in_57_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 332 \
    name local_in_58_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_58_load \
    op interface \
    ports { local_in_58_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 333 \
    name local_in_59_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_59_load \
    op interface \
    ports { local_in_59_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 334 \
    name local_in_60_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_60_load \
    op interface \
    ports { local_in_60_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 335 \
    name local_in_61_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_61_load \
    op interface \
    ports { local_in_61_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 336 \
    name local_in_62_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_62_load \
    op interface \
    ports { local_in_62_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 337 \
    name local_in_63_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_63_load \
    op interface \
    ports { local_in_63_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 338 \
    name local_in_64_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_64_load \
    op interface \
    ports { local_in_64_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 339 \
    name local_in_65_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_65_load \
    op interface \
    ports { local_in_65_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 340 \
    name local_in_66_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_66_load \
    op interface \
    ports { local_in_66_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 341 \
    name local_in_67_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_67_load \
    op interface \
    ports { local_in_67_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 342 \
    name local_in_68_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_68_load \
    op interface \
    ports { local_in_68_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 343 \
    name local_in_69_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_69_load \
    op interface \
    ports { local_in_69_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 344 \
    name local_in_70_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_70_load \
    op interface \
    ports { local_in_70_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 345 \
    name local_in_71_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_71_load \
    op interface \
    ports { local_in_71_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 346 \
    name local_in_72_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_72_load \
    op interface \
    ports { local_in_72_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 347 \
    name local_in_73_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_73_load \
    op interface \
    ports { local_in_73_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 348 \
    name local_in_74_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_74_load \
    op interface \
    ports { local_in_74_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 349 \
    name local_in_75_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_75_load \
    op interface \
    ports { local_in_75_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 350 \
    name local_in_76_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_76_load \
    op interface \
    ports { local_in_76_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 351 \
    name local_in_77_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_77_load \
    op interface \
    ports { local_in_77_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 352 \
    name local_in_78_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_78_load \
    op interface \
    ports { local_in_78_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 353 \
    name local_in_79_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_79_load \
    op interface \
    ports { local_in_79_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 354 \
    name local_in_80_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_80_load \
    op interface \
    ports { local_in_80_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 355 \
    name local_in_81_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_81_load \
    op interface \
    ports { local_in_81_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 356 \
    name local_in_82_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_82_load \
    op interface \
    ports { local_in_82_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 357 \
    name local_in_83_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_83_load \
    op interface \
    ports { local_in_83_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 358 \
    name local_in_84_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_84_load \
    op interface \
    ports { local_in_84_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 359 \
    name local_in_85_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_85_load \
    op interface \
    ports { local_in_85_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 360 \
    name local_in_86_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_86_load \
    op interface \
    ports { local_in_86_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 361 \
    name local_in_87_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_87_load \
    op interface \
    ports { local_in_87_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 362 \
    name local_in_88_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_88_load \
    op interface \
    ports { local_in_88_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 363 \
    name local_in_89_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_89_load \
    op interface \
    ports { local_in_89_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 364 \
    name local_in_90_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_90_load \
    op interface \
    ports { local_in_90_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 365 \
    name local_in_91_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_91_load \
    op interface \
    ports { local_in_91_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 366 \
    name local_in_92_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_92_load \
    op interface \
    ports { local_in_92_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 367 \
    name local_in_93_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_93_load \
    op interface \
    ports { local_in_93_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 368 \
    name local_in_94_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_94_load \
    op interface \
    ports { local_in_94_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 369 \
    name local_in_95_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_95_load \
    op interface \
    ports { local_in_95_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 370 \
    name local_in_96_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_96_load \
    op interface \
    ports { local_in_96_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 371 \
    name local_in_97_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_97_load \
    op interface \
    ports { local_in_97_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 372 \
    name local_in_98_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_98_load \
    op interface \
    ports { local_in_98_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 373 \
    name local_in_99_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_99_load \
    op interface \
    ports { local_in_99_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 374 \
    name local_in_100_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_100_load \
    op interface \
    ports { local_in_100_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 375 \
    name local_in_101_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_101_load \
    op interface \
    ports { local_in_101_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 376 \
    name local_in_102_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_102_load \
    op interface \
    ports { local_in_102_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 377 \
    name local_in_103_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_103_load \
    op interface \
    ports { local_in_103_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 378 \
    name local_in_104_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_104_load \
    op interface \
    ports { local_in_104_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 379 \
    name local_in_105_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_105_load \
    op interface \
    ports { local_in_105_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 380 \
    name local_in_106_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_106_load \
    op interface \
    ports { local_in_106_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 381 \
    name local_in_107_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_107_load \
    op interface \
    ports { local_in_107_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 382 \
    name local_in_108_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_108_load \
    op interface \
    ports { local_in_108_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 383 \
    name local_in_109_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_109_load \
    op interface \
    ports { local_in_109_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 384 \
    name local_in_110_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_110_load \
    op interface \
    ports { local_in_110_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 385 \
    name local_in_111_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_111_load \
    op interface \
    ports { local_in_111_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 386 \
    name local_in_112_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_112_load \
    op interface \
    ports { local_in_112_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 387 \
    name local_in_113_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_113_load \
    op interface \
    ports { local_in_113_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 388 \
    name local_in_114_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_114_load \
    op interface \
    ports { local_in_114_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 389 \
    name local_in_115_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_115_load \
    op interface \
    ports { local_in_115_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 390 \
    name local_in_116_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_116_load \
    op interface \
    ports { local_in_116_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 391 \
    name local_in_117_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_117_load \
    op interface \
    ports { local_in_117_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 392 \
    name local_in_118_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_118_load \
    op interface \
    ports { local_in_118_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 393 \
    name local_in_119_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_119_load \
    op interface \
    ports { local_in_119_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 394 \
    name local_in_120_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_120_load \
    op interface \
    ports { local_in_120_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 395 \
    name local_in_121_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_121_load \
    op interface \
    ports { local_in_121_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 396 \
    name local_in_122_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_122_load \
    op interface \
    ports { local_in_122_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 397 \
    name local_in_123_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_123_load \
    op interface \
    ports { local_in_123_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 398 \
    name local_in_124_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_124_load \
    op interface \
    ports { local_in_124_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 399 \
    name local_in_125_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_125_load \
    op interface \
    ports { local_in_125_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 400 \
    name local_in_126_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_126_load \
    op interface \
    ports { local_in_126_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 401 \
    name local_in_127_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_127_load \
    op interface \
    ports { local_in_127_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 402 \
    name p_read \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read \
    op interface \
    ports { p_read { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 403 \
    name inv_std \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_inv_std \
    op interface \
    ports { inv_std { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id -1 \
    name ap_ctrl \
    type ap_ctrl \
    reset_level 1 \
    sync_rst true \
    corename ap_ctrl \
    op interface \
    ports { ap_start { I 1 bit } ap_ready { O 1 bit } ap_done { O 1 bit } ap_idle { O 1 bit } } \
} "
}


# Adapter definition:
set PortName ap_clk
set DataWd 1 
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc cg_default_interface_gen_clock] == "cg_default_interface_gen_clock"} {
eval "cg_default_interface_gen_clock { \
    id -2 \
    name ${PortName} \
    reset_level 1 \
    sync_rst true \
    corename apif_ap_clk \
    data_wd ${DataWd} \
    op interface \
}"
} else {
puts "@W \[IMPL-113\] Cannot find bus interface model in the library. Ignored generation of bus interface for '${PortName}'"
}
}


# Adapter definition:
set PortName ap_rst
set DataWd 1 
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc cg_default_interface_gen_reset] == "cg_default_interface_gen_reset"} {
eval "cg_default_interface_gen_reset { \
    id -3 \
    name ${PortName} \
    reset_level 1 \
    sync_rst true \
    corename apif_ap_rst \
    data_wd ${DataWd} \
    op interface \
}"
} else {
puts "@W \[IMPL-114\] Cannot find bus interface model in the library. Ignored generation of bus interface for '${PortName}'"
}
}



# merge
if {${::AESL::PGuard_autoexp_gen}} {
    cg_default_interface_gen_dc_end
    cg_default_interface_gen_bundle_end
    AESL_LIB_XILADAPTER::native_axis_end
}


# flow_control definition:
set InstName softmax_flow_control_loop_pipe_sequential_init_U
set CompName softmax_flow_control_loop_pipe_sequential_init
set name flow_control_loop_pipe_sequential_init
if {${::AESL::PGuard_autocg_gen} && ${::AESL::PGuard_autocg_ipmgen}} {
if {[info proc ::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control] == "::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control"} {
eval "::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control { \
    name ${name} \
    prefix softmax_ \
}"
} else {
puts "@W \[IMPL-107\] Cannot find ::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control, check your platform lib"
}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $CompName BINDTYPE interface TYPE internal_upc_flow_control INSTNAME $InstName
}


