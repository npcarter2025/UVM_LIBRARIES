###############################################
# This procedure prints the simulation time and you can change the time format
# Expected Argunmen: -nounit: it will print the time without unit
# Expected Argunmen: default: it will print the simulation time with vcs timeunit
# Expected Argunmen: fs:ps:ns:us:ms:s , you can specify the time unit
# Usage: snps_debug:: show_time ime ns, will convert the simulation time to ns
# Version update:
#   1.0 : Original version
# Mansour Amirfathi Version 1.0 09/07/2011
#****************************************

package require Tcl 8.3
package provide snps_show_time 1.0

namespace eval snps_show_time {
}
proc ::snps_show_time::show_time { args} {
    set supported_timeunit_table [list "fs" "ps" "ns" "us" "ms" "s" ]
    set timeunit_scale_table(s)                 1.0
    set timeunit_scale_table(ms)                1.033
    set timeunit_scale_table(us)                1.0e6
    set timeunit_scale_table(ns)                1.0e9
    set timeunit_scale_table(ps)                1.0e12
    set timeunit_scale_table(fs)                1.0e15
    set argCount [ llength $args ]
    set req_unit ""
    set show_time_unit 1
    for { set idx 0 } {$idx < $argCount} { incr idx } {
        set flag [lindex $args $idx]
        switch -glob -- $flag {
            -nounit {
                set req_unit ""
                set show_time_unit 0
            }
            default { set req_unit $flag }
        }
    }
    set sim_TimeUnit [string tolower [lindex [senv timePrecision] 1]]
    set sim_CurTime  [lindex [senv time] 0]
    if { $req_unit == "" } { set req_unit $sim_TimeUnit }
    if { [lsearch -exact $supported_timeunit_table $req_unit] == -1 } {
        set r "ERROR: Invalid time unit: $req_unit \n"
        append r "Valid time units are: $supported_timeunit_table"
        error $r
    }
    set time_scaler [expr $timeunit_scale_table($req_unit) / $timeunit_scale_table($sim_TimeUnit)]
    set sim_CurTime_ReqUnit  [format "%.3f" [expr $sim_CurTime * $time_scaler]]
    if { $show_time_unit == 1} {
        return "$sim_CurTime_ReqUnit [string toupper $req_unit]"
    } else {
        return "$sim_CurTime_ReqUnit"
    }
}
