# This script segment is generated automatically by AutoPilot

set name softmax_fsub_32ns_32ns_32_1_primitive_dsp_1
if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $name BINDTYPE {op} TYPE {fsub} IMPL {primitivedsp} LATENCY 0 ALLOW_PRAGMA 1
}


set name softmax_fmacc_32ns_32ns_32ns_1ns_32_3_primitive_dsp_1
if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $name BINDTYPE {op} TYPE {fmacc} IMPL {primitivedsp} LATENCY 2 ALLOW_PRAGMA 1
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
    id 401 \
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
    id 402 \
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
    id 403 \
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
    id 404 \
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
    id 405 \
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
    id 406 \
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
    id 407 \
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
    id 408 \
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
    id 409 \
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
    id 410 \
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
    id 411 \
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
    id 412 \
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
    id 413 \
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
    id 414 \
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
    id 415 \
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
    id 416 \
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
    id 417 \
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
    id 418 \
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
    id 419 \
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
    id 420 \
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
    id 421 \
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
    id 422 \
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
    id 423 \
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
    id 424 \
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
    id 425 \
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
    id 426 \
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
    id 427 \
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
    id 428 \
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
    id 429 \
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
    id 430 \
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
    id 431 \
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
    id 432 \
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
    id 433 \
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
    id 434 \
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
    id 435 \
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
    id 436 \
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
    id 437 \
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
    id 438 \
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
    id 439 \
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
    id 440 \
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
    id 441 \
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
    id 442 \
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
    id 443 \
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
    id 444 \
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
    id 445 \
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
    id 446 \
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
    id 447 \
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
    id 448 \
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
    id 449 \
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
    id 450 \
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
    id 451 \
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
    id 452 \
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
    id 453 \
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
    id 454 \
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
    id 455 \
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
    id 456 \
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
    id 457 \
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
    id 458 \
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
    id 459 \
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
    id 460 \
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
    id 461 \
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
    id 462 \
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
    id 463 \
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
    id 464 \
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
    id 465 \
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
    id 466 \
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
    id 467 \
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
    id 468 \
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
    id 469 \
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
    id 470 \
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
    id 471 \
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
    id 472 \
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
    id 473 \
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
    id 474 \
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
    id 475 \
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
    id 476 \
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
    id 477 \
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
    id 478 \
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
    id 479 \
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
    id 480 \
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
    id 481 \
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
    id 482 \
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
    id 483 \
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
    id 484 \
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
    id 485 \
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
    id 486 \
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
    id 487 \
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
    id 488 \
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
    id 489 \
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
    id 490 \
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
    id 491 \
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
    id 492 \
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
    id 493 \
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
    id 494 \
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
    id 495 \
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
    id 496 \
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
    id 497 \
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
    id 498 \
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
    id 499 \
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
    id 500 \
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
    id 501 \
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
    id 502 \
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
    id 503 \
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
    id 504 \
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
    id 505 \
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
    id 506 \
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
    id 507 \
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
    id 508 \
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
    id 509 \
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
    id 510 \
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
    id 511 \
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
    id 512 \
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
    id 513 \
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
    id 514 \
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
    id 515 \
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
    id 516 \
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
    id 517 \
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
    id 518 \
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
    id 519 \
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
    id 520 \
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
    id 521 \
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
    id 522 \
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
    id 523 \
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
    id 524 \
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
    id 525 \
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
    id 526 \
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
    id 527 \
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
    id 528 \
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
    id 529 \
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
    id 530 \
    name sum_sq_1_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_sum_sq_1_out \
    op interface \
    ports { sum_sq_1_out { O 32 vector } sum_sq_1_out_ap_vld { O 1 bit } } \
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


