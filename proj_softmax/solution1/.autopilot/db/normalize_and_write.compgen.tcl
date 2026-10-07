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
    id 672 \
    name local_in_0 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_0 \
    op interface \
    ports { local_in_0_dout { I 32 vector } local_in_0_empty_n { I 1 bit } local_in_0_read { O 1 bit } local_in_0_num_data_valid { I 3 vector } local_in_0_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 673 \
    name local_in_1 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_1 \
    op interface \
    ports { local_in_1_dout { I 32 vector } local_in_1_empty_n { I 1 bit } local_in_1_read { O 1 bit } local_in_1_num_data_valid { I 3 vector } local_in_1_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 674 \
    name local_in_2 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_2 \
    op interface \
    ports { local_in_2_dout { I 32 vector } local_in_2_empty_n { I 1 bit } local_in_2_read { O 1 bit } local_in_2_num_data_valid { I 3 vector } local_in_2_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 675 \
    name local_in_3 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_3 \
    op interface \
    ports { local_in_3_dout { I 32 vector } local_in_3_empty_n { I 1 bit } local_in_3_read { O 1 bit } local_in_3_num_data_valid { I 3 vector } local_in_3_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 676 \
    name local_in_4 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_4 \
    op interface \
    ports { local_in_4_dout { I 32 vector } local_in_4_empty_n { I 1 bit } local_in_4_read { O 1 bit } local_in_4_num_data_valid { I 3 vector } local_in_4_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 677 \
    name local_in_5 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_5 \
    op interface \
    ports { local_in_5_dout { I 32 vector } local_in_5_empty_n { I 1 bit } local_in_5_read { O 1 bit } local_in_5_num_data_valid { I 3 vector } local_in_5_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 678 \
    name local_in_6 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_6 \
    op interface \
    ports { local_in_6_dout { I 32 vector } local_in_6_empty_n { I 1 bit } local_in_6_read { O 1 bit } local_in_6_num_data_valid { I 3 vector } local_in_6_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 679 \
    name local_in_7 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_7 \
    op interface \
    ports { local_in_7_dout { I 32 vector } local_in_7_empty_n { I 1 bit } local_in_7_read { O 1 bit } local_in_7_num_data_valid { I 3 vector } local_in_7_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 680 \
    name local_in_8 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_8 \
    op interface \
    ports { local_in_8_dout { I 32 vector } local_in_8_empty_n { I 1 bit } local_in_8_read { O 1 bit } local_in_8_num_data_valid { I 3 vector } local_in_8_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 681 \
    name local_in_9 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_9 \
    op interface \
    ports { local_in_9_dout { I 32 vector } local_in_9_empty_n { I 1 bit } local_in_9_read { O 1 bit } local_in_9_num_data_valid { I 3 vector } local_in_9_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 682 \
    name local_in_10 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_10 \
    op interface \
    ports { local_in_10_dout { I 32 vector } local_in_10_empty_n { I 1 bit } local_in_10_read { O 1 bit } local_in_10_num_data_valid { I 3 vector } local_in_10_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 683 \
    name local_in_11 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_11 \
    op interface \
    ports { local_in_11_dout { I 32 vector } local_in_11_empty_n { I 1 bit } local_in_11_read { O 1 bit } local_in_11_num_data_valid { I 3 vector } local_in_11_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 684 \
    name local_in_12 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_12 \
    op interface \
    ports { local_in_12_dout { I 32 vector } local_in_12_empty_n { I 1 bit } local_in_12_read { O 1 bit } local_in_12_num_data_valid { I 3 vector } local_in_12_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 685 \
    name local_in_13 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_13 \
    op interface \
    ports { local_in_13_dout { I 32 vector } local_in_13_empty_n { I 1 bit } local_in_13_read { O 1 bit } local_in_13_num_data_valid { I 3 vector } local_in_13_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 686 \
    name local_in_14 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_14 \
    op interface \
    ports { local_in_14_dout { I 32 vector } local_in_14_empty_n { I 1 bit } local_in_14_read { O 1 bit } local_in_14_num_data_valid { I 3 vector } local_in_14_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 687 \
    name local_in_15 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_15 \
    op interface \
    ports { local_in_15_dout { I 32 vector } local_in_15_empty_n { I 1 bit } local_in_15_read { O 1 bit } local_in_15_num_data_valid { I 3 vector } local_in_15_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 688 \
    name local_in_16 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_16 \
    op interface \
    ports { local_in_16_dout { I 32 vector } local_in_16_empty_n { I 1 bit } local_in_16_read { O 1 bit } local_in_16_num_data_valid { I 3 vector } local_in_16_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 689 \
    name local_in_17 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_17 \
    op interface \
    ports { local_in_17_dout { I 32 vector } local_in_17_empty_n { I 1 bit } local_in_17_read { O 1 bit } local_in_17_num_data_valid { I 3 vector } local_in_17_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 690 \
    name local_in_18 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_18 \
    op interface \
    ports { local_in_18_dout { I 32 vector } local_in_18_empty_n { I 1 bit } local_in_18_read { O 1 bit } local_in_18_num_data_valid { I 3 vector } local_in_18_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 691 \
    name local_in_19 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_19 \
    op interface \
    ports { local_in_19_dout { I 32 vector } local_in_19_empty_n { I 1 bit } local_in_19_read { O 1 bit } local_in_19_num_data_valid { I 3 vector } local_in_19_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 692 \
    name local_in_20 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_20 \
    op interface \
    ports { local_in_20_dout { I 32 vector } local_in_20_empty_n { I 1 bit } local_in_20_read { O 1 bit } local_in_20_num_data_valid { I 3 vector } local_in_20_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 693 \
    name local_in_21 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_21 \
    op interface \
    ports { local_in_21_dout { I 32 vector } local_in_21_empty_n { I 1 bit } local_in_21_read { O 1 bit } local_in_21_num_data_valid { I 3 vector } local_in_21_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 694 \
    name local_in_22 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_22 \
    op interface \
    ports { local_in_22_dout { I 32 vector } local_in_22_empty_n { I 1 bit } local_in_22_read { O 1 bit } local_in_22_num_data_valid { I 3 vector } local_in_22_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 695 \
    name local_in_23 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_23 \
    op interface \
    ports { local_in_23_dout { I 32 vector } local_in_23_empty_n { I 1 bit } local_in_23_read { O 1 bit } local_in_23_num_data_valid { I 3 vector } local_in_23_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 696 \
    name local_in_24 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_24 \
    op interface \
    ports { local_in_24_dout { I 32 vector } local_in_24_empty_n { I 1 bit } local_in_24_read { O 1 bit } local_in_24_num_data_valid { I 3 vector } local_in_24_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 697 \
    name local_in_25 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_25 \
    op interface \
    ports { local_in_25_dout { I 32 vector } local_in_25_empty_n { I 1 bit } local_in_25_read { O 1 bit } local_in_25_num_data_valid { I 3 vector } local_in_25_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 698 \
    name local_in_26 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_26 \
    op interface \
    ports { local_in_26_dout { I 32 vector } local_in_26_empty_n { I 1 bit } local_in_26_read { O 1 bit } local_in_26_num_data_valid { I 3 vector } local_in_26_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 699 \
    name local_in_27 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_27 \
    op interface \
    ports { local_in_27_dout { I 32 vector } local_in_27_empty_n { I 1 bit } local_in_27_read { O 1 bit } local_in_27_num_data_valid { I 3 vector } local_in_27_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 700 \
    name local_in_28 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_28 \
    op interface \
    ports { local_in_28_dout { I 32 vector } local_in_28_empty_n { I 1 bit } local_in_28_read { O 1 bit } local_in_28_num_data_valid { I 3 vector } local_in_28_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 701 \
    name local_in_29 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_29 \
    op interface \
    ports { local_in_29_dout { I 32 vector } local_in_29_empty_n { I 1 bit } local_in_29_read { O 1 bit } local_in_29_num_data_valid { I 3 vector } local_in_29_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 702 \
    name local_in_30 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_30 \
    op interface \
    ports { local_in_30_dout { I 32 vector } local_in_30_empty_n { I 1 bit } local_in_30_read { O 1 bit } local_in_30_num_data_valid { I 3 vector } local_in_30_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 703 \
    name local_in_31 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_31 \
    op interface \
    ports { local_in_31_dout { I 32 vector } local_in_31_empty_n { I 1 bit } local_in_31_read { O 1 bit } local_in_31_num_data_valid { I 3 vector } local_in_31_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 704 \
    name local_in_32 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_32 \
    op interface \
    ports { local_in_32_dout { I 32 vector } local_in_32_empty_n { I 1 bit } local_in_32_read { O 1 bit } local_in_32_num_data_valid { I 3 vector } local_in_32_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 705 \
    name local_in_33 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_33 \
    op interface \
    ports { local_in_33_dout { I 32 vector } local_in_33_empty_n { I 1 bit } local_in_33_read { O 1 bit } local_in_33_num_data_valid { I 3 vector } local_in_33_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 706 \
    name local_in_34 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_34 \
    op interface \
    ports { local_in_34_dout { I 32 vector } local_in_34_empty_n { I 1 bit } local_in_34_read { O 1 bit } local_in_34_num_data_valid { I 3 vector } local_in_34_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 707 \
    name local_in_35 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_35 \
    op interface \
    ports { local_in_35_dout { I 32 vector } local_in_35_empty_n { I 1 bit } local_in_35_read { O 1 bit } local_in_35_num_data_valid { I 3 vector } local_in_35_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 708 \
    name local_in_36 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_36 \
    op interface \
    ports { local_in_36_dout { I 32 vector } local_in_36_empty_n { I 1 bit } local_in_36_read { O 1 bit } local_in_36_num_data_valid { I 3 vector } local_in_36_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 709 \
    name local_in_37 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_37 \
    op interface \
    ports { local_in_37_dout { I 32 vector } local_in_37_empty_n { I 1 bit } local_in_37_read { O 1 bit } local_in_37_num_data_valid { I 3 vector } local_in_37_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 710 \
    name local_in_38 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_38 \
    op interface \
    ports { local_in_38_dout { I 32 vector } local_in_38_empty_n { I 1 bit } local_in_38_read { O 1 bit } local_in_38_num_data_valid { I 3 vector } local_in_38_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 711 \
    name local_in_39 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_39 \
    op interface \
    ports { local_in_39_dout { I 32 vector } local_in_39_empty_n { I 1 bit } local_in_39_read { O 1 bit } local_in_39_num_data_valid { I 3 vector } local_in_39_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 712 \
    name local_in_40 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_40 \
    op interface \
    ports { local_in_40_dout { I 32 vector } local_in_40_empty_n { I 1 bit } local_in_40_read { O 1 bit } local_in_40_num_data_valid { I 3 vector } local_in_40_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 713 \
    name local_in_41 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_41 \
    op interface \
    ports { local_in_41_dout { I 32 vector } local_in_41_empty_n { I 1 bit } local_in_41_read { O 1 bit } local_in_41_num_data_valid { I 3 vector } local_in_41_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 714 \
    name local_in_42 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_42 \
    op interface \
    ports { local_in_42_dout { I 32 vector } local_in_42_empty_n { I 1 bit } local_in_42_read { O 1 bit } local_in_42_num_data_valid { I 3 vector } local_in_42_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 715 \
    name local_in_43 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_43 \
    op interface \
    ports { local_in_43_dout { I 32 vector } local_in_43_empty_n { I 1 bit } local_in_43_read { O 1 bit } local_in_43_num_data_valid { I 3 vector } local_in_43_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 716 \
    name local_in_44 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_44 \
    op interface \
    ports { local_in_44_dout { I 32 vector } local_in_44_empty_n { I 1 bit } local_in_44_read { O 1 bit } local_in_44_num_data_valid { I 3 vector } local_in_44_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 717 \
    name local_in_45 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_45 \
    op interface \
    ports { local_in_45_dout { I 32 vector } local_in_45_empty_n { I 1 bit } local_in_45_read { O 1 bit } local_in_45_num_data_valid { I 3 vector } local_in_45_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 718 \
    name local_in_46 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_46 \
    op interface \
    ports { local_in_46_dout { I 32 vector } local_in_46_empty_n { I 1 bit } local_in_46_read { O 1 bit } local_in_46_num_data_valid { I 3 vector } local_in_46_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 719 \
    name local_in_47 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_47 \
    op interface \
    ports { local_in_47_dout { I 32 vector } local_in_47_empty_n { I 1 bit } local_in_47_read { O 1 bit } local_in_47_num_data_valid { I 3 vector } local_in_47_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 720 \
    name local_in_48 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_48 \
    op interface \
    ports { local_in_48_dout { I 32 vector } local_in_48_empty_n { I 1 bit } local_in_48_read { O 1 bit } local_in_48_num_data_valid { I 3 vector } local_in_48_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 721 \
    name local_in_49 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_49 \
    op interface \
    ports { local_in_49_dout { I 32 vector } local_in_49_empty_n { I 1 bit } local_in_49_read { O 1 bit } local_in_49_num_data_valid { I 3 vector } local_in_49_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 722 \
    name local_in_50 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_50 \
    op interface \
    ports { local_in_50_dout { I 32 vector } local_in_50_empty_n { I 1 bit } local_in_50_read { O 1 bit } local_in_50_num_data_valid { I 3 vector } local_in_50_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 723 \
    name local_in_51 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_51 \
    op interface \
    ports { local_in_51_dout { I 32 vector } local_in_51_empty_n { I 1 bit } local_in_51_read { O 1 bit } local_in_51_num_data_valid { I 3 vector } local_in_51_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 724 \
    name local_in_52 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_52 \
    op interface \
    ports { local_in_52_dout { I 32 vector } local_in_52_empty_n { I 1 bit } local_in_52_read { O 1 bit } local_in_52_num_data_valid { I 3 vector } local_in_52_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 725 \
    name local_in_53 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_53 \
    op interface \
    ports { local_in_53_dout { I 32 vector } local_in_53_empty_n { I 1 bit } local_in_53_read { O 1 bit } local_in_53_num_data_valid { I 3 vector } local_in_53_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 726 \
    name local_in_54 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_54 \
    op interface \
    ports { local_in_54_dout { I 32 vector } local_in_54_empty_n { I 1 bit } local_in_54_read { O 1 bit } local_in_54_num_data_valid { I 3 vector } local_in_54_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 727 \
    name local_in_55 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_55 \
    op interface \
    ports { local_in_55_dout { I 32 vector } local_in_55_empty_n { I 1 bit } local_in_55_read { O 1 bit } local_in_55_num_data_valid { I 3 vector } local_in_55_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 728 \
    name local_in_56 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_56 \
    op interface \
    ports { local_in_56_dout { I 32 vector } local_in_56_empty_n { I 1 bit } local_in_56_read { O 1 bit } local_in_56_num_data_valid { I 3 vector } local_in_56_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 729 \
    name local_in_57 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_57 \
    op interface \
    ports { local_in_57_dout { I 32 vector } local_in_57_empty_n { I 1 bit } local_in_57_read { O 1 bit } local_in_57_num_data_valid { I 3 vector } local_in_57_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 730 \
    name local_in_58 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_58 \
    op interface \
    ports { local_in_58_dout { I 32 vector } local_in_58_empty_n { I 1 bit } local_in_58_read { O 1 bit } local_in_58_num_data_valid { I 3 vector } local_in_58_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 731 \
    name local_in_59 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_59 \
    op interface \
    ports { local_in_59_dout { I 32 vector } local_in_59_empty_n { I 1 bit } local_in_59_read { O 1 bit } local_in_59_num_data_valid { I 3 vector } local_in_59_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 732 \
    name local_in_60 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_60 \
    op interface \
    ports { local_in_60_dout { I 32 vector } local_in_60_empty_n { I 1 bit } local_in_60_read { O 1 bit } local_in_60_num_data_valid { I 3 vector } local_in_60_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 733 \
    name local_in_61 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_61 \
    op interface \
    ports { local_in_61_dout { I 32 vector } local_in_61_empty_n { I 1 bit } local_in_61_read { O 1 bit } local_in_61_num_data_valid { I 3 vector } local_in_61_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 734 \
    name local_in_62 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_62 \
    op interface \
    ports { local_in_62_dout { I 32 vector } local_in_62_empty_n { I 1 bit } local_in_62_read { O 1 bit } local_in_62_num_data_valid { I 3 vector } local_in_62_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 735 \
    name local_in_63 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_63 \
    op interface \
    ports { local_in_63_dout { I 32 vector } local_in_63_empty_n { I 1 bit } local_in_63_read { O 1 bit } local_in_63_num_data_valid { I 3 vector } local_in_63_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 736 \
    name local_in_64 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_64 \
    op interface \
    ports { local_in_64_dout { I 32 vector } local_in_64_empty_n { I 1 bit } local_in_64_read { O 1 bit } local_in_64_num_data_valid { I 3 vector } local_in_64_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 737 \
    name local_in_65 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_65 \
    op interface \
    ports { local_in_65_dout { I 32 vector } local_in_65_empty_n { I 1 bit } local_in_65_read { O 1 bit } local_in_65_num_data_valid { I 3 vector } local_in_65_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 738 \
    name local_in_66 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_66 \
    op interface \
    ports { local_in_66_dout { I 32 vector } local_in_66_empty_n { I 1 bit } local_in_66_read { O 1 bit } local_in_66_num_data_valid { I 3 vector } local_in_66_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 739 \
    name local_in_67 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_67 \
    op interface \
    ports { local_in_67_dout { I 32 vector } local_in_67_empty_n { I 1 bit } local_in_67_read { O 1 bit } local_in_67_num_data_valid { I 3 vector } local_in_67_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 740 \
    name local_in_68 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_68 \
    op interface \
    ports { local_in_68_dout { I 32 vector } local_in_68_empty_n { I 1 bit } local_in_68_read { O 1 bit } local_in_68_num_data_valid { I 3 vector } local_in_68_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 741 \
    name local_in_69 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_69 \
    op interface \
    ports { local_in_69_dout { I 32 vector } local_in_69_empty_n { I 1 bit } local_in_69_read { O 1 bit } local_in_69_num_data_valid { I 3 vector } local_in_69_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 742 \
    name local_in_70 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_70 \
    op interface \
    ports { local_in_70_dout { I 32 vector } local_in_70_empty_n { I 1 bit } local_in_70_read { O 1 bit } local_in_70_num_data_valid { I 3 vector } local_in_70_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 743 \
    name local_in_71 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_71 \
    op interface \
    ports { local_in_71_dout { I 32 vector } local_in_71_empty_n { I 1 bit } local_in_71_read { O 1 bit } local_in_71_num_data_valid { I 3 vector } local_in_71_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 744 \
    name local_in_72 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_72 \
    op interface \
    ports { local_in_72_dout { I 32 vector } local_in_72_empty_n { I 1 bit } local_in_72_read { O 1 bit } local_in_72_num_data_valid { I 3 vector } local_in_72_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 745 \
    name local_in_73 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_73 \
    op interface \
    ports { local_in_73_dout { I 32 vector } local_in_73_empty_n { I 1 bit } local_in_73_read { O 1 bit } local_in_73_num_data_valid { I 3 vector } local_in_73_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 746 \
    name local_in_74 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_74 \
    op interface \
    ports { local_in_74_dout { I 32 vector } local_in_74_empty_n { I 1 bit } local_in_74_read { O 1 bit } local_in_74_num_data_valid { I 3 vector } local_in_74_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 747 \
    name local_in_75 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_75 \
    op interface \
    ports { local_in_75_dout { I 32 vector } local_in_75_empty_n { I 1 bit } local_in_75_read { O 1 bit } local_in_75_num_data_valid { I 3 vector } local_in_75_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 748 \
    name local_in_76 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_76 \
    op interface \
    ports { local_in_76_dout { I 32 vector } local_in_76_empty_n { I 1 bit } local_in_76_read { O 1 bit } local_in_76_num_data_valid { I 3 vector } local_in_76_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 749 \
    name local_in_77 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_77 \
    op interface \
    ports { local_in_77_dout { I 32 vector } local_in_77_empty_n { I 1 bit } local_in_77_read { O 1 bit } local_in_77_num_data_valid { I 3 vector } local_in_77_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 750 \
    name local_in_78 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_78 \
    op interface \
    ports { local_in_78_dout { I 32 vector } local_in_78_empty_n { I 1 bit } local_in_78_read { O 1 bit } local_in_78_num_data_valid { I 3 vector } local_in_78_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 751 \
    name local_in_79 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_79 \
    op interface \
    ports { local_in_79_dout { I 32 vector } local_in_79_empty_n { I 1 bit } local_in_79_read { O 1 bit } local_in_79_num_data_valid { I 3 vector } local_in_79_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 752 \
    name local_in_80 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_80 \
    op interface \
    ports { local_in_80_dout { I 32 vector } local_in_80_empty_n { I 1 bit } local_in_80_read { O 1 bit } local_in_80_num_data_valid { I 3 vector } local_in_80_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 753 \
    name local_in_81 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_81 \
    op interface \
    ports { local_in_81_dout { I 32 vector } local_in_81_empty_n { I 1 bit } local_in_81_read { O 1 bit } local_in_81_num_data_valid { I 3 vector } local_in_81_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 754 \
    name local_in_82 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_82 \
    op interface \
    ports { local_in_82_dout { I 32 vector } local_in_82_empty_n { I 1 bit } local_in_82_read { O 1 bit } local_in_82_num_data_valid { I 3 vector } local_in_82_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 755 \
    name local_in_83 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_83 \
    op interface \
    ports { local_in_83_dout { I 32 vector } local_in_83_empty_n { I 1 bit } local_in_83_read { O 1 bit } local_in_83_num_data_valid { I 3 vector } local_in_83_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 756 \
    name local_in_84 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_84 \
    op interface \
    ports { local_in_84_dout { I 32 vector } local_in_84_empty_n { I 1 bit } local_in_84_read { O 1 bit } local_in_84_num_data_valid { I 3 vector } local_in_84_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 757 \
    name local_in_85 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_85 \
    op interface \
    ports { local_in_85_dout { I 32 vector } local_in_85_empty_n { I 1 bit } local_in_85_read { O 1 bit } local_in_85_num_data_valid { I 3 vector } local_in_85_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 758 \
    name local_in_86 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_86 \
    op interface \
    ports { local_in_86_dout { I 32 vector } local_in_86_empty_n { I 1 bit } local_in_86_read { O 1 bit } local_in_86_num_data_valid { I 3 vector } local_in_86_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 759 \
    name local_in_87 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_87 \
    op interface \
    ports { local_in_87_dout { I 32 vector } local_in_87_empty_n { I 1 bit } local_in_87_read { O 1 bit } local_in_87_num_data_valid { I 3 vector } local_in_87_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 760 \
    name local_in_88 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_88 \
    op interface \
    ports { local_in_88_dout { I 32 vector } local_in_88_empty_n { I 1 bit } local_in_88_read { O 1 bit } local_in_88_num_data_valid { I 3 vector } local_in_88_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 761 \
    name local_in_89 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_89 \
    op interface \
    ports { local_in_89_dout { I 32 vector } local_in_89_empty_n { I 1 bit } local_in_89_read { O 1 bit } local_in_89_num_data_valid { I 3 vector } local_in_89_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 762 \
    name local_in_90 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_90 \
    op interface \
    ports { local_in_90_dout { I 32 vector } local_in_90_empty_n { I 1 bit } local_in_90_read { O 1 bit } local_in_90_num_data_valid { I 3 vector } local_in_90_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 763 \
    name local_in_91 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_91 \
    op interface \
    ports { local_in_91_dout { I 32 vector } local_in_91_empty_n { I 1 bit } local_in_91_read { O 1 bit } local_in_91_num_data_valid { I 3 vector } local_in_91_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 764 \
    name local_in_92 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_92 \
    op interface \
    ports { local_in_92_dout { I 32 vector } local_in_92_empty_n { I 1 bit } local_in_92_read { O 1 bit } local_in_92_num_data_valid { I 3 vector } local_in_92_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 765 \
    name local_in_93 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_93 \
    op interface \
    ports { local_in_93_dout { I 32 vector } local_in_93_empty_n { I 1 bit } local_in_93_read { O 1 bit } local_in_93_num_data_valid { I 3 vector } local_in_93_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 766 \
    name local_in_94 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_94 \
    op interface \
    ports { local_in_94_dout { I 32 vector } local_in_94_empty_n { I 1 bit } local_in_94_read { O 1 bit } local_in_94_num_data_valid { I 3 vector } local_in_94_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 767 \
    name local_in_95 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_95 \
    op interface \
    ports { local_in_95_dout { I 32 vector } local_in_95_empty_n { I 1 bit } local_in_95_read { O 1 bit } local_in_95_num_data_valid { I 3 vector } local_in_95_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 768 \
    name local_in_96 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_96 \
    op interface \
    ports { local_in_96_dout { I 32 vector } local_in_96_empty_n { I 1 bit } local_in_96_read { O 1 bit } local_in_96_num_data_valid { I 3 vector } local_in_96_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 769 \
    name local_in_97 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_97 \
    op interface \
    ports { local_in_97_dout { I 32 vector } local_in_97_empty_n { I 1 bit } local_in_97_read { O 1 bit } local_in_97_num_data_valid { I 3 vector } local_in_97_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 770 \
    name local_in_98 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_98 \
    op interface \
    ports { local_in_98_dout { I 32 vector } local_in_98_empty_n { I 1 bit } local_in_98_read { O 1 bit } local_in_98_num_data_valid { I 3 vector } local_in_98_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 771 \
    name local_in_99 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_99 \
    op interface \
    ports { local_in_99_dout { I 32 vector } local_in_99_empty_n { I 1 bit } local_in_99_read { O 1 bit } local_in_99_num_data_valid { I 3 vector } local_in_99_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 772 \
    name local_in_100 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_100 \
    op interface \
    ports { local_in_100_dout { I 32 vector } local_in_100_empty_n { I 1 bit } local_in_100_read { O 1 bit } local_in_100_num_data_valid { I 3 vector } local_in_100_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 773 \
    name local_in_101 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_101 \
    op interface \
    ports { local_in_101_dout { I 32 vector } local_in_101_empty_n { I 1 bit } local_in_101_read { O 1 bit } local_in_101_num_data_valid { I 3 vector } local_in_101_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 774 \
    name local_in_102 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_102 \
    op interface \
    ports { local_in_102_dout { I 32 vector } local_in_102_empty_n { I 1 bit } local_in_102_read { O 1 bit } local_in_102_num_data_valid { I 3 vector } local_in_102_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 775 \
    name local_in_103 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_103 \
    op interface \
    ports { local_in_103_dout { I 32 vector } local_in_103_empty_n { I 1 bit } local_in_103_read { O 1 bit } local_in_103_num_data_valid { I 3 vector } local_in_103_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 776 \
    name local_in_104 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_104 \
    op interface \
    ports { local_in_104_dout { I 32 vector } local_in_104_empty_n { I 1 bit } local_in_104_read { O 1 bit } local_in_104_num_data_valid { I 3 vector } local_in_104_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 777 \
    name local_in_105 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_105 \
    op interface \
    ports { local_in_105_dout { I 32 vector } local_in_105_empty_n { I 1 bit } local_in_105_read { O 1 bit } local_in_105_num_data_valid { I 3 vector } local_in_105_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 778 \
    name local_in_106 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_106 \
    op interface \
    ports { local_in_106_dout { I 32 vector } local_in_106_empty_n { I 1 bit } local_in_106_read { O 1 bit } local_in_106_num_data_valid { I 3 vector } local_in_106_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 779 \
    name local_in_107 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_107 \
    op interface \
    ports { local_in_107_dout { I 32 vector } local_in_107_empty_n { I 1 bit } local_in_107_read { O 1 bit } local_in_107_num_data_valid { I 3 vector } local_in_107_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 780 \
    name local_in_108 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_108 \
    op interface \
    ports { local_in_108_dout { I 32 vector } local_in_108_empty_n { I 1 bit } local_in_108_read { O 1 bit } local_in_108_num_data_valid { I 3 vector } local_in_108_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 781 \
    name local_in_109 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_109 \
    op interface \
    ports { local_in_109_dout { I 32 vector } local_in_109_empty_n { I 1 bit } local_in_109_read { O 1 bit } local_in_109_num_data_valid { I 3 vector } local_in_109_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 782 \
    name local_in_110 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_110 \
    op interface \
    ports { local_in_110_dout { I 32 vector } local_in_110_empty_n { I 1 bit } local_in_110_read { O 1 bit } local_in_110_num_data_valid { I 3 vector } local_in_110_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 783 \
    name local_in_111 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_111 \
    op interface \
    ports { local_in_111_dout { I 32 vector } local_in_111_empty_n { I 1 bit } local_in_111_read { O 1 bit } local_in_111_num_data_valid { I 3 vector } local_in_111_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 784 \
    name local_in_112 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_112 \
    op interface \
    ports { local_in_112_dout { I 32 vector } local_in_112_empty_n { I 1 bit } local_in_112_read { O 1 bit } local_in_112_num_data_valid { I 3 vector } local_in_112_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 785 \
    name local_in_113 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_113 \
    op interface \
    ports { local_in_113_dout { I 32 vector } local_in_113_empty_n { I 1 bit } local_in_113_read { O 1 bit } local_in_113_num_data_valid { I 3 vector } local_in_113_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 786 \
    name local_in_114 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_114 \
    op interface \
    ports { local_in_114_dout { I 32 vector } local_in_114_empty_n { I 1 bit } local_in_114_read { O 1 bit } local_in_114_num_data_valid { I 3 vector } local_in_114_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 787 \
    name local_in_115 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_115 \
    op interface \
    ports { local_in_115_dout { I 32 vector } local_in_115_empty_n { I 1 bit } local_in_115_read { O 1 bit } local_in_115_num_data_valid { I 3 vector } local_in_115_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 788 \
    name local_in_116 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_116 \
    op interface \
    ports { local_in_116_dout { I 32 vector } local_in_116_empty_n { I 1 bit } local_in_116_read { O 1 bit } local_in_116_num_data_valid { I 3 vector } local_in_116_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 789 \
    name local_in_117 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_117 \
    op interface \
    ports { local_in_117_dout { I 32 vector } local_in_117_empty_n { I 1 bit } local_in_117_read { O 1 bit } local_in_117_num_data_valid { I 3 vector } local_in_117_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 790 \
    name local_in_118 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_118 \
    op interface \
    ports { local_in_118_dout { I 32 vector } local_in_118_empty_n { I 1 bit } local_in_118_read { O 1 bit } local_in_118_num_data_valid { I 3 vector } local_in_118_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 791 \
    name local_in_119 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_119 \
    op interface \
    ports { local_in_119_dout { I 32 vector } local_in_119_empty_n { I 1 bit } local_in_119_read { O 1 bit } local_in_119_num_data_valid { I 3 vector } local_in_119_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 792 \
    name local_in_120 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_120 \
    op interface \
    ports { local_in_120_dout { I 32 vector } local_in_120_empty_n { I 1 bit } local_in_120_read { O 1 bit } local_in_120_num_data_valid { I 3 vector } local_in_120_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 793 \
    name local_in_121 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_121 \
    op interface \
    ports { local_in_121_dout { I 32 vector } local_in_121_empty_n { I 1 bit } local_in_121_read { O 1 bit } local_in_121_num_data_valid { I 3 vector } local_in_121_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 794 \
    name local_in_122 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_122 \
    op interface \
    ports { local_in_122_dout { I 32 vector } local_in_122_empty_n { I 1 bit } local_in_122_read { O 1 bit } local_in_122_num_data_valid { I 3 vector } local_in_122_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 795 \
    name local_in_123 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_123 \
    op interface \
    ports { local_in_123_dout { I 32 vector } local_in_123_empty_n { I 1 bit } local_in_123_read { O 1 bit } local_in_123_num_data_valid { I 3 vector } local_in_123_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 796 \
    name local_in_124 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_124 \
    op interface \
    ports { local_in_124_dout { I 32 vector } local_in_124_empty_n { I 1 bit } local_in_124_read { O 1 bit } local_in_124_num_data_valid { I 3 vector } local_in_124_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 797 \
    name local_in_125 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_125 \
    op interface \
    ports { local_in_125_dout { I 32 vector } local_in_125_empty_n { I 1 bit } local_in_125_read { O 1 bit } local_in_125_num_data_valid { I 3 vector } local_in_125_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 798 \
    name local_in_126 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_126 \
    op interface \
    ports { local_in_126_dout { I 32 vector } local_in_126_empty_n { I 1 bit } local_in_126_read { O 1 bit } local_in_126_num_data_valid { I 3 vector } local_in_126_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 799 \
    name local_in_127 \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_127 \
    op interface \
    ports { local_in_127_dout { I 32 vector } local_in_127_empty_n { I 1 bit } local_in_127_read { O 1 bit } local_in_127_num_data_valid { I 3 vector } local_in_127_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 800 \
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
    id 801 \
    name p_read1 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read1 \
    op interface \
    ports { p_read1 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 802 \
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
    id 803 \
    name out_r \
    type fifo \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_out_r \
    op interface \
    ports { out_r_dout { I 64 vector } out_r_empty_n { I 1 bit } out_r_read { O 1 bit } out_r_num_data_valid { I 3 vector } out_r_fifo_cap { I 3 vector } } \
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


