global ZEMI4_XTOR_PRESENTS
global HDL_COSIM_PRESENT

if {$ZEMI4_XTOR_PRESENTS == "yes"} {
    if [ info exists ::env(SNPS_VCS_TMPDIR) ] {
        set fileName [file join $::env(SNPS_VCS_TMPDIR) zemi4_xtor_present]
        set fh [open $fileName w]
        puts $fh "yes"
        close $fh
    } else {
        orig_puts stderr "SNPS_VCS_TMPDIR is not accessible!"
    }
}

if {$HDL_COSIM_PRESENT == "yes"} {
    if [ info exists ::env(SNPS_VCS_TMPDIR) ] {
        set fileName [file join $::env(SNPS_VCS_TMPDIR) hdl_cosim_present]
        set fh [open $fileName w]
        puts $fh "yes"
        close $fh
    } else {
        orig_puts stderr "SNPS_VCS_TMPDIR is not accessible!"
    }
}
