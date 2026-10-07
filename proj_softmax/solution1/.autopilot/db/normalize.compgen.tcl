# This script segment is generated automatically by AutoPilot

set name softmax_fadd_32ns_32ns_32_1_primitive_dsp_1
if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $name BINDTYPE {op} TYPE {fadd} IMPL {primitivedsp} LATENCY 0 ALLOW_PRAGMA 1
}


set name softmax_fdiv_32ns_32ns_32_15_no_dsp_1
if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $name BINDTYPE {op} TYPE {fdiv} IMPL {fabric} LATENCY 14 ALLOW_PRAGMA 1
}


set name softmax_fsqrt_32ns_32ns_32_15_no_dsp_1
if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $name BINDTYPE {op} TYPE {fsqrt} IMPL {fabric} LATENCY 14 ALLOW_PRAGMA 1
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
    id 931 \
    name p_loc129 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc129 \
    op interface \
    ports { p_loc129_dout { I 32 vector } p_loc129_empty_n { I 1 bit } p_loc129_read { O 1 bit } p_loc129_num_data_valid { I 3 vector } p_loc129_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 932 \
    name p_loc130 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc130 \
    op interface \
    ports { p_loc130_dout { I 32 vector } p_loc130_empty_n { I 1 bit } p_loc130_read { O 1 bit } p_loc130_num_data_valid { I 3 vector } p_loc130_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 933 \
    name p_loc131 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc131 \
    op interface \
    ports { p_loc131_dout { I 32 vector } p_loc131_empty_n { I 1 bit } p_loc131_read { O 1 bit } p_loc131_num_data_valid { I 3 vector } p_loc131_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 934 \
    name p_loc132 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc132 \
    op interface \
    ports { p_loc132_dout { I 32 vector } p_loc132_empty_n { I 1 bit } p_loc132_read { O 1 bit } p_loc132_num_data_valid { I 3 vector } p_loc132_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 935 \
    name p_loc133 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc133 \
    op interface \
    ports { p_loc133_dout { I 32 vector } p_loc133_empty_n { I 1 bit } p_loc133_read { O 1 bit } p_loc133_num_data_valid { I 3 vector } p_loc133_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 936 \
    name p_loc134 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc134 \
    op interface \
    ports { p_loc134_dout { I 32 vector } p_loc134_empty_n { I 1 bit } p_loc134_read { O 1 bit } p_loc134_num_data_valid { I 3 vector } p_loc134_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 937 \
    name p_loc135 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc135 \
    op interface \
    ports { p_loc135_dout { I 32 vector } p_loc135_empty_n { I 1 bit } p_loc135_read { O 1 bit } p_loc135_num_data_valid { I 3 vector } p_loc135_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 938 \
    name p_loc136 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc136 \
    op interface \
    ports { p_loc136_dout { I 32 vector } p_loc136_empty_n { I 1 bit } p_loc136_read { O 1 bit } p_loc136_num_data_valid { I 3 vector } p_loc136_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 939 \
    name p_loc137 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc137 \
    op interface \
    ports { p_loc137_dout { I 32 vector } p_loc137_empty_n { I 1 bit } p_loc137_read { O 1 bit } p_loc137_num_data_valid { I 3 vector } p_loc137_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 940 \
    name p_loc138 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc138 \
    op interface \
    ports { p_loc138_dout { I 32 vector } p_loc138_empty_n { I 1 bit } p_loc138_read { O 1 bit } p_loc138_num_data_valid { I 3 vector } p_loc138_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 941 \
    name p_loc139 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc139 \
    op interface \
    ports { p_loc139_dout { I 32 vector } p_loc139_empty_n { I 1 bit } p_loc139_read { O 1 bit } p_loc139_num_data_valid { I 3 vector } p_loc139_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 942 \
    name p_loc140 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc140 \
    op interface \
    ports { p_loc140_dout { I 32 vector } p_loc140_empty_n { I 1 bit } p_loc140_read { O 1 bit } p_loc140_num_data_valid { I 3 vector } p_loc140_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 943 \
    name p_loc141 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc141 \
    op interface \
    ports { p_loc141_dout { I 32 vector } p_loc141_empty_n { I 1 bit } p_loc141_read { O 1 bit } p_loc141_num_data_valid { I 3 vector } p_loc141_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 944 \
    name p_loc142 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc142 \
    op interface \
    ports { p_loc142_dout { I 32 vector } p_loc142_empty_n { I 1 bit } p_loc142_read { O 1 bit } p_loc142_num_data_valid { I 3 vector } p_loc142_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 945 \
    name p_loc143 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc143 \
    op interface \
    ports { p_loc143_dout { I 32 vector } p_loc143_empty_n { I 1 bit } p_loc143_read { O 1 bit } p_loc143_num_data_valid { I 3 vector } p_loc143_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 946 \
    name p_loc144 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc144 \
    op interface \
    ports { p_loc144_dout { I 32 vector } p_loc144_empty_n { I 1 bit } p_loc144_read { O 1 bit } p_loc144_num_data_valid { I 3 vector } p_loc144_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 947 \
    name p_loc145 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc145 \
    op interface \
    ports { p_loc145_dout { I 32 vector } p_loc145_empty_n { I 1 bit } p_loc145_read { O 1 bit } p_loc145_num_data_valid { I 3 vector } p_loc145_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 948 \
    name p_loc146 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc146 \
    op interface \
    ports { p_loc146_dout { I 32 vector } p_loc146_empty_n { I 1 bit } p_loc146_read { O 1 bit } p_loc146_num_data_valid { I 3 vector } p_loc146_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 949 \
    name p_loc147 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc147 \
    op interface \
    ports { p_loc147_dout { I 32 vector } p_loc147_empty_n { I 1 bit } p_loc147_read { O 1 bit } p_loc147_num_data_valid { I 3 vector } p_loc147_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 950 \
    name p_loc148 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc148 \
    op interface \
    ports { p_loc148_dout { I 32 vector } p_loc148_empty_n { I 1 bit } p_loc148_read { O 1 bit } p_loc148_num_data_valid { I 3 vector } p_loc148_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 951 \
    name p_loc149 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc149 \
    op interface \
    ports { p_loc149_dout { I 32 vector } p_loc149_empty_n { I 1 bit } p_loc149_read { O 1 bit } p_loc149_num_data_valid { I 3 vector } p_loc149_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 952 \
    name p_loc150 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc150 \
    op interface \
    ports { p_loc150_dout { I 32 vector } p_loc150_empty_n { I 1 bit } p_loc150_read { O 1 bit } p_loc150_num_data_valid { I 3 vector } p_loc150_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 953 \
    name p_loc151 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc151 \
    op interface \
    ports { p_loc151_dout { I 32 vector } p_loc151_empty_n { I 1 bit } p_loc151_read { O 1 bit } p_loc151_num_data_valid { I 3 vector } p_loc151_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 954 \
    name p_loc152 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc152 \
    op interface \
    ports { p_loc152_dout { I 32 vector } p_loc152_empty_n { I 1 bit } p_loc152_read { O 1 bit } p_loc152_num_data_valid { I 3 vector } p_loc152_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 955 \
    name p_loc153 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc153 \
    op interface \
    ports { p_loc153_dout { I 32 vector } p_loc153_empty_n { I 1 bit } p_loc153_read { O 1 bit } p_loc153_num_data_valid { I 3 vector } p_loc153_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 956 \
    name p_loc154 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc154 \
    op interface \
    ports { p_loc154_dout { I 32 vector } p_loc154_empty_n { I 1 bit } p_loc154_read { O 1 bit } p_loc154_num_data_valid { I 3 vector } p_loc154_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 957 \
    name p_loc155 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc155 \
    op interface \
    ports { p_loc155_dout { I 32 vector } p_loc155_empty_n { I 1 bit } p_loc155_read { O 1 bit } p_loc155_num_data_valid { I 3 vector } p_loc155_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 958 \
    name p_loc156 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc156 \
    op interface \
    ports { p_loc156_dout { I 32 vector } p_loc156_empty_n { I 1 bit } p_loc156_read { O 1 bit } p_loc156_num_data_valid { I 3 vector } p_loc156_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 959 \
    name p_loc157 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc157 \
    op interface \
    ports { p_loc157_dout { I 32 vector } p_loc157_empty_n { I 1 bit } p_loc157_read { O 1 bit } p_loc157_num_data_valid { I 3 vector } p_loc157_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 960 \
    name p_loc158 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc158 \
    op interface \
    ports { p_loc158_dout { I 32 vector } p_loc158_empty_n { I 1 bit } p_loc158_read { O 1 bit } p_loc158_num_data_valid { I 3 vector } p_loc158_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 961 \
    name p_loc159 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc159 \
    op interface \
    ports { p_loc159_dout { I 32 vector } p_loc159_empty_n { I 1 bit } p_loc159_read { O 1 bit } p_loc159_num_data_valid { I 3 vector } p_loc159_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 962 \
    name p_loc160 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc160 \
    op interface \
    ports { p_loc160_dout { I 32 vector } p_loc160_empty_n { I 1 bit } p_loc160_read { O 1 bit } p_loc160_num_data_valid { I 3 vector } p_loc160_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 963 \
    name p_loc161 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc161 \
    op interface \
    ports { p_loc161_dout { I 32 vector } p_loc161_empty_n { I 1 bit } p_loc161_read { O 1 bit } p_loc161_num_data_valid { I 3 vector } p_loc161_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 964 \
    name p_loc162 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc162 \
    op interface \
    ports { p_loc162_dout { I 32 vector } p_loc162_empty_n { I 1 bit } p_loc162_read { O 1 bit } p_loc162_num_data_valid { I 3 vector } p_loc162_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 965 \
    name p_loc163 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc163 \
    op interface \
    ports { p_loc163_dout { I 32 vector } p_loc163_empty_n { I 1 bit } p_loc163_read { O 1 bit } p_loc163_num_data_valid { I 3 vector } p_loc163_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 966 \
    name p_loc164 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc164 \
    op interface \
    ports { p_loc164_dout { I 32 vector } p_loc164_empty_n { I 1 bit } p_loc164_read { O 1 bit } p_loc164_num_data_valid { I 3 vector } p_loc164_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 967 \
    name p_loc165 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc165 \
    op interface \
    ports { p_loc165_dout { I 32 vector } p_loc165_empty_n { I 1 bit } p_loc165_read { O 1 bit } p_loc165_num_data_valid { I 3 vector } p_loc165_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 968 \
    name p_loc166 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc166 \
    op interface \
    ports { p_loc166_dout { I 32 vector } p_loc166_empty_n { I 1 bit } p_loc166_read { O 1 bit } p_loc166_num_data_valid { I 3 vector } p_loc166_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 969 \
    name p_loc167 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc167 \
    op interface \
    ports { p_loc167_dout { I 32 vector } p_loc167_empty_n { I 1 bit } p_loc167_read { O 1 bit } p_loc167_num_data_valid { I 3 vector } p_loc167_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 970 \
    name p_loc168 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc168 \
    op interface \
    ports { p_loc168_dout { I 32 vector } p_loc168_empty_n { I 1 bit } p_loc168_read { O 1 bit } p_loc168_num_data_valid { I 3 vector } p_loc168_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 971 \
    name p_loc169 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc169 \
    op interface \
    ports { p_loc169_dout { I 32 vector } p_loc169_empty_n { I 1 bit } p_loc169_read { O 1 bit } p_loc169_num_data_valid { I 3 vector } p_loc169_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 972 \
    name p_loc170 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc170 \
    op interface \
    ports { p_loc170_dout { I 32 vector } p_loc170_empty_n { I 1 bit } p_loc170_read { O 1 bit } p_loc170_num_data_valid { I 3 vector } p_loc170_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 973 \
    name p_loc171 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc171 \
    op interface \
    ports { p_loc171_dout { I 32 vector } p_loc171_empty_n { I 1 bit } p_loc171_read { O 1 bit } p_loc171_num_data_valid { I 3 vector } p_loc171_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 974 \
    name p_loc172 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc172 \
    op interface \
    ports { p_loc172_dout { I 32 vector } p_loc172_empty_n { I 1 bit } p_loc172_read { O 1 bit } p_loc172_num_data_valid { I 3 vector } p_loc172_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 975 \
    name p_loc173 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc173 \
    op interface \
    ports { p_loc173_dout { I 32 vector } p_loc173_empty_n { I 1 bit } p_loc173_read { O 1 bit } p_loc173_num_data_valid { I 3 vector } p_loc173_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 976 \
    name p_loc174 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc174 \
    op interface \
    ports { p_loc174_dout { I 32 vector } p_loc174_empty_n { I 1 bit } p_loc174_read { O 1 bit } p_loc174_num_data_valid { I 3 vector } p_loc174_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 977 \
    name p_loc175 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc175 \
    op interface \
    ports { p_loc175_dout { I 32 vector } p_loc175_empty_n { I 1 bit } p_loc175_read { O 1 bit } p_loc175_num_data_valid { I 3 vector } p_loc175_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 978 \
    name p_loc176 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc176 \
    op interface \
    ports { p_loc176_dout { I 32 vector } p_loc176_empty_n { I 1 bit } p_loc176_read { O 1 bit } p_loc176_num_data_valid { I 3 vector } p_loc176_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 979 \
    name p_loc177 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc177 \
    op interface \
    ports { p_loc177_dout { I 32 vector } p_loc177_empty_n { I 1 bit } p_loc177_read { O 1 bit } p_loc177_num_data_valid { I 3 vector } p_loc177_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 980 \
    name p_loc178 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc178 \
    op interface \
    ports { p_loc178_dout { I 32 vector } p_loc178_empty_n { I 1 bit } p_loc178_read { O 1 bit } p_loc178_num_data_valid { I 3 vector } p_loc178_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 981 \
    name p_loc179 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc179 \
    op interface \
    ports { p_loc179_dout { I 32 vector } p_loc179_empty_n { I 1 bit } p_loc179_read { O 1 bit } p_loc179_num_data_valid { I 3 vector } p_loc179_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 982 \
    name p_loc180 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc180 \
    op interface \
    ports { p_loc180_dout { I 32 vector } p_loc180_empty_n { I 1 bit } p_loc180_read { O 1 bit } p_loc180_num_data_valid { I 3 vector } p_loc180_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 983 \
    name p_loc181 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc181 \
    op interface \
    ports { p_loc181_dout { I 32 vector } p_loc181_empty_n { I 1 bit } p_loc181_read { O 1 bit } p_loc181_num_data_valid { I 3 vector } p_loc181_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 984 \
    name p_loc182 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc182 \
    op interface \
    ports { p_loc182_dout { I 32 vector } p_loc182_empty_n { I 1 bit } p_loc182_read { O 1 bit } p_loc182_num_data_valid { I 3 vector } p_loc182_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 985 \
    name p_loc183 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc183 \
    op interface \
    ports { p_loc183_dout { I 32 vector } p_loc183_empty_n { I 1 bit } p_loc183_read { O 1 bit } p_loc183_num_data_valid { I 3 vector } p_loc183_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 986 \
    name p_loc184 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc184 \
    op interface \
    ports { p_loc184_dout { I 32 vector } p_loc184_empty_n { I 1 bit } p_loc184_read { O 1 bit } p_loc184_num_data_valid { I 3 vector } p_loc184_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 987 \
    name p_loc185 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc185 \
    op interface \
    ports { p_loc185_dout { I 32 vector } p_loc185_empty_n { I 1 bit } p_loc185_read { O 1 bit } p_loc185_num_data_valid { I 3 vector } p_loc185_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 988 \
    name p_loc186 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc186 \
    op interface \
    ports { p_loc186_dout { I 32 vector } p_loc186_empty_n { I 1 bit } p_loc186_read { O 1 bit } p_loc186_num_data_valid { I 3 vector } p_loc186_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 989 \
    name p_loc187 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc187 \
    op interface \
    ports { p_loc187_dout { I 32 vector } p_loc187_empty_n { I 1 bit } p_loc187_read { O 1 bit } p_loc187_num_data_valid { I 3 vector } p_loc187_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 990 \
    name p_loc188 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc188 \
    op interface \
    ports { p_loc188_dout { I 32 vector } p_loc188_empty_n { I 1 bit } p_loc188_read { O 1 bit } p_loc188_num_data_valid { I 3 vector } p_loc188_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 991 \
    name p_loc189 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc189 \
    op interface \
    ports { p_loc189_dout { I 32 vector } p_loc189_empty_n { I 1 bit } p_loc189_read { O 1 bit } p_loc189_num_data_valid { I 3 vector } p_loc189_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 992 \
    name p_loc190 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc190 \
    op interface \
    ports { p_loc190_dout { I 32 vector } p_loc190_empty_n { I 1 bit } p_loc190_read { O 1 bit } p_loc190_num_data_valid { I 3 vector } p_loc190_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 993 \
    name p_loc191 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc191 \
    op interface \
    ports { p_loc191_dout { I 32 vector } p_loc191_empty_n { I 1 bit } p_loc191_read { O 1 bit } p_loc191_num_data_valid { I 3 vector } p_loc191_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 994 \
    name p_loc192 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc192 \
    op interface \
    ports { p_loc192_dout { I 32 vector } p_loc192_empty_n { I 1 bit } p_loc192_read { O 1 bit } p_loc192_num_data_valid { I 3 vector } p_loc192_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 995 \
    name p_loc193 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc193 \
    op interface \
    ports { p_loc193_dout { I 32 vector } p_loc193_empty_n { I 1 bit } p_loc193_read { O 1 bit } p_loc193_num_data_valid { I 3 vector } p_loc193_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 996 \
    name p_loc194 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc194 \
    op interface \
    ports { p_loc194_dout { I 32 vector } p_loc194_empty_n { I 1 bit } p_loc194_read { O 1 bit } p_loc194_num_data_valid { I 3 vector } p_loc194_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 997 \
    name p_loc195 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc195 \
    op interface \
    ports { p_loc195_dout { I 32 vector } p_loc195_empty_n { I 1 bit } p_loc195_read { O 1 bit } p_loc195_num_data_valid { I 3 vector } p_loc195_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 998 \
    name p_loc196 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc196 \
    op interface \
    ports { p_loc196_dout { I 32 vector } p_loc196_empty_n { I 1 bit } p_loc196_read { O 1 bit } p_loc196_num_data_valid { I 3 vector } p_loc196_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 999 \
    name p_loc197 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc197 \
    op interface \
    ports { p_loc197_dout { I 32 vector } p_loc197_empty_n { I 1 bit } p_loc197_read { O 1 bit } p_loc197_num_data_valid { I 3 vector } p_loc197_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1000 \
    name p_loc198 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc198 \
    op interface \
    ports { p_loc198_dout { I 32 vector } p_loc198_empty_n { I 1 bit } p_loc198_read { O 1 bit } p_loc198_num_data_valid { I 3 vector } p_loc198_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1001 \
    name p_loc199 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc199 \
    op interface \
    ports { p_loc199_dout { I 32 vector } p_loc199_empty_n { I 1 bit } p_loc199_read { O 1 bit } p_loc199_num_data_valid { I 3 vector } p_loc199_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1002 \
    name p_loc200 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc200 \
    op interface \
    ports { p_loc200_dout { I 32 vector } p_loc200_empty_n { I 1 bit } p_loc200_read { O 1 bit } p_loc200_num_data_valid { I 3 vector } p_loc200_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1003 \
    name p_loc201 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc201 \
    op interface \
    ports { p_loc201_dout { I 32 vector } p_loc201_empty_n { I 1 bit } p_loc201_read { O 1 bit } p_loc201_num_data_valid { I 3 vector } p_loc201_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1004 \
    name p_loc202 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc202 \
    op interface \
    ports { p_loc202_dout { I 32 vector } p_loc202_empty_n { I 1 bit } p_loc202_read { O 1 bit } p_loc202_num_data_valid { I 3 vector } p_loc202_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1005 \
    name p_loc203 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc203 \
    op interface \
    ports { p_loc203_dout { I 32 vector } p_loc203_empty_n { I 1 bit } p_loc203_read { O 1 bit } p_loc203_num_data_valid { I 3 vector } p_loc203_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1006 \
    name p_loc204 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc204 \
    op interface \
    ports { p_loc204_dout { I 32 vector } p_loc204_empty_n { I 1 bit } p_loc204_read { O 1 bit } p_loc204_num_data_valid { I 3 vector } p_loc204_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1007 \
    name p_loc205 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc205 \
    op interface \
    ports { p_loc205_dout { I 32 vector } p_loc205_empty_n { I 1 bit } p_loc205_read { O 1 bit } p_loc205_num_data_valid { I 3 vector } p_loc205_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1008 \
    name p_loc206 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc206 \
    op interface \
    ports { p_loc206_dout { I 32 vector } p_loc206_empty_n { I 1 bit } p_loc206_read { O 1 bit } p_loc206_num_data_valid { I 3 vector } p_loc206_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1009 \
    name p_loc207 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc207 \
    op interface \
    ports { p_loc207_dout { I 32 vector } p_loc207_empty_n { I 1 bit } p_loc207_read { O 1 bit } p_loc207_num_data_valid { I 3 vector } p_loc207_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1010 \
    name p_loc208 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc208 \
    op interface \
    ports { p_loc208_dout { I 32 vector } p_loc208_empty_n { I 1 bit } p_loc208_read { O 1 bit } p_loc208_num_data_valid { I 3 vector } p_loc208_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1011 \
    name p_loc209 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc209 \
    op interface \
    ports { p_loc209_dout { I 32 vector } p_loc209_empty_n { I 1 bit } p_loc209_read { O 1 bit } p_loc209_num_data_valid { I 3 vector } p_loc209_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1012 \
    name p_loc210 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc210 \
    op interface \
    ports { p_loc210_dout { I 32 vector } p_loc210_empty_n { I 1 bit } p_loc210_read { O 1 bit } p_loc210_num_data_valid { I 3 vector } p_loc210_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1013 \
    name p_loc211 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc211 \
    op interface \
    ports { p_loc211_dout { I 32 vector } p_loc211_empty_n { I 1 bit } p_loc211_read { O 1 bit } p_loc211_num_data_valid { I 3 vector } p_loc211_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1014 \
    name p_loc212 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc212 \
    op interface \
    ports { p_loc212_dout { I 32 vector } p_loc212_empty_n { I 1 bit } p_loc212_read { O 1 bit } p_loc212_num_data_valid { I 3 vector } p_loc212_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1015 \
    name p_loc213 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc213 \
    op interface \
    ports { p_loc213_dout { I 32 vector } p_loc213_empty_n { I 1 bit } p_loc213_read { O 1 bit } p_loc213_num_data_valid { I 3 vector } p_loc213_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1016 \
    name p_loc214 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc214 \
    op interface \
    ports { p_loc214_dout { I 32 vector } p_loc214_empty_n { I 1 bit } p_loc214_read { O 1 bit } p_loc214_num_data_valid { I 3 vector } p_loc214_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1017 \
    name p_loc215 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc215 \
    op interface \
    ports { p_loc215_dout { I 32 vector } p_loc215_empty_n { I 1 bit } p_loc215_read { O 1 bit } p_loc215_num_data_valid { I 3 vector } p_loc215_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1018 \
    name p_loc216 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc216 \
    op interface \
    ports { p_loc216_dout { I 32 vector } p_loc216_empty_n { I 1 bit } p_loc216_read { O 1 bit } p_loc216_num_data_valid { I 3 vector } p_loc216_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1019 \
    name p_loc217 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc217 \
    op interface \
    ports { p_loc217_dout { I 32 vector } p_loc217_empty_n { I 1 bit } p_loc217_read { O 1 bit } p_loc217_num_data_valid { I 3 vector } p_loc217_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1020 \
    name p_loc218 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc218 \
    op interface \
    ports { p_loc218_dout { I 32 vector } p_loc218_empty_n { I 1 bit } p_loc218_read { O 1 bit } p_loc218_num_data_valid { I 3 vector } p_loc218_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1021 \
    name p_loc219 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc219 \
    op interface \
    ports { p_loc219_dout { I 32 vector } p_loc219_empty_n { I 1 bit } p_loc219_read { O 1 bit } p_loc219_num_data_valid { I 3 vector } p_loc219_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1022 \
    name p_loc220 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc220 \
    op interface \
    ports { p_loc220_dout { I 32 vector } p_loc220_empty_n { I 1 bit } p_loc220_read { O 1 bit } p_loc220_num_data_valid { I 3 vector } p_loc220_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1023 \
    name p_loc221 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc221 \
    op interface \
    ports { p_loc221_dout { I 32 vector } p_loc221_empty_n { I 1 bit } p_loc221_read { O 1 bit } p_loc221_num_data_valid { I 3 vector } p_loc221_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1024 \
    name p_loc222 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc222 \
    op interface \
    ports { p_loc222_dout { I 32 vector } p_loc222_empty_n { I 1 bit } p_loc222_read { O 1 bit } p_loc222_num_data_valid { I 3 vector } p_loc222_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1025 \
    name p_loc223 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc223 \
    op interface \
    ports { p_loc223_dout { I 32 vector } p_loc223_empty_n { I 1 bit } p_loc223_read { O 1 bit } p_loc223_num_data_valid { I 3 vector } p_loc223_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1026 \
    name p_loc224 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc224 \
    op interface \
    ports { p_loc224_dout { I 32 vector } p_loc224_empty_n { I 1 bit } p_loc224_read { O 1 bit } p_loc224_num_data_valid { I 3 vector } p_loc224_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1027 \
    name p_loc225 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc225 \
    op interface \
    ports { p_loc225_dout { I 32 vector } p_loc225_empty_n { I 1 bit } p_loc225_read { O 1 bit } p_loc225_num_data_valid { I 3 vector } p_loc225_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1028 \
    name p_loc226 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc226 \
    op interface \
    ports { p_loc226_dout { I 32 vector } p_loc226_empty_n { I 1 bit } p_loc226_read { O 1 bit } p_loc226_num_data_valid { I 3 vector } p_loc226_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1029 \
    name p_loc227 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc227 \
    op interface \
    ports { p_loc227_dout { I 32 vector } p_loc227_empty_n { I 1 bit } p_loc227_read { O 1 bit } p_loc227_num_data_valid { I 3 vector } p_loc227_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1030 \
    name p_loc228 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc228 \
    op interface \
    ports { p_loc228_dout { I 32 vector } p_loc228_empty_n { I 1 bit } p_loc228_read { O 1 bit } p_loc228_num_data_valid { I 3 vector } p_loc228_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1031 \
    name p_loc229 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc229 \
    op interface \
    ports { p_loc229_dout { I 32 vector } p_loc229_empty_n { I 1 bit } p_loc229_read { O 1 bit } p_loc229_num_data_valid { I 3 vector } p_loc229_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1032 \
    name p_loc230 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc230 \
    op interface \
    ports { p_loc230_dout { I 32 vector } p_loc230_empty_n { I 1 bit } p_loc230_read { O 1 bit } p_loc230_num_data_valid { I 3 vector } p_loc230_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1033 \
    name p_loc231 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc231 \
    op interface \
    ports { p_loc231_dout { I 32 vector } p_loc231_empty_n { I 1 bit } p_loc231_read { O 1 bit } p_loc231_num_data_valid { I 3 vector } p_loc231_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1034 \
    name p_loc232 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc232 \
    op interface \
    ports { p_loc232_dout { I 32 vector } p_loc232_empty_n { I 1 bit } p_loc232_read { O 1 bit } p_loc232_num_data_valid { I 3 vector } p_loc232_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1035 \
    name p_loc233 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc233 \
    op interface \
    ports { p_loc233_dout { I 32 vector } p_loc233_empty_n { I 1 bit } p_loc233_read { O 1 bit } p_loc233_num_data_valid { I 3 vector } p_loc233_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1036 \
    name p_loc234 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc234 \
    op interface \
    ports { p_loc234_dout { I 32 vector } p_loc234_empty_n { I 1 bit } p_loc234_read { O 1 bit } p_loc234_num_data_valid { I 3 vector } p_loc234_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1037 \
    name p_loc235 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc235 \
    op interface \
    ports { p_loc235_dout { I 32 vector } p_loc235_empty_n { I 1 bit } p_loc235_read { O 1 bit } p_loc235_num_data_valid { I 3 vector } p_loc235_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1038 \
    name p_loc236 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc236 \
    op interface \
    ports { p_loc236_dout { I 32 vector } p_loc236_empty_n { I 1 bit } p_loc236_read { O 1 bit } p_loc236_num_data_valid { I 3 vector } p_loc236_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1039 \
    name p_loc237 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc237 \
    op interface \
    ports { p_loc237_dout { I 32 vector } p_loc237_empty_n { I 1 bit } p_loc237_read { O 1 bit } p_loc237_num_data_valid { I 3 vector } p_loc237_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1040 \
    name p_loc238 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc238 \
    op interface \
    ports { p_loc238_dout { I 32 vector } p_loc238_empty_n { I 1 bit } p_loc238_read { O 1 bit } p_loc238_num_data_valid { I 3 vector } p_loc238_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1041 \
    name p_loc239 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc239 \
    op interface \
    ports { p_loc239_dout { I 32 vector } p_loc239_empty_n { I 1 bit } p_loc239_read { O 1 bit } p_loc239_num_data_valid { I 3 vector } p_loc239_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1042 \
    name p_loc240 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc240 \
    op interface \
    ports { p_loc240_dout { I 32 vector } p_loc240_empty_n { I 1 bit } p_loc240_read { O 1 bit } p_loc240_num_data_valid { I 3 vector } p_loc240_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1043 \
    name p_loc241 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc241 \
    op interface \
    ports { p_loc241_dout { I 32 vector } p_loc241_empty_n { I 1 bit } p_loc241_read { O 1 bit } p_loc241_num_data_valid { I 3 vector } p_loc241_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1044 \
    name p_loc242 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc242 \
    op interface \
    ports { p_loc242_dout { I 32 vector } p_loc242_empty_n { I 1 bit } p_loc242_read { O 1 bit } p_loc242_num_data_valid { I 3 vector } p_loc242_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1045 \
    name p_loc243 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc243 \
    op interface \
    ports { p_loc243_dout { I 32 vector } p_loc243_empty_n { I 1 bit } p_loc243_read { O 1 bit } p_loc243_num_data_valid { I 3 vector } p_loc243_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1046 \
    name p_loc244 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc244 \
    op interface \
    ports { p_loc244_dout { I 32 vector } p_loc244_empty_n { I 1 bit } p_loc244_read { O 1 bit } p_loc244_num_data_valid { I 3 vector } p_loc244_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1047 \
    name p_loc245 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc245 \
    op interface \
    ports { p_loc245_dout { I 32 vector } p_loc245_empty_n { I 1 bit } p_loc245_read { O 1 bit } p_loc245_num_data_valid { I 3 vector } p_loc245_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1048 \
    name p_loc246 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc246 \
    op interface \
    ports { p_loc246_dout { I 32 vector } p_loc246_empty_n { I 1 bit } p_loc246_read { O 1 bit } p_loc246_num_data_valid { I 3 vector } p_loc246_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1049 \
    name p_loc247 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc247 \
    op interface \
    ports { p_loc247_dout { I 32 vector } p_loc247_empty_n { I 1 bit } p_loc247_read { O 1 bit } p_loc247_num_data_valid { I 3 vector } p_loc247_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1050 \
    name p_loc248 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc248 \
    op interface \
    ports { p_loc248_dout { I 32 vector } p_loc248_empty_n { I 1 bit } p_loc248_read { O 1 bit } p_loc248_num_data_valid { I 3 vector } p_loc248_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1051 \
    name p_loc249 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc249 \
    op interface \
    ports { p_loc249_dout { I 32 vector } p_loc249_empty_n { I 1 bit } p_loc249_read { O 1 bit } p_loc249_num_data_valid { I 3 vector } p_loc249_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1052 \
    name p_loc250 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc250 \
    op interface \
    ports { p_loc250_dout { I 32 vector } p_loc250_empty_n { I 1 bit } p_loc250_read { O 1 bit } p_loc250_num_data_valid { I 3 vector } p_loc250_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1053 \
    name p_loc251 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc251 \
    op interface \
    ports { p_loc251_dout { I 32 vector } p_loc251_empty_n { I 1 bit } p_loc251_read { O 1 bit } p_loc251_num_data_valid { I 3 vector } p_loc251_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1054 \
    name p_loc252 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc252 \
    op interface \
    ports { p_loc252_dout { I 32 vector } p_loc252_empty_n { I 1 bit } p_loc252_read { O 1 bit } p_loc252_num_data_valid { I 3 vector } p_loc252_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1055 \
    name p_loc253 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc253 \
    op interface \
    ports { p_loc253_dout { I 32 vector } p_loc253_empty_n { I 1 bit } p_loc253_read { O 1 bit } p_loc253_num_data_valid { I 3 vector } p_loc253_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1056 \
    name p_loc254 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc254 \
    op interface \
    ports { p_loc254_dout { I 32 vector } p_loc254_empty_n { I 1 bit } p_loc254_read { O 1 bit } p_loc254_num_data_valid { I 3 vector } p_loc254_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1057 \
    name p_loc255 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc255 \
    op interface \
    ports { p_loc255_dout { I 32 vector } p_loc255_empty_n { I 1 bit } p_loc255_read { O 1 bit } p_loc255_num_data_valid { I 3 vector } p_loc255_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1058 \
    name p_loc \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_loc \
    op interface \
    ports { p_loc_dout { I 32 vector } p_loc_empty_n { I 1 bit } p_loc_read { O 1 bit } p_loc_num_data_valid { I 3 vector } p_loc_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1059 \
    name mean \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_mean \
    op interface \
    ports { mean_dout { I 32 vector } mean_empty_n { I 1 bit } mean_read { O 1 bit } mean_num_data_valid { I 3 vector } mean_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 1060 \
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
    id 1061 \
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
    id 1062 \
    name out_r \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_out_r \
    op interface \
    ports { out_r_dout { I 64 vector } out_r_empty_n { I 1 bit } out_r_read { O 1 bit } out_r_num_data_valid { I 4 vector } out_r_fifo_cap { I 4 vector } } \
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
    ports { ap_start { I 1 bit } ap_ready { O 1 bit } ap_done { O 1 bit } ap_idle { O 1 bit } ap_continue { I 1 bit } } \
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


