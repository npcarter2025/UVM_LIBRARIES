########################################
# Version update:
#   1.0 : Original version
# Mansour Amirfathi Version 1.0 09/07/2011
#****************************************

package require Tcl 8.3
package provide snps_run_trace 1.0
package require synannex

namespace eval snps_run_trace {
    variable cntrlc_flag "step"
}


proc ::snps_run_trace::SimInterrupt {EndTime step_string} {
    variable cntrlc_flag
    set cntrlc_flag [senv stopReason]
    set CurTime [lindex [senv time] 0]
    # check endtime
    if { $CurTime >= $EndTime && $EndTime != 0 } {
        set cntrlc_flag "external_intr"
    }
}


proc ::snps_run_trace::run_trace {args NumIsStep Step2Name} {
    variable cntrlc_flag
    set cntrlc_flag "step"
    fconfigure stdin -blocking 0 -buffering none
    set RunTime [eval calc_time $args]
    if {$RunTime == ""} {
        set EndTime 0
    } else {
        set EndTime  $RunTime
    }

    set cnt_steps 0
    while {$cntrlc_flag == "step" } {
        set step_output [step]
        if { $Step2Name == 0 } {
            puts "[senv time]: $step_output"
        } else {
            puts $Step2Name "[senv time]: $step_output"
        }
        set cntrlc_flag [senv stopReason]
        if { $NumIsStep == 0 || $EndTime == 0} {
            # arg is time
            SimInterrupt $EndTime  $cntrlc_flag
        } else {
            incr cnt_steps
            if { $cnt_steps == $args} {
                set cntrlc_flag "end_of_steps"
            }
        }
    }
}



proc ::snps_run_trace::calc_time {args} {
    set argCount [ llength $args ]
    set Value 0
    set Timeunit ""
    if { $argCount == 0 } {
        set RunTime ""
    } elseif { $argCount == 1 } {
        regexp -nocase {(.*[0-9])(.*s)} $args all Value Timeunit
        if { $Timeunit != "" } {
            set  NewTime [string tolower $args]
            set RunTime [watch::_relativeTime $NewTime]
        } else {
            set NewTime $args
            set RunTime [watch::_relativeTime $NewTime]
        }
    } elseif { $argCount == 2 }  {
        set Value [lindex $args 0]
        set Timeunit [lindex $args 1]
        set NewTime [string tolower "$Value$Timeunit"]
        set RunTime [watch::_relativeTime $NewTime]
    } else {
        error " wrong arguments"
    }
    return $RunTime
}
