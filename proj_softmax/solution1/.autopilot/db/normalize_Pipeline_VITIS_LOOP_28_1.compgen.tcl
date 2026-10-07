# This script segment is generated automatically by AutoPilot

# clear list
if {${::AESL::PGuard_autoexp_gen}} {
    cg_default_interface_gen_dc_begin
    cg_default_interface_gen_bundle_begin
    AESL_LIB_XILADAPTER::native_axis_begin
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 793 \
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
    id 794 \
    name sext_ln28 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_sext_ln28 \
    op interface \
    ports { sext_ln28 { I 58 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 795 \
    name p_loc129_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc129_load \
    op interface \
    ports { p_loc129_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 796 \
    name p_loc130_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc130_load \
    op interface \
    ports { p_loc130_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 797 \
    name p_loc131_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc131_load \
    op interface \
    ports { p_loc131_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 798 \
    name p_loc132_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc132_load \
    op interface \
    ports { p_loc132_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 799 \
    name p_loc133_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc133_load \
    op interface \
    ports { p_loc133_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 800 \
    name p_loc134_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc134_load \
    op interface \
    ports { p_loc134_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 801 \
    name p_loc135_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc135_load \
    op interface \
    ports { p_loc135_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 802 \
    name p_loc136_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc136_load \
    op interface \
    ports { p_loc136_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 803 \
    name p_loc137_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc137_load \
    op interface \
    ports { p_loc137_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 804 \
    name p_loc138_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc138_load \
    op interface \
    ports { p_loc138_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 805 \
    name p_loc139_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc139_load \
    op interface \
    ports { p_loc139_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 806 \
    name p_loc140_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc140_load \
    op interface \
    ports { p_loc140_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 807 \
    name p_loc141_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc141_load \
    op interface \
    ports { p_loc141_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 808 \
    name p_loc142_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc142_load \
    op interface \
    ports { p_loc142_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 809 \
    name p_loc143_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc143_load \
    op interface \
    ports { p_loc143_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 810 \
    name p_loc144_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc144_load \
    op interface \
    ports { p_loc144_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 811 \
    name p_loc145_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc145_load \
    op interface \
    ports { p_loc145_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 812 \
    name p_loc146_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc146_load \
    op interface \
    ports { p_loc146_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 813 \
    name p_loc147_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc147_load \
    op interface \
    ports { p_loc147_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 814 \
    name p_loc148_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc148_load \
    op interface \
    ports { p_loc148_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 815 \
    name p_loc149_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc149_load \
    op interface \
    ports { p_loc149_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 816 \
    name p_loc150_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc150_load \
    op interface \
    ports { p_loc150_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 817 \
    name p_loc151_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc151_load \
    op interface \
    ports { p_loc151_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 818 \
    name p_loc152_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc152_load \
    op interface \
    ports { p_loc152_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 819 \
    name p_loc153_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc153_load \
    op interface \
    ports { p_loc153_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 820 \
    name p_loc154_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc154_load \
    op interface \
    ports { p_loc154_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 821 \
    name p_loc155_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc155_load \
    op interface \
    ports { p_loc155_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 822 \
    name p_loc156_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc156_load \
    op interface \
    ports { p_loc156_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 823 \
    name p_loc157_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc157_load \
    op interface \
    ports { p_loc157_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 824 \
    name p_loc158_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc158_load \
    op interface \
    ports { p_loc158_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 825 \
    name p_loc159_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc159_load \
    op interface \
    ports { p_loc159_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 826 \
    name p_loc160_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc160_load \
    op interface \
    ports { p_loc160_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 827 \
    name p_loc161_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc161_load \
    op interface \
    ports { p_loc161_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 828 \
    name p_loc162_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc162_load \
    op interface \
    ports { p_loc162_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 829 \
    name p_loc163_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc163_load \
    op interface \
    ports { p_loc163_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 830 \
    name p_loc164_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc164_load \
    op interface \
    ports { p_loc164_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 831 \
    name p_loc165_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc165_load \
    op interface \
    ports { p_loc165_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 832 \
    name p_loc166_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc166_load \
    op interface \
    ports { p_loc166_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 833 \
    name p_loc167_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc167_load \
    op interface \
    ports { p_loc167_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 834 \
    name p_loc168_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc168_load \
    op interface \
    ports { p_loc168_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 835 \
    name p_loc169_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc169_load \
    op interface \
    ports { p_loc169_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 836 \
    name p_loc170_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc170_load \
    op interface \
    ports { p_loc170_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 837 \
    name p_loc171_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc171_load \
    op interface \
    ports { p_loc171_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 838 \
    name p_loc172_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc172_load \
    op interface \
    ports { p_loc172_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 839 \
    name p_loc173_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc173_load \
    op interface \
    ports { p_loc173_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 840 \
    name p_loc174_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc174_load \
    op interface \
    ports { p_loc174_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 841 \
    name p_loc175_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc175_load \
    op interface \
    ports { p_loc175_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 842 \
    name p_loc176_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc176_load \
    op interface \
    ports { p_loc176_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 843 \
    name p_loc177_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc177_load \
    op interface \
    ports { p_loc177_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 844 \
    name p_loc178_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc178_load \
    op interface \
    ports { p_loc178_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 845 \
    name p_loc179_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc179_load \
    op interface \
    ports { p_loc179_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 846 \
    name p_loc180_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc180_load \
    op interface \
    ports { p_loc180_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 847 \
    name p_loc181_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc181_load \
    op interface \
    ports { p_loc181_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 848 \
    name p_loc182_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc182_load \
    op interface \
    ports { p_loc182_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 849 \
    name p_loc183_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc183_load \
    op interface \
    ports { p_loc183_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 850 \
    name p_loc184_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc184_load \
    op interface \
    ports { p_loc184_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 851 \
    name p_loc185_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc185_load \
    op interface \
    ports { p_loc185_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 852 \
    name p_loc186_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc186_load \
    op interface \
    ports { p_loc186_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 853 \
    name p_loc187_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc187_load \
    op interface \
    ports { p_loc187_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 854 \
    name p_loc188_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc188_load \
    op interface \
    ports { p_loc188_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 855 \
    name p_loc189_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc189_load \
    op interface \
    ports { p_loc189_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 856 \
    name p_loc190_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc190_load \
    op interface \
    ports { p_loc190_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 857 \
    name p_loc191_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc191_load \
    op interface \
    ports { p_loc191_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 858 \
    name p_loc192_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc192_load \
    op interface \
    ports { p_loc192_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 859 \
    name p_loc193_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc193_load \
    op interface \
    ports { p_loc193_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 860 \
    name p_loc194_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc194_load \
    op interface \
    ports { p_loc194_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 861 \
    name p_loc195_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc195_load \
    op interface \
    ports { p_loc195_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 862 \
    name p_loc196_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc196_load \
    op interface \
    ports { p_loc196_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 863 \
    name p_loc197_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc197_load \
    op interface \
    ports { p_loc197_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 864 \
    name p_loc198_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc198_load \
    op interface \
    ports { p_loc198_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 865 \
    name p_loc199_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc199_load \
    op interface \
    ports { p_loc199_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 866 \
    name p_loc200_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc200_load \
    op interface \
    ports { p_loc200_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 867 \
    name p_loc201_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc201_load \
    op interface \
    ports { p_loc201_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 868 \
    name p_loc202_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc202_load \
    op interface \
    ports { p_loc202_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 869 \
    name p_loc203_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc203_load \
    op interface \
    ports { p_loc203_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 870 \
    name p_loc204_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc204_load \
    op interface \
    ports { p_loc204_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 871 \
    name p_loc205_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc205_load \
    op interface \
    ports { p_loc205_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 872 \
    name p_loc206_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc206_load \
    op interface \
    ports { p_loc206_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 873 \
    name p_loc207_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc207_load \
    op interface \
    ports { p_loc207_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 874 \
    name p_loc208_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc208_load \
    op interface \
    ports { p_loc208_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 875 \
    name p_loc209_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc209_load \
    op interface \
    ports { p_loc209_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 876 \
    name p_loc210_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc210_load \
    op interface \
    ports { p_loc210_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 877 \
    name p_loc211_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc211_load \
    op interface \
    ports { p_loc211_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 878 \
    name p_loc212_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc212_load \
    op interface \
    ports { p_loc212_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 879 \
    name p_loc213_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc213_load \
    op interface \
    ports { p_loc213_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 880 \
    name p_loc214_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc214_load \
    op interface \
    ports { p_loc214_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 881 \
    name p_loc215_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc215_load \
    op interface \
    ports { p_loc215_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 882 \
    name p_loc216_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc216_load \
    op interface \
    ports { p_loc216_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 883 \
    name p_loc217_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc217_load \
    op interface \
    ports { p_loc217_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 884 \
    name p_loc218_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc218_load \
    op interface \
    ports { p_loc218_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 885 \
    name p_loc219_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc219_load \
    op interface \
    ports { p_loc219_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 886 \
    name p_loc220_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc220_load \
    op interface \
    ports { p_loc220_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 887 \
    name p_loc221_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc221_load \
    op interface \
    ports { p_loc221_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 888 \
    name p_loc222_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc222_load \
    op interface \
    ports { p_loc222_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 889 \
    name p_loc223_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc223_load \
    op interface \
    ports { p_loc223_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 890 \
    name p_loc224_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc224_load \
    op interface \
    ports { p_loc224_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 891 \
    name p_loc225_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc225_load \
    op interface \
    ports { p_loc225_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 892 \
    name p_loc226_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc226_load \
    op interface \
    ports { p_loc226_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 893 \
    name p_loc227_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc227_load \
    op interface \
    ports { p_loc227_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 894 \
    name p_loc228_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc228_load \
    op interface \
    ports { p_loc228_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 895 \
    name p_loc229_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc229_load \
    op interface \
    ports { p_loc229_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 896 \
    name p_loc230_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc230_load \
    op interface \
    ports { p_loc230_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 897 \
    name p_loc231_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc231_load \
    op interface \
    ports { p_loc231_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 898 \
    name p_loc232_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc232_load \
    op interface \
    ports { p_loc232_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 899 \
    name p_loc233_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc233_load \
    op interface \
    ports { p_loc233_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 900 \
    name p_loc234_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc234_load \
    op interface \
    ports { p_loc234_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 901 \
    name p_loc235_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc235_load \
    op interface \
    ports { p_loc235_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 902 \
    name p_loc236_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc236_load \
    op interface \
    ports { p_loc236_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 903 \
    name p_loc237_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc237_load \
    op interface \
    ports { p_loc237_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 904 \
    name p_loc238_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc238_load \
    op interface \
    ports { p_loc238_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 905 \
    name p_loc239_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc239_load \
    op interface \
    ports { p_loc239_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 906 \
    name p_loc240_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc240_load \
    op interface \
    ports { p_loc240_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 907 \
    name p_loc241_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc241_load \
    op interface \
    ports { p_loc241_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 908 \
    name p_loc242_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc242_load \
    op interface \
    ports { p_loc242_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 909 \
    name p_loc243_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc243_load \
    op interface \
    ports { p_loc243_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 910 \
    name p_loc244_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc244_load \
    op interface \
    ports { p_loc244_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 911 \
    name p_loc245_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc245_load \
    op interface \
    ports { p_loc245_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 912 \
    name p_loc246_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc246_load \
    op interface \
    ports { p_loc246_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 913 \
    name p_loc247_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc247_load \
    op interface \
    ports { p_loc247_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 914 \
    name p_loc248_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc248_load \
    op interface \
    ports { p_loc248_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 915 \
    name p_loc249_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc249_load \
    op interface \
    ports { p_loc249_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 916 \
    name p_loc250_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc250_load \
    op interface \
    ports { p_loc250_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 917 \
    name p_loc251_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc251_load \
    op interface \
    ports { p_loc251_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 918 \
    name p_loc252_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc252_load \
    op interface \
    ports { p_loc252_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 919 \
    name p_loc253_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc253_load \
    op interface \
    ports { p_loc253_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 920 \
    name p_loc254_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc254_load \
    op interface \
    ports { p_loc254_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 921 \
    name p_loc255_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc255_load \
    op interface \
    ports { p_loc255_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 922 \
    name p_loc_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc_load \
    op interface \
    ports { p_loc_load { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 923 \
    name mean_1 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_mean_1 \
    op interface \
    ports { mean_1 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 924 \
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


