;# -----------------------------------------------
;# Mansour Amirfathi Version 1.0 09/07/2011
package require Tcl 8.3
package provide snps_show_timescale 1.0


namespace eval snps_show_timescale {
}
proc ::snps_show_timescale::show_timescale {inst_name} {
    loaddl libma {snps_debug_gettimescale}
    set curr_scope [ scope]
    scope /
    set MaInst [search $inst_name]
    if { $MaInst == "" } {
        error "Unknown instance name $module_name"
    } else {
        for { set idx 0} { $idx <  [llength $MaInst]} { incr idx} {
            set curr_scope [ scope]
            return [snps_debug_gettimescale [lindex $MaInst $idx] $curr_scope]
        }
    }
    scope $curr_scope
}
