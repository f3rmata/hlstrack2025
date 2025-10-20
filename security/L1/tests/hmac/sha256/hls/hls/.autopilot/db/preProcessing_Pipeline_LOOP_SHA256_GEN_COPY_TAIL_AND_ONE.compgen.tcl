# This script segment is generated automatically by AutoPilot

if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler test_hmac_sha256_sparsemux_27_4_32_1_1 BINDTYPE {op} TYPE {sparsemux} IMPL {compactencoding_dontcare}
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
    id 71 \
    name trunc_ln2 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_trunc_ln2 \
    op interface \
    ports { trunc_ln2 { I 4 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 72 \
    name full_words_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_full_words_reload \
    op interface \
    ports { full_words_reload { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 73 \
    name full_words_1_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_full_words_1_reload \
    op interface \
    ports { full_words_1_reload { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 74 \
    name full_words_2_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_full_words_2_reload \
    op interface \
    ports { full_words_2_reload { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 75 \
    name full_words_3_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_full_words_3_reload \
    op interface \
    ports { full_words_3_reload { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 76 \
    name full_words_4_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_full_words_4_reload \
    op interface \
    ports { full_words_4_reload { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 77 \
    name full_words_5_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_full_words_5_reload \
    op interface \
    ports { full_words_5_reload { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 78 \
    name full_words_6_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_full_words_6_reload \
    op interface \
    ports { full_words_6_reload { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 79 \
    name full_words_7_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_full_words_7_reload \
    op interface \
    ports { full_words_7_reload { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 80 \
    name full_words_8_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_full_words_8_reload \
    op interface \
    ports { full_words_8_reload { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 81 \
    name full_words_9_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_full_words_9_reload \
    op interface \
    ports { full_words_9_reload { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 82 \
    name full_words_10_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_full_words_10_reload \
    op interface \
    ports { full_words_10_reload { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 83 \
    name full_words_11_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_full_words_11_reload \
    op interface \
    ports { full_words_11_reload { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 84 \
    name full_words_12_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_full_words_12_reload \
    op interface \
    ports { full_words_12_reload { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 85 \
    name pad_word_4 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_pad_word_4 \
    op interface \
    ports { pad_word_4 { I 32 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 86 \
    name b_19_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_b_19_out \
    op interface \
    ports { b_19_out { O 32 vector } b_19_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 87 \
    name b_18_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_b_18_out \
    op interface \
    ports { b_18_out { O 32 vector } b_18_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 88 \
    name b_17_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_b_17_out \
    op interface \
    ports { b_17_out { O 32 vector } b_17_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 89 \
    name b_16_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_b_16_out \
    op interface \
    ports { b_16_out { O 32 vector } b_16_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 90 \
    name b_15_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_b_15_out \
    op interface \
    ports { b_15_out { O 32 vector } b_15_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 91 \
    name b_14_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_b_14_out \
    op interface \
    ports { b_14_out { O 32 vector } b_14_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 92 \
    name b_13_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_b_13_out \
    op interface \
    ports { b_13_out { O 32 vector } b_13_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 93 \
    name b_12_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_b_12_out \
    op interface \
    ports { b_12_out { O 32 vector } b_12_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 94 \
    name b_11_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_b_11_out \
    op interface \
    ports { b_11_out { O 32 vector } b_11_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 95 \
    name b_10_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_b_10_out \
    op interface \
    ports { b_10_out { O 32 vector } b_10_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 96 \
    name b_9_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_b_9_out \
    op interface \
    ports { b_9_out { O 32 vector } b_9_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 97 \
    name b_8_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_b_8_out \
    op interface \
    ports { b_8_out { O 32 vector } b_8_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 98 \
    name b_7_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_b_7_out \
    op interface \
    ports { b_7_out { O 32 vector } b_7_out_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 99 \
    name b_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_b_out \
    op interface \
    ports { b_out { O 32 vector } b_out_ap_vld { O 1 bit } } \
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
set InstName test_hmac_sha256_flow_control_loop_pipe_sequential_init_U
set CompName test_hmac_sha256_flow_control_loop_pipe_sequential_init
set name flow_control_loop_pipe_sequential_init
if {${::AESL::PGuard_autocg_gen} && ${::AESL::PGuard_autocg_ipmgen}} {
if {[info proc ::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control] == "::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control"} {
eval "::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control { \
    name ${name} \
    prefix test_hmac_sha256_ \
}"
} else {
puts "@W \[IMPL-107\] Cannot find ::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control, check your platform lib"
}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $CompName BINDTYPE interface TYPE internal_upc_flow_control INSTNAME $InstName
}


