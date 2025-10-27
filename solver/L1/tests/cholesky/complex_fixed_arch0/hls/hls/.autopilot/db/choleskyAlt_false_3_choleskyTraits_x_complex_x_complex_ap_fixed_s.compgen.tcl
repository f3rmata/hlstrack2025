# This script segment is generated automatically by AutoPilot

set name kernel_cholesky_0_fpext_32ns_64_2_no_dsp_1
if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $name BINDTYPE {op} TYPE {fpext} IMPL {auto} LATENCY 1 ALLOW_PRAGMA 1
}


set name kernel_cholesky_0_frsqrt_32ns_32ns_32_15_full_dsp_1
if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $name BINDTYPE {op} TYPE {frsqrt} IMPL {fulldsp} LATENCY 14 ALLOW_PRAGMA 1
}


set name kernel_cholesky_0_dsqrt_64ns_64ns_64_57_no_dsp_1
if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $name BINDTYPE {op} TYPE {dsqrt} IMPL {fabric} LATENCY 56 ALLOW_PRAGMA 1
}


set name kernel_cholesky_0_mul_35s_33s_68_3_1
if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $name BINDTYPE {op} TYPE {mul} IMPL {auto} LATENCY 2 ALLOW_PRAGMA 1
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler kernel_cholesky_0_sparsemux_7_2_35_1_1 BINDTYPE {op} TYPE {sparsemux} IMPL {onehotencoding_realdef}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler kernel_cholesky_0_sparsemux_7_2_16_1_1 BINDTYPE {op} TYPE {sparsemux} IMPL {onehotencoding_realdef}
}


set name kernel_cholesky_0_mul_16s_16s_32_1_1
if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $name BINDTYPE {op} TYPE {mul} IMPL {auto} LATENCY 0 ALLOW_PRAGMA 1
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler kernel_cholesky_0_ctlz_17_17_1_1 BINDTYPE {op} TYPE {ctlz} IMPL {auto}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler kernel_cholesky_0_ctlz_33_33_1_1 BINDTYPE {op} TYPE {ctlz} IMPL {auto}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler kernel_cholesky_0_bitselect_1ns_54ns_32s_1_1_1 BINDTYPE {op} TYPE {bitselect} IMPL {auto}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler kernel_cholesky_0_sparsemux_7_2_17_1_1 BINDTYPE {op} TYPE {sparsemux} IMPL {onehotencoding_realdef}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler kernel_cholesky_0_sparsemux_7_2_1_1_1 BINDTYPE {op} TYPE {sparsemux} IMPL {onehotencoding_realdef}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler kernel_cholesky_0_sparsemux_7_2_33_1_1 BINDTYPE {op} TYPE {sparsemux} IMPL {onehotencoding_realdef}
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
    id 69 \
    name A_re_0_0_val \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_A_re_0_0_val \
    op interface \
    ports { A_re_0_0_val { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 70 \
    name A_re_0_1_val \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_A_re_0_1_val \
    op interface \
    ports { A_re_0_1_val { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 71 \
    name A_re_0_2_val \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_A_re_0_2_val \
    op interface \
    ports { A_re_0_2_val { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 72 \
    name A_re_1_0_val \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_A_re_1_0_val \
    op interface \
    ports { A_re_1_0_val { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 73 \
    name A_re_1_1_val \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_A_re_1_1_val \
    op interface \
    ports { A_re_1_1_val { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 74 \
    name A_re_1_2_val \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_A_re_1_2_val \
    op interface \
    ports { A_re_1_2_val { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 75 \
    name A_re_2_0_val \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_A_re_2_0_val \
    op interface \
    ports { A_re_2_0_val { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 76 \
    name A_re_2_1_val \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_A_re_2_1_val \
    op interface \
    ports { A_re_2_1_val { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 77 \
    name A_re_2_2_val \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_A_re_2_2_val \
    op interface \
    ports { A_re_2_2_val { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 78 \
    name A_im_0_0_val \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_A_im_0_0_val \
    op interface \
    ports { A_im_0_0_val { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 79 \
    name A_im_0_1_val \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_A_im_0_1_val \
    op interface \
    ports { A_im_0_1_val { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 80 \
    name A_im_0_2_val \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_A_im_0_2_val \
    op interface \
    ports { A_im_0_2_val { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 81 \
    name A_im_1_0_val \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_A_im_1_0_val \
    op interface \
    ports { A_im_1_0_val { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 82 \
    name A_im_1_1_val \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_A_im_1_1_val \
    op interface \
    ports { A_im_1_1_val { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 83 \
    name A_im_1_2_val \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_A_im_1_2_val \
    op interface \
    ports { A_im_1_2_val { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 84 \
    name L_re_0_0 \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_L_re_0_0 \
    op interface \
    ports { L_re_0_0 { O 16 vector } L_re_0_0_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 85 \
    name L_re_0_1 \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_L_re_0_1 \
    op interface \
    ports { L_re_0_1 { O 16 vector } L_re_0_1_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 86 \
    name L_re_0_2 \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_L_re_0_2 \
    op interface \
    ports { L_re_0_2 { O 16 vector } L_re_0_2_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 87 \
    name L_re_1_0 \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_L_re_1_0 \
    op interface \
    ports { L_re_1_0 { O 1 vector } L_re_1_0_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 88 \
    name L_re_1_1 \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_L_re_1_1 \
    op interface \
    ports { L_re_1_1 { O 16 vector } L_re_1_1_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 89 \
    name L_re_1_2 \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_L_re_1_2 \
    op interface \
    ports { L_re_1_2 { O 16 vector } L_re_1_2_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 90 \
    name L_re_2_0 \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_L_re_2_0 \
    op interface \
    ports { L_re_2_0 { O 1 vector } L_re_2_0_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 91 \
    name L_re_2_1 \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_L_re_2_1 \
    op interface \
    ports { L_re_2_1 { O 1 vector } L_re_2_1_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 92 \
    name L_re_2_2 \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_L_re_2_2 \
    op interface \
    ports { L_re_2_2 { O 16 vector } L_re_2_2_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 93 \
    name L_im_0_0 \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_L_im_0_0 \
    op interface \
    ports { L_im_0_0 { O 16 vector } L_im_0_0_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 94 \
    name L_im_0_1 \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_L_im_0_1 \
    op interface \
    ports { L_im_0_1 { O 16 vector } L_im_0_1_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 95 \
    name L_im_0_2 \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_L_im_0_2 \
    op interface \
    ports { L_im_0_2 { O 16 vector } L_im_0_2_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 96 \
    name L_im_1_0 \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_L_im_1_0 \
    op interface \
    ports { L_im_1_0 { O 1 vector } L_im_1_0_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 97 \
    name L_im_1_1 \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_L_im_1_1 \
    op interface \
    ports { L_im_1_1 { O 16 vector } L_im_1_1_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 98 \
    name L_im_1_2 \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_L_im_1_2 \
    op interface \
    ports { L_im_1_2 { O 16 vector } L_im_1_2_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 99 \
    name L_im_2_0 \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_L_im_2_0 \
    op interface \
    ports { L_im_2_0 { O 1 vector } L_im_2_0_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 100 \
    name L_im_2_1 \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_L_im_2_1 \
    op interface \
    ports { L_im_2_1 { O 1 vector } L_im_2_1_ap_vld { O 1 bit } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 101 \
    name L_im_2_2 \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_L_im_2_2 \
    op interface \
    ports { L_im_2_2 { O 1 vector } L_im_2_2_ap_vld { O 1 bit } } \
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
    ports { ap_return { O 32 vector } } \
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


