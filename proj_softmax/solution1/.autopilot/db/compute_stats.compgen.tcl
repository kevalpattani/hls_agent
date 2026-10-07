# This script segment is generated automatically by AutoPilot

set name softmax_fmul_32ns_32ns_32_2_primitive_dsp_1
if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $name BINDTYPE {op} TYPE {fmul} IMPL {primitivedsp} LATENCY 1 ALLOW_PRAGMA 1
}


set name softmax_fmsub_32ns_32ns_32ns_32ns_32_3_primitive_dsp_1
if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $name BINDTYPE {op} TYPE {fmsub} IMPL {primitivedsp} LATENCY 2 ALLOW_PRAGMA 1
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
    id 145 \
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
    id 146 \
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
    id 147 \
    name p_read2 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read2 \
    op interface \
    ports { p_read2 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 148 \
    name p_read3 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read3 \
    op interface \
    ports { p_read3 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 149 \
    name p_read4 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read4 \
    op interface \
    ports { p_read4 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 150 \
    name p_read5 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read5 \
    op interface \
    ports { p_read5 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 151 \
    name p_read6 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read6 \
    op interface \
    ports { p_read6 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 152 \
    name p_read7 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read7 \
    op interface \
    ports { p_read7 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 153 \
    name p_read8 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read8 \
    op interface \
    ports { p_read8 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 154 \
    name p_read9 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read9 \
    op interface \
    ports { p_read9 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 155 \
    name p_read10 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read10 \
    op interface \
    ports { p_read10 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 156 \
    name p_read11 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read11 \
    op interface \
    ports { p_read11 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 157 \
    name p_read12 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read12 \
    op interface \
    ports { p_read12 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 158 \
    name p_read13 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read13 \
    op interface \
    ports { p_read13 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 159 \
    name p_read14 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read14 \
    op interface \
    ports { p_read14 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 160 \
    name p_read15 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read15 \
    op interface \
    ports { p_read15 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 161 \
    name p_read16 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read16 \
    op interface \
    ports { p_read16 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 162 \
    name p_read17 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read17 \
    op interface \
    ports { p_read17 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 163 \
    name p_read18 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read18 \
    op interface \
    ports { p_read18 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 164 \
    name p_read19 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read19 \
    op interface \
    ports { p_read19 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 165 \
    name p_read20 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read20 \
    op interface \
    ports { p_read20 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 166 \
    name p_read21 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read21 \
    op interface \
    ports { p_read21 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 167 \
    name p_read22 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read22 \
    op interface \
    ports { p_read22 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 168 \
    name p_read23 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read23 \
    op interface \
    ports { p_read23 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 169 \
    name p_read24 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read24 \
    op interface \
    ports { p_read24 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 170 \
    name p_read25 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read25 \
    op interface \
    ports { p_read25 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 171 \
    name p_read26 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read26 \
    op interface \
    ports { p_read26 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 172 \
    name p_read27 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read27 \
    op interface \
    ports { p_read27 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 173 \
    name p_read28 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read28 \
    op interface \
    ports { p_read28 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 174 \
    name p_read29 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read29 \
    op interface \
    ports { p_read29 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 175 \
    name p_read30 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read30 \
    op interface \
    ports { p_read30 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 176 \
    name p_read31 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read31 \
    op interface \
    ports { p_read31 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 177 \
    name p_read32 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read32 \
    op interface \
    ports { p_read32 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 178 \
    name p_read33 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read33 \
    op interface \
    ports { p_read33 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 179 \
    name p_read34 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read34 \
    op interface \
    ports { p_read34 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 180 \
    name p_read35 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read35 \
    op interface \
    ports { p_read35 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 181 \
    name p_read36 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read36 \
    op interface \
    ports { p_read36 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 182 \
    name p_read37 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read37 \
    op interface \
    ports { p_read37 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 183 \
    name p_read38 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read38 \
    op interface \
    ports { p_read38 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 184 \
    name p_read39 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read39 \
    op interface \
    ports { p_read39 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 185 \
    name p_read40 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read40 \
    op interface \
    ports { p_read40 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 186 \
    name p_read41 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read41 \
    op interface \
    ports { p_read41 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 187 \
    name p_read42 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read42 \
    op interface \
    ports { p_read42 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 188 \
    name p_read43 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read43 \
    op interface \
    ports { p_read43 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 189 \
    name p_read44 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read44 \
    op interface \
    ports { p_read44 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 190 \
    name p_read45 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read45 \
    op interface \
    ports { p_read45 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 191 \
    name p_read46 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read46 \
    op interface \
    ports { p_read46 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 192 \
    name p_read47 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read47 \
    op interface \
    ports { p_read47 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 193 \
    name p_read48 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read48 \
    op interface \
    ports { p_read48 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 194 \
    name p_read49 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read49 \
    op interface \
    ports { p_read49 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 195 \
    name p_read50 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read50 \
    op interface \
    ports { p_read50 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 196 \
    name p_read51 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read51 \
    op interface \
    ports { p_read51 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 197 \
    name p_read52 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read52 \
    op interface \
    ports { p_read52 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 198 \
    name p_read53 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read53 \
    op interface \
    ports { p_read53 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 199 \
    name p_read54 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read54 \
    op interface \
    ports { p_read54 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 200 \
    name p_read55 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read55 \
    op interface \
    ports { p_read55 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 201 \
    name p_read56 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read56 \
    op interface \
    ports { p_read56 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 202 \
    name p_read57 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read57 \
    op interface \
    ports { p_read57 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 203 \
    name p_read58 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read58 \
    op interface \
    ports { p_read58 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 204 \
    name p_read59 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read59 \
    op interface \
    ports { p_read59 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 205 \
    name p_read60 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read60 \
    op interface \
    ports { p_read60 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 206 \
    name p_read61 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read61 \
    op interface \
    ports { p_read61 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 207 \
    name p_read62 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read62 \
    op interface \
    ports { p_read62 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 208 \
    name p_read63 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read63 \
    op interface \
    ports { p_read63 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 209 \
    name p_read64 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read64 \
    op interface \
    ports { p_read64 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 210 \
    name p_read65 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read65 \
    op interface \
    ports { p_read65 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 211 \
    name p_read66 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read66 \
    op interface \
    ports { p_read66 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 212 \
    name p_read67 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read67 \
    op interface \
    ports { p_read67 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 213 \
    name p_read68 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read68 \
    op interface \
    ports { p_read68 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 214 \
    name p_read69 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read69 \
    op interface \
    ports { p_read69 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 215 \
    name p_read70 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read70 \
    op interface \
    ports { p_read70 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 216 \
    name p_read71 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read71 \
    op interface \
    ports { p_read71 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 217 \
    name p_read72 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read72 \
    op interface \
    ports { p_read72 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 218 \
    name p_read73 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read73 \
    op interface \
    ports { p_read73 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 219 \
    name p_read74 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read74 \
    op interface \
    ports { p_read74 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 220 \
    name p_read75 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read75 \
    op interface \
    ports { p_read75 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 221 \
    name p_read76 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read76 \
    op interface \
    ports { p_read76 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 222 \
    name p_read77 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read77 \
    op interface \
    ports { p_read77 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 223 \
    name p_read78 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read78 \
    op interface \
    ports { p_read78 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 224 \
    name p_read79 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read79 \
    op interface \
    ports { p_read79 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 225 \
    name p_read80 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read80 \
    op interface \
    ports { p_read80 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 226 \
    name p_read81 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read81 \
    op interface \
    ports { p_read81 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 227 \
    name p_read82 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read82 \
    op interface \
    ports { p_read82 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 228 \
    name p_read83 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read83 \
    op interface \
    ports { p_read83 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 229 \
    name p_read84 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read84 \
    op interface \
    ports { p_read84 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 230 \
    name p_read85 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read85 \
    op interface \
    ports { p_read85 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 231 \
    name p_read86 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read86 \
    op interface \
    ports { p_read86 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 232 \
    name p_read87 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read87 \
    op interface \
    ports { p_read87 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 233 \
    name p_read88 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read88 \
    op interface \
    ports { p_read88 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 234 \
    name p_read89 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read89 \
    op interface \
    ports { p_read89 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 235 \
    name p_read90 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read90 \
    op interface \
    ports { p_read90 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 236 \
    name p_read91 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read91 \
    op interface \
    ports { p_read91 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 237 \
    name p_read92 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read92 \
    op interface \
    ports { p_read92 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 238 \
    name p_read93 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read93 \
    op interface \
    ports { p_read93 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 239 \
    name p_read94 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read94 \
    op interface \
    ports { p_read94 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 240 \
    name p_read95 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read95 \
    op interface \
    ports { p_read95 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 241 \
    name p_read96 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read96 \
    op interface \
    ports { p_read96 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 242 \
    name p_read97 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read97 \
    op interface \
    ports { p_read97 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 243 \
    name p_read98 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read98 \
    op interface \
    ports { p_read98 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 244 \
    name p_read99 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read99 \
    op interface \
    ports { p_read99 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 245 \
    name p_read100 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read100 \
    op interface \
    ports { p_read100 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 246 \
    name p_read101 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read101 \
    op interface \
    ports { p_read101 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 247 \
    name p_read102 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read102 \
    op interface \
    ports { p_read102 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 248 \
    name p_read103 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read103 \
    op interface \
    ports { p_read103 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 249 \
    name p_read104 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read104 \
    op interface \
    ports { p_read104 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 250 \
    name p_read105 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read105 \
    op interface \
    ports { p_read105 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 251 \
    name p_read106 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read106 \
    op interface \
    ports { p_read106 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 252 \
    name p_read107 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read107 \
    op interface \
    ports { p_read107 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 253 \
    name p_read108 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read108 \
    op interface \
    ports { p_read108 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 254 \
    name p_read109 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read109 \
    op interface \
    ports { p_read109 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 255 \
    name p_read110 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read110 \
    op interface \
    ports { p_read110 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 256 \
    name p_read111 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read111 \
    op interface \
    ports { p_read111 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 257 \
    name p_read112 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read112 \
    op interface \
    ports { p_read112 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 258 \
    name p_read113 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read113 \
    op interface \
    ports { p_read113 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 259 \
    name p_read114 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read114 \
    op interface \
    ports { p_read114 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 260 \
    name p_read115 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read115 \
    op interface \
    ports { p_read115 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 261 \
    name p_read116 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read116 \
    op interface \
    ports { p_read116 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 262 \
    name p_read117 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read117 \
    op interface \
    ports { p_read117 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 263 \
    name p_read118 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read118 \
    op interface \
    ports { p_read118 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 264 \
    name p_read119 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read119 \
    op interface \
    ports { p_read119 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 265 \
    name p_read120 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read120 \
    op interface \
    ports { p_read120 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 266 \
    name p_read121 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read121 \
    op interface \
    ports { p_read121 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 267 \
    name p_read122 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read122 \
    op interface \
    ports { p_read122 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 268 \
    name p_read123 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read123 \
    op interface \
    ports { p_read123 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 269 \
    name p_read124 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read124 \
    op interface \
    ports { p_read124 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 270 \
    name p_read125 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read125 \
    op interface \
    ports { p_read125 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 271 \
    name p_read126 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read126 \
    op interface \
    ports { p_read126 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 272 \
    name p_read127 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_p_read127 \
    op interface \
    ports { p_read127 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 273 \
    name local_in_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_c \
    op interface \
    ports { local_in_c_din { O 32 vector } local_in_c_full_n { I 1 bit } local_in_c_write { O 1 bit } local_in_c_num_data_valid { I 3 vector } local_in_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 274 \
    name local_in_1_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_1_c \
    op interface \
    ports { local_in_1_c_din { O 32 vector } local_in_1_c_full_n { I 1 bit } local_in_1_c_write { O 1 bit } local_in_1_c_num_data_valid { I 3 vector } local_in_1_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 275 \
    name local_in_2_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_2_c \
    op interface \
    ports { local_in_2_c_din { O 32 vector } local_in_2_c_full_n { I 1 bit } local_in_2_c_write { O 1 bit } local_in_2_c_num_data_valid { I 3 vector } local_in_2_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 276 \
    name local_in_3_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_3_c \
    op interface \
    ports { local_in_3_c_din { O 32 vector } local_in_3_c_full_n { I 1 bit } local_in_3_c_write { O 1 bit } local_in_3_c_num_data_valid { I 3 vector } local_in_3_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 277 \
    name local_in_4_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_4_c \
    op interface \
    ports { local_in_4_c_din { O 32 vector } local_in_4_c_full_n { I 1 bit } local_in_4_c_write { O 1 bit } local_in_4_c_num_data_valid { I 3 vector } local_in_4_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 278 \
    name local_in_5_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_5_c \
    op interface \
    ports { local_in_5_c_din { O 32 vector } local_in_5_c_full_n { I 1 bit } local_in_5_c_write { O 1 bit } local_in_5_c_num_data_valid { I 3 vector } local_in_5_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 279 \
    name local_in_6_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_6_c \
    op interface \
    ports { local_in_6_c_din { O 32 vector } local_in_6_c_full_n { I 1 bit } local_in_6_c_write { O 1 bit } local_in_6_c_num_data_valid { I 3 vector } local_in_6_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 280 \
    name local_in_7_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_7_c \
    op interface \
    ports { local_in_7_c_din { O 32 vector } local_in_7_c_full_n { I 1 bit } local_in_7_c_write { O 1 bit } local_in_7_c_num_data_valid { I 3 vector } local_in_7_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 281 \
    name local_in_8_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_8_c \
    op interface \
    ports { local_in_8_c_din { O 32 vector } local_in_8_c_full_n { I 1 bit } local_in_8_c_write { O 1 bit } local_in_8_c_num_data_valid { I 3 vector } local_in_8_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 282 \
    name local_in_9_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_9_c \
    op interface \
    ports { local_in_9_c_din { O 32 vector } local_in_9_c_full_n { I 1 bit } local_in_9_c_write { O 1 bit } local_in_9_c_num_data_valid { I 3 vector } local_in_9_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 283 \
    name local_in_10_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_10_c \
    op interface \
    ports { local_in_10_c_din { O 32 vector } local_in_10_c_full_n { I 1 bit } local_in_10_c_write { O 1 bit } local_in_10_c_num_data_valid { I 3 vector } local_in_10_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 284 \
    name local_in_11_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_11_c \
    op interface \
    ports { local_in_11_c_din { O 32 vector } local_in_11_c_full_n { I 1 bit } local_in_11_c_write { O 1 bit } local_in_11_c_num_data_valid { I 3 vector } local_in_11_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 285 \
    name local_in_12_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_12_c \
    op interface \
    ports { local_in_12_c_din { O 32 vector } local_in_12_c_full_n { I 1 bit } local_in_12_c_write { O 1 bit } local_in_12_c_num_data_valid { I 3 vector } local_in_12_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 286 \
    name local_in_13_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_13_c \
    op interface \
    ports { local_in_13_c_din { O 32 vector } local_in_13_c_full_n { I 1 bit } local_in_13_c_write { O 1 bit } local_in_13_c_num_data_valid { I 3 vector } local_in_13_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 287 \
    name local_in_14_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_14_c \
    op interface \
    ports { local_in_14_c_din { O 32 vector } local_in_14_c_full_n { I 1 bit } local_in_14_c_write { O 1 bit } local_in_14_c_num_data_valid { I 3 vector } local_in_14_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 288 \
    name local_in_15_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_15_c \
    op interface \
    ports { local_in_15_c_din { O 32 vector } local_in_15_c_full_n { I 1 bit } local_in_15_c_write { O 1 bit } local_in_15_c_num_data_valid { I 3 vector } local_in_15_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 289 \
    name local_in_16_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_16_c \
    op interface \
    ports { local_in_16_c_din { O 32 vector } local_in_16_c_full_n { I 1 bit } local_in_16_c_write { O 1 bit } local_in_16_c_num_data_valid { I 3 vector } local_in_16_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 290 \
    name local_in_17_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_17_c \
    op interface \
    ports { local_in_17_c_din { O 32 vector } local_in_17_c_full_n { I 1 bit } local_in_17_c_write { O 1 bit } local_in_17_c_num_data_valid { I 3 vector } local_in_17_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 291 \
    name local_in_18_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_18_c \
    op interface \
    ports { local_in_18_c_din { O 32 vector } local_in_18_c_full_n { I 1 bit } local_in_18_c_write { O 1 bit } local_in_18_c_num_data_valid { I 3 vector } local_in_18_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 292 \
    name local_in_19_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_19_c \
    op interface \
    ports { local_in_19_c_din { O 32 vector } local_in_19_c_full_n { I 1 bit } local_in_19_c_write { O 1 bit } local_in_19_c_num_data_valid { I 3 vector } local_in_19_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 293 \
    name local_in_20_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_20_c \
    op interface \
    ports { local_in_20_c_din { O 32 vector } local_in_20_c_full_n { I 1 bit } local_in_20_c_write { O 1 bit } local_in_20_c_num_data_valid { I 3 vector } local_in_20_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 294 \
    name local_in_21_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_21_c \
    op interface \
    ports { local_in_21_c_din { O 32 vector } local_in_21_c_full_n { I 1 bit } local_in_21_c_write { O 1 bit } local_in_21_c_num_data_valid { I 3 vector } local_in_21_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 295 \
    name local_in_22_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_22_c \
    op interface \
    ports { local_in_22_c_din { O 32 vector } local_in_22_c_full_n { I 1 bit } local_in_22_c_write { O 1 bit } local_in_22_c_num_data_valid { I 3 vector } local_in_22_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 296 \
    name local_in_23_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_23_c \
    op interface \
    ports { local_in_23_c_din { O 32 vector } local_in_23_c_full_n { I 1 bit } local_in_23_c_write { O 1 bit } local_in_23_c_num_data_valid { I 3 vector } local_in_23_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 297 \
    name local_in_24_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_24_c \
    op interface \
    ports { local_in_24_c_din { O 32 vector } local_in_24_c_full_n { I 1 bit } local_in_24_c_write { O 1 bit } local_in_24_c_num_data_valid { I 3 vector } local_in_24_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 298 \
    name local_in_25_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_25_c \
    op interface \
    ports { local_in_25_c_din { O 32 vector } local_in_25_c_full_n { I 1 bit } local_in_25_c_write { O 1 bit } local_in_25_c_num_data_valid { I 3 vector } local_in_25_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 299 \
    name local_in_26_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_26_c \
    op interface \
    ports { local_in_26_c_din { O 32 vector } local_in_26_c_full_n { I 1 bit } local_in_26_c_write { O 1 bit } local_in_26_c_num_data_valid { I 3 vector } local_in_26_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 300 \
    name local_in_27_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_27_c \
    op interface \
    ports { local_in_27_c_din { O 32 vector } local_in_27_c_full_n { I 1 bit } local_in_27_c_write { O 1 bit } local_in_27_c_num_data_valid { I 3 vector } local_in_27_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 301 \
    name local_in_28_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_28_c \
    op interface \
    ports { local_in_28_c_din { O 32 vector } local_in_28_c_full_n { I 1 bit } local_in_28_c_write { O 1 bit } local_in_28_c_num_data_valid { I 3 vector } local_in_28_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 302 \
    name local_in_29_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_29_c \
    op interface \
    ports { local_in_29_c_din { O 32 vector } local_in_29_c_full_n { I 1 bit } local_in_29_c_write { O 1 bit } local_in_29_c_num_data_valid { I 3 vector } local_in_29_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 303 \
    name local_in_30_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_30_c \
    op interface \
    ports { local_in_30_c_din { O 32 vector } local_in_30_c_full_n { I 1 bit } local_in_30_c_write { O 1 bit } local_in_30_c_num_data_valid { I 3 vector } local_in_30_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 304 \
    name local_in_31_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_31_c \
    op interface \
    ports { local_in_31_c_din { O 32 vector } local_in_31_c_full_n { I 1 bit } local_in_31_c_write { O 1 bit } local_in_31_c_num_data_valid { I 3 vector } local_in_31_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 305 \
    name local_in_32_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_32_c \
    op interface \
    ports { local_in_32_c_din { O 32 vector } local_in_32_c_full_n { I 1 bit } local_in_32_c_write { O 1 bit } local_in_32_c_num_data_valid { I 3 vector } local_in_32_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 306 \
    name local_in_33_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_33_c \
    op interface \
    ports { local_in_33_c_din { O 32 vector } local_in_33_c_full_n { I 1 bit } local_in_33_c_write { O 1 bit } local_in_33_c_num_data_valid { I 3 vector } local_in_33_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 307 \
    name local_in_34_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_34_c \
    op interface \
    ports { local_in_34_c_din { O 32 vector } local_in_34_c_full_n { I 1 bit } local_in_34_c_write { O 1 bit } local_in_34_c_num_data_valid { I 3 vector } local_in_34_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 308 \
    name local_in_35_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_35_c \
    op interface \
    ports { local_in_35_c_din { O 32 vector } local_in_35_c_full_n { I 1 bit } local_in_35_c_write { O 1 bit } local_in_35_c_num_data_valid { I 3 vector } local_in_35_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 309 \
    name local_in_36_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_36_c \
    op interface \
    ports { local_in_36_c_din { O 32 vector } local_in_36_c_full_n { I 1 bit } local_in_36_c_write { O 1 bit } local_in_36_c_num_data_valid { I 3 vector } local_in_36_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 310 \
    name local_in_37_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_37_c \
    op interface \
    ports { local_in_37_c_din { O 32 vector } local_in_37_c_full_n { I 1 bit } local_in_37_c_write { O 1 bit } local_in_37_c_num_data_valid { I 3 vector } local_in_37_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 311 \
    name local_in_38_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_38_c \
    op interface \
    ports { local_in_38_c_din { O 32 vector } local_in_38_c_full_n { I 1 bit } local_in_38_c_write { O 1 bit } local_in_38_c_num_data_valid { I 3 vector } local_in_38_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 312 \
    name local_in_39_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_39_c \
    op interface \
    ports { local_in_39_c_din { O 32 vector } local_in_39_c_full_n { I 1 bit } local_in_39_c_write { O 1 bit } local_in_39_c_num_data_valid { I 3 vector } local_in_39_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 313 \
    name local_in_40_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_40_c \
    op interface \
    ports { local_in_40_c_din { O 32 vector } local_in_40_c_full_n { I 1 bit } local_in_40_c_write { O 1 bit } local_in_40_c_num_data_valid { I 3 vector } local_in_40_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 314 \
    name local_in_41_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_41_c \
    op interface \
    ports { local_in_41_c_din { O 32 vector } local_in_41_c_full_n { I 1 bit } local_in_41_c_write { O 1 bit } local_in_41_c_num_data_valid { I 3 vector } local_in_41_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 315 \
    name local_in_42_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_42_c \
    op interface \
    ports { local_in_42_c_din { O 32 vector } local_in_42_c_full_n { I 1 bit } local_in_42_c_write { O 1 bit } local_in_42_c_num_data_valid { I 3 vector } local_in_42_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 316 \
    name local_in_43_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_43_c \
    op interface \
    ports { local_in_43_c_din { O 32 vector } local_in_43_c_full_n { I 1 bit } local_in_43_c_write { O 1 bit } local_in_43_c_num_data_valid { I 3 vector } local_in_43_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 317 \
    name local_in_44_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_44_c \
    op interface \
    ports { local_in_44_c_din { O 32 vector } local_in_44_c_full_n { I 1 bit } local_in_44_c_write { O 1 bit } local_in_44_c_num_data_valid { I 3 vector } local_in_44_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 318 \
    name local_in_45_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_45_c \
    op interface \
    ports { local_in_45_c_din { O 32 vector } local_in_45_c_full_n { I 1 bit } local_in_45_c_write { O 1 bit } local_in_45_c_num_data_valid { I 3 vector } local_in_45_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 319 \
    name local_in_46_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_46_c \
    op interface \
    ports { local_in_46_c_din { O 32 vector } local_in_46_c_full_n { I 1 bit } local_in_46_c_write { O 1 bit } local_in_46_c_num_data_valid { I 3 vector } local_in_46_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 320 \
    name local_in_47_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_47_c \
    op interface \
    ports { local_in_47_c_din { O 32 vector } local_in_47_c_full_n { I 1 bit } local_in_47_c_write { O 1 bit } local_in_47_c_num_data_valid { I 3 vector } local_in_47_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 321 \
    name local_in_48_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_48_c \
    op interface \
    ports { local_in_48_c_din { O 32 vector } local_in_48_c_full_n { I 1 bit } local_in_48_c_write { O 1 bit } local_in_48_c_num_data_valid { I 3 vector } local_in_48_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 322 \
    name local_in_49_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_49_c \
    op interface \
    ports { local_in_49_c_din { O 32 vector } local_in_49_c_full_n { I 1 bit } local_in_49_c_write { O 1 bit } local_in_49_c_num_data_valid { I 3 vector } local_in_49_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 323 \
    name local_in_50_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_50_c \
    op interface \
    ports { local_in_50_c_din { O 32 vector } local_in_50_c_full_n { I 1 bit } local_in_50_c_write { O 1 bit } local_in_50_c_num_data_valid { I 3 vector } local_in_50_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 324 \
    name local_in_51_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_51_c \
    op interface \
    ports { local_in_51_c_din { O 32 vector } local_in_51_c_full_n { I 1 bit } local_in_51_c_write { O 1 bit } local_in_51_c_num_data_valid { I 3 vector } local_in_51_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 325 \
    name local_in_52_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_52_c \
    op interface \
    ports { local_in_52_c_din { O 32 vector } local_in_52_c_full_n { I 1 bit } local_in_52_c_write { O 1 bit } local_in_52_c_num_data_valid { I 3 vector } local_in_52_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 326 \
    name local_in_53_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_53_c \
    op interface \
    ports { local_in_53_c_din { O 32 vector } local_in_53_c_full_n { I 1 bit } local_in_53_c_write { O 1 bit } local_in_53_c_num_data_valid { I 3 vector } local_in_53_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 327 \
    name local_in_54_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_54_c \
    op interface \
    ports { local_in_54_c_din { O 32 vector } local_in_54_c_full_n { I 1 bit } local_in_54_c_write { O 1 bit } local_in_54_c_num_data_valid { I 3 vector } local_in_54_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 328 \
    name local_in_55_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_55_c \
    op interface \
    ports { local_in_55_c_din { O 32 vector } local_in_55_c_full_n { I 1 bit } local_in_55_c_write { O 1 bit } local_in_55_c_num_data_valid { I 3 vector } local_in_55_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 329 \
    name local_in_56_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_56_c \
    op interface \
    ports { local_in_56_c_din { O 32 vector } local_in_56_c_full_n { I 1 bit } local_in_56_c_write { O 1 bit } local_in_56_c_num_data_valid { I 3 vector } local_in_56_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 330 \
    name local_in_57_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_57_c \
    op interface \
    ports { local_in_57_c_din { O 32 vector } local_in_57_c_full_n { I 1 bit } local_in_57_c_write { O 1 bit } local_in_57_c_num_data_valid { I 3 vector } local_in_57_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 331 \
    name local_in_58_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_58_c \
    op interface \
    ports { local_in_58_c_din { O 32 vector } local_in_58_c_full_n { I 1 bit } local_in_58_c_write { O 1 bit } local_in_58_c_num_data_valid { I 3 vector } local_in_58_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 332 \
    name local_in_59_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_59_c \
    op interface \
    ports { local_in_59_c_din { O 32 vector } local_in_59_c_full_n { I 1 bit } local_in_59_c_write { O 1 bit } local_in_59_c_num_data_valid { I 3 vector } local_in_59_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 333 \
    name local_in_60_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_60_c \
    op interface \
    ports { local_in_60_c_din { O 32 vector } local_in_60_c_full_n { I 1 bit } local_in_60_c_write { O 1 bit } local_in_60_c_num_data_valid { I 3 vector } local_in_60_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 334 \
    name local_in_61_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_61_c \
    op interface \
    ports { local_in_61_c_din { O 32 vector } local_in_61_c_full_n { I 1 bit } local_in_61_c_write { O 1 bit } local_in_61_c_num_data_valid { I 3 vector } local_in_61_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 335 \
    name local_in_62_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_62_c \
    op interface \
    ports { local_in_62_c_din { O 32 vector } local_in_62_c_full_n { I 1 bit } local_in_62_c_write { O 1 bit } local_in_62_c_num_data_valid { I 3 vector } local_in_62_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 336 \
    name local_in_63_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_63_c \
    op interface \
    ports { local_in_63_c_din { O 32 vector } local_in_63_c_full_n { I 1 bit } local_in_63_c_write { O 1 bit } local_in_63_c_num_data_valid { I 3 vector } local_in_63_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 337 \
    name local_in_64_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_64_c \
    op interface \
    ports { local_in_64_c_din { O 32 vector } local_in_64_c_full_n { I 1 bit } local_in_64_c_write { O 1 bit } local_in_64_c_num_data_valid { I 3 vector } local_in_64_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 338 \
    name local_in_65_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_65_c \
    op interface \
    ports { local_in_65_c_din { O 32 vector } local_in_65_c_full_n { I 1 bit } local_in_65_c_write { O 1 bit } local_in_65_c_num_data_valid { I 3 vector } local_in_65_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 339 \
    name local_in_66_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_66_c \
    op interface \
    ports { local_in_66_c_din { O 32 vector } local_in_66_c_full_n { I 1 bit } local_in_66_c_write { O 1 bit } local_in_66_c_num_data_valid { I 3 vector } local_in_66_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 340 \
    name local_in_67_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_67_c \
    op interface \
    ports { local_in_67_c_din { O 32 vector } local_in_67_c_full_n { I 1 bit } local_in_67_c_write { O 1 bit } local_in_67_c_num_data_valid { I 3 vector } local_in_67_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 341 \
    name local_in_68_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_68_c \
    op interface \
    ports { local_in_68_c_din { O 32 vector } local_in_68_c_full_n { I 1 bit } local_in_68_c_write { O 1 bit } local_in_68_c_num_data_valid { I 3 vector } local_in_68_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 342 \
    name local_in_69_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_69_c \
    op interface \
    ports { local_in_69_c_din { O 32 vector } local_in_69_c_full_n { I 1 bit } local_in_69_c_write { O 1 bit } local_in_69_c_num_data_valid { I 3 vector } local_in_69_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 343 \
    name local_in_70_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_70_c \
    op interface \
    ports { local_in_70_c_din { O 32 vector } local_in_70_c_full_n { I 1 bit } local_in_70_c_write { O 1 bit } local_in_70_c_num_data_valid { I 3 vector } local_in_70_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 344 \
    name local_in_71_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_71_c \
    op interface \
    ports { local_in_71_c_din { O 32 vector } local_in_71_c_full_n { I 1 bit } local_in_71_c_write { O 1 bit } local_in_71_c_num_data_valid { I 3 vector } local_in_71_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 345 \
    name local_in_72_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_72_c \
    op interface \
    ports { local_in_72_c_din { O 32 vector } local_in_72_c_full_n { I 1 bit } local_in_72_c_write { O 1 bit } local_in_72_c_num_data_valid { I 3 vector } local_in_72_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 346 \
    name local_in_73_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_73_c \
    op interface \
    ports { local_in_73_c_din { O 32 vector } local_in_73_c_full_n { I 1 bit } local_in_73_c_write { O 1 bit } local_in_73_c_num_data_valid { I 3 vector } local_in_73_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 347 \
    name local_in_74_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_74_c \
    op interface \
    ports { local_in_74_c_din { O 32 vector } local_in_74_c_full_n { I 1 bit } local_in_74_c_write { O 1 bit } local_in_74_c_num_data_valid { I 3 vector } local_in_74_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 348 \
    name local_in_75_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_75_c \
    op interface \
    ports { local_in_75_c_din { O 32 vector } local_in_75_c_full_n { I 1 bit } local_in_75_c_write { O 1 bit } local_in_75_c_num_data_valid { I 3 vector } local_in_75_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 349 \
    name local_in_76_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_76_c \
    op interface \
    ports { local_in_76_c_din { O 32 vector } local_in_76_c_full_n { I 1 bit } local_in_76_c_write { O 1 bit } local_in_76_c_num_data_valid { I 3 vector } local_in_76_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 350 \
    name local_in_77_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_77_c \
    op interface \
    ports { local_in_77_c_din { O 32 vector } local_in_77_c_full_n { I 1 bit } local_in_77_c_write { O 1 bit } local_in_77_c_num_data_valid { I 3 vector } local_in_77_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 351 \
    name local_in_78_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_78_c \
    op interface \
    ports { local_in_78_c_din { O 32 vector } local_in_78_c_full_n { I 1 bit } local_in_78_c_write { O 1 bit } local_in_78_c_num_data_valid { I 3 vector } local_in_78_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 352 \
    name local_in_79_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_79_c \
    op interface \
    ports { local_in_79_c_din { O 32 vector } local_in_79_c_full_n { I 1 bit } local_in_79_c_write { O 1 bit } local_in_79_c_num_data_valid { I 3 vector } local_in_79_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 353 \
    name local_in_80_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_80_c \
    op interface \
    ports { local_in_80_c_din { O 32 vector } local_in_80_c_full_n { I 1 bit } local_in_80_c_write { O 1 bit } local_in_80_c_num_data_valid { I 3 vector } local_in_80_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 354 \
    name local_in_81_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_81_c \
    op interface \
    ports { local_in_81_c_din { O 32 vector } local_in_81_c_full_n { I 1 bit } local_in_81_c_write { O 1 bit } local_in_81_c_num_data_valid { I 3 vector } local_in_81_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 355 \
    name local_in_82_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_82_c \
    op interface \
    ports { local_in_82_c_din { O 32 vector } local_in_82_c_full_n { I 1 bit } local_in_82_c_write { O 1 bit } local_in_82_c_num_data_valid { I 3 vector } local_in_82_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 356 \
    name local_in_83_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_83_c \
    op interface \
    ports { local_in_83_c_din { O 32 vector } local_in_83_c_full_n { I 1 bit } local_in_83_c_write { O 1 bit } local_in_83_c_num_data_valid { I 3 vector } local_in_83_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 357 \
    name local_in_84_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_84_c \
    op interface \
    ports { local_in_84_c_din { O 32 vector } local_in_84_c_full_n { I 1 bit } local_in_84_c_write { O 1 bit } local_in_84_c_num_data_valid { I 3 vector } local_in_84_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 358 \
    name local_in_85_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_85_c \
    op interface \
    ports { local_in_85_c_din { O 32 vector } local_in_85_c_full_n { I 1 bit } local_in_85_c_write { O 1 bit } local_in_85_c_num_data_valid { I 3 vector } local_in_85_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 359 \
    name local_in_86_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_86_c \
    op interface \
    ports { local_in_86_c_din { O 32 vector } local_in_86_c_full_n { I 1 bit } local_in_86_c_write { O 1 bit } local_in_86_c_num_data_valid { I 3 vector } local_in_86_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 360 \
    name local_in_87_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_87_c \
    op interface \
    ports { local_in_87_c_din { O 32 vector } local_in_87_c_full_n { I 1 bit } local_in_87_c_write { O 1 bit } local_in_87_c_num_data_valid { I 3 vector } local_in_87_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 361 \
    name local_in_88_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_88_c \
    op interface \
    ports { local_in_88_c_din { O 32 vector } local_in_88_c_full_n { I 1 bit } local_in_88_c_write { O 1 bit } local_in_88_c_num_data_valid { I 3 vector } local_in_88_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 362 \
    name local_in_89_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_89_c \
    op interface \
    ports { local_in_89_c_din { O 32 vector } local_in_89_c_full_n { I 1 bit } local_in_89_c_write { O 1 bit } local_in_89_c_num_data_valid { I 3 vector } local_in_89_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 363 \
    name local_in_90_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_90_c \
    op interface \
    ports { local_in_90_c_din { O 32 vector } local_in_90_c_full_n { I 1 bit } local_in_90_c_write { O 1 bit } local_in_90_c_num_data_valid { I 3 vector } local_in_90_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 364 \
    name local_in_91_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_91_c \
    op interface \
    ports { local_in_91_c_din { O 32 vector } local_in_91_c_full_n { I 1 bit } local_in_91_c_write { O 1 bit } local_in_91_c_num_data_valid { I 3 vector } local_in_91_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 365 \
    name local_in_92_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_92_c \
    op interface \
    ports { local_in_92_c_din { O 32 vector } local_in_92_c_full_n { I 1 bit } local_in_92_c_write { O 1 bit } local_in_92_c_num_data_valid { I 3 vector } local_in_92_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 366 \
    name local_in_93_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_93_c \
    op interface \
    ports { local_in_93_c_din { O 32 vector } local_in_93_c_full_n { I 1 bit } local_in_93_c_write { O 1 bit } local_in_93_c_num_data_valid { I 3 vector } local_in_93_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 367 \
    name local_in_94_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_94_c \
    op interface \
    ports { local_in_94_c_din { O 32 vector } local_in_94_c_full_n { I 1 bit } local_in_94_c_write { O 1 bit } local_in_94_c_num_data_valid { I 3 vector } local_in_94_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 368 \
    name local_in_95_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_95_c \
    op interface \
    ports { local_in_95_c_din { O 32 vector } local_in_95_c_full_n { I 1 bit } local_in_95_c_write { O 1 bit } local_in_95_c_num_data_valid { I 3 vector } local_in_95_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 369 \
    name local_in_96_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_96_c \
    op interface \
    ports { local_in_96_c_din { O 32 vector } local_in_96_c_full_n { I 1 bit } local_in_96_c_write { O 1 bit } local_in_96_c_num_data_valid { I 3 vector } local_in_96_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 370 \
    name local_in_97_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_97_c \
    op interface \
    ports { local_in_97_c_din { O 32 vector } local_in_97_c_full_n { I 1 bit } local_in_97_c_write { O 1 bit } local_in_97_c_num_data_valid { I 3 vector } local_in_97_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 371 \
    name local_in_98_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_98_c \
    op interface \
    ports { local_in_98_c_din { O 32 vector } local_in_98_c_full_n { I 1 bit } local_in_98_c_write { O 1 bit } local_in_98_c_num_data_valid { I 3 vector } local_in_98_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 372 \
    name local_in_99_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_99_c \
    op interface \
    ports { local_in_99_c_din { O 32 vector } local_in_99_c_full_n { I 1 bit } local_in_99_c_write { O 1 bit } local_in_99_c_num_data_valid { I 3 vector } local_in_99_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 373 \
    name local_in_100_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_100_c \
    op interface \
    ports { local_in_100_c_din { O 32 vector } local_in_100_c_full_n { I 1 bit } local_in_100_c_write { O 1 bit } local_in_100_c_num_data_valid { I 3 vector } local_in_100_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 374 \
    name local_in_101_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_101_c \
    op interface \
    ports { local_in_101_c_din { O 32 vector } local_in_101_c_full_n { I 1 bit } local_in_101_c_write { O 1 bit } local_in_101_c_num_data_valid { I 3 vector } local_in_101_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 375 \
    name local_in_102_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_102_c \
    op interface \
    ports { local_in_102_c_din { O 32 vector } local_in_102_c_full_n { I 1 bit } local_in_102_c_write { O 1 bit } local_in_102_c_num_data_valid { I 3 vector } local_in_102_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 376 \
    name local_in_103_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_103_c \
    op interface \
    ports { local_in_103_c_din { O 32 vector } local_in_103_c_full_n { I 1 bit } local_in_103_c_write { O 1 bit } local_in_103_c_num_data_valid { I 3 vector } local_in_103_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 377 \
    name local_in_104_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_104_c \
    op interface \
    ports { local_in_104_c_din { O 32 vector } local_in_104_c_full_n { I 1 bit } local_in_104_c_write { O 1 bit } local_in_104_c_num_data_valid { I 3 vector } local_in_104_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 378 \
    name local_in_105_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_105_c \
    op interface \
    ports { local_in_105_c_din { O 32 vector } local_in_105_c_full_n { I 1 bit } local_in_105_c_write { O 1 bit } local_in_105_c_num_data_valid { I 3 vector } local_in_105_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 379 \
    name local_in_106_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_106_c \
    op interface \
    ports { local_in_106_c_din { O 32 vector } local_in_106_c_full_n { I 1 bit } local_in_106_c_write { O 1 bit } local_in_106_c_num_data_valid { I 3 vector } local_in_106_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 380 \
    name local_in_107_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_107_c \
    op interface \
    ports { local_in_107_c_din { O 32 vector } local_in_107_c_full_n { I 1 bit } local_in_107_c_write { O 1 bit } local_in_107_c_num_data_valid { I 3 vector } local_in_107_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 381 \
    name local_in_108_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_108_c \
    op interface \
    ports { local_in_108_c_din { O 32 vector } local_in_108_c_full_n { I 1 bit } local_in_108_c_write { O 1 bit } local_in_108_c_num_data_valid { I 3 vector } local_in_108_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 382 \
    name local_in_109_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_109_c \
    op interface \
    ports { local_in_109_c_din { O 32 vector } local_in_109_c_full_n { I 1 bit } local_in_109_c_write { O 1 bit } local_in_109_c_num_data_valid { I 3 vector } local_in_109_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 383 \
    name local_in_110_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_110_c \
    op interface \
    ports { local_in_110_c_din { O 32 vector } local_in_110_c_full_n { I 1 bit } local_in_110_c_write { O 1 bit } local_in_110_c_num_data_valid { I 3 vector } local_in_110_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 384 \
    name local_in_111_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_111_c \
    op interface \
    ports { local_in_111_c_din { O 32 vector } local_in_111_c_full_n { I 1 bit } local_in_111_c_write { O 1 bit } local_in_111_c_num_data_valid { I 3 vector } local_in_111_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 385 \
    name local_in_112_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_112_c \
    op interface \
    ports { local_in_112_c_din { O 32 vector } local_in_112_c_full_n { I 1 bit } local_in_112_c_write { O 1 bit } local_in_112_c_num_data_valid { I 3 vector } local_in_112_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 386 \
    name local_in_113_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_113_c \
    op interface \
    ports { local_in_113_c_din { O 32 vector } local_in_113_c_full_n { I 1 bit } local_in_113_c_write { O 1 bit } local_in_113_c_num_data_valid { I 3 vector } local_in_113_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 387 \
    name local_in_114_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_114_c \
    op interface \
    ports { local_in_114_c_din { O 32 vector } local_in_114_c_full_n { I 1 bit } local_in_114_c_write { O 1 bit } local_in_114_c_num_data_valid { I 3 vector } local_in_114_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 388 \
    name local_in_115_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_115_c \
    op interface \
    ports { local_in_115_c_din { O 32 vector } local_in_115_c_full_n { I 1 bit } local_in_115_c_write { O 1 bit } local_in_115_c_num_data_valid { I 3 vector } local_in_115_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 389 \
    name local_in_116_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_116_c \
    op interface \
    ports { local_in_116_c_din { O 32 vector } local_in_116_c_full_n { I 1 bit } local_in_116_c_write { O 1 bit } local_in_116_c_num_data_valid { I 3 vector } local_in_116_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 390 \
    name local_in_117_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_117_c \
    op interface \
    ports { local_in_117_c_din { O 32 vector } local_in_117_c_full_n { I 1 bit } local_in_117_c_write { O 1 bit } local_in_117_c_num_data_valid { I 3 vector } local_in_117_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 391 \
    name local_in_118_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_118_c \
    op interface \
    ports { local_in_118_c_din { O 32 vector } local_in_118_c_full_n { I 1 bit } local_in_118_c_write { O 1 bit } local_in_118_c_num_data_valid { I 3 vector } local_in_118_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 392 \
    name local_in_119_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_119_c \
    op interface \
    ports { local_in_119_c_din { O 32 vector } local_in_119_c_full_n { I 1 bit } local_in_119_c_write { O 1 bit } local_in_119_c_num_data_valid { I 3 vector } local_in_119_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 393 \
    name local_in_120_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_120_c \
    op interface \
    ports { local_in_120_c_din { O 32 vector } local_in_120_c_full_n { I 1 bit } local_in_120_c_write { O 1 bit } local_in_120_c_num_data_valid { I 3 vector } local_in_120_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 394 \
    name local_in_121_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_121_c \
    op interface \
    ports { local_in_121_c_din { O 32 vector } local_in_121_c_full_n { I 1 bit } local_in_121_c_write { O 1 bit } local_in_121_c_num_data_valid { I 3 vector } local_in_121_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 395 \
    name local_in_122_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_122_c \
    op interface \
    ports { local_in_122_c_din { O 32 vector } local_in_122_c_full_n { I 1 bit } local_in_122_c_write { O 1 bit } local_in_122_c_num_data_valid { I 3 vector } local_in_122_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 396 \
    name local_in_123_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_123_c \
    op interface \
    ports { local_in_123_c_din { O 32 vector } local_in_123_c_full_n { I 1 bit } local_in_123_c_write { O 1 bit } local_in_123_c_num_data_valid { I 3 vector } local_in_123_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 397 \
    name local_in_124_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_124_c \
    op interface \
    ports { local_in_124_c_din { O 32 vector } local_in_124_c_full_n { I 1 bit } local_in_124_c_write { O 1 bit } local_in_124_c_num_data_valid { I 3 vector } local_in_124_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 398 \
    name local_in_125_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_125_c \
    op interface \
    ports { local_in_125_c_din { O 32 vector } local_in_125_c_full_n { I 1 bit } local_in_125_c_write { O 1 bit } local_in_125_c_num_data_valid { I 3 vector } local_in_125_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 399 \
    name local_in_126_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_126_c \
    op interface \
    ports { local_in_126_c_din { O 32 vector } local_in_126_c_full_n { I 1 bit } local_in_126_c_write { O 1 bit } local_in_126_c_num_data_valid { I 3 vector } local_in_126_c_fifo_cap { I 3 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 400 \
    name local_in_127_c \
    type fifo \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_local_in_127_c \
    op interface \
    ports { local_in_127_c_din { O 32 vector } local_in_127_c_full_n { I 1 bit } local_in_127_c_write { O 1 bit } local_in_127_c_num_data_valid { I 3 vector } local_in_127_c_fifo_cap { I 3 vector } } \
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

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id -2 \
    name ap_return \
    type ap_return \
    reset_level 1 \
    sync_rst true \
    corename ap_return \
    op interface \
    ports { ap_return { O 1 vector } } \
} "
}


# Adapter definition:
set PortName ap_clk
set DataWd 1 
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc cg_default_interface_gen_clock] == "cg_default_interface_gen_clock"} {
eval "cg_default_interface_gen_clock { \
    id -3 \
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
    id -4 \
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


