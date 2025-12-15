;# #############################################################
;# AY - Automated testing for checkpoint feature.
;# #############################################################

namespace eval synopsys {

    rename run ucli_run

    proc chkpt_debug_puts { args } {
        if {[info exists ::env(CHKPT_AUTO_REGR_DEBUG)]} {
            puts "DEBUG: $args"
        }
    }

    proc run { args } {
        if {[info exists ::env(CHKPT_AUTO_REGR)]} {
            chkpt_debug_puts "args is $args"
            set timeargs [string trim $args]
            chkpt_debug_puts "now args is $timeargs"
            if {[expr {[string first {-relative} $timeargs] == 0}]} {
                set timeargs [string replace $timeargs 0 [string length {-relative}] {}]
                chkpt_debug_puts "after removing relative, we get args = $timeargs"
            } else {
                chkpt_debug_puts "$timeargs does NOT start with -relative"
            }
            set timeunit ""
            set lastchar [string index $timeargs end]
            if {[string equal $lastchar s]} {
                set secondlastchar [string index $timeargs end-1]
                chkpt_debug_puts "secondlastchar is $secondlastchar"
                if {[string equal $secondlastchar m]} {
                    set timeunit ms
                } elseif {[string equal $secondlastchar u]} {
                    set timeunit us
                } elseif {[string equal $secondlastchar n]} {
                    set timeunit ns
                } elseif {[string equal $secondlastchar p]} {
                    set timeunit ps
                } elseif {[string equal $secondlastchar f]} {
                    set timeunit fs
                } elseif {[string is digit $secondlastchar]} {
                    set timeunit s
                } else {
                    ;# unknown and not supported
                    ucli_run $args
                    return
                }
                set timeprecision [string trim [senv timePrecision]]
                chkpt_debug_puts "time precision is $timeprecision"
                if {[expr {[string last $timeunit $timeprecision]==-1}]} {
                    ;# do not support conversion yet
                    chkpt_debug_puts "precision conversion is not supported, run regular run command and return"
                    ucli_run $args
                    return
                }
            }
            set timeargslen [string length $timeargs]
            set timeunitlen [string length $timeunit]
            set timelen [expr $timeargslen - $timeunitlen - 1]
            set timeargs [string range $timeargs 0 $timelen]
            chkpt_debug_puts "timeargs is now $timeargs"
            if {[string is double -strict $timeargs] == 1} {
                set method $::env(CHKPT_AUTO_REGR)
                chkpt_debug_puts "running run command with integer args = $args and method = $method"
                run_chkpt_auto_regr $method $timeargs $timeunit
            } else {
                chkpt_debug_puts "$timeargs is not strictly double"
                ucli_run $args
            }
        } else {
            ucli_run $args
        }
    }

    proc run_chkpt_auto_regr { method period timeunit } {
        chkpt_debug_puts "Inside run_chkpt_auto_regr: method = $method, period = $period, timeunit = $timeunit"
        ;# if the time period given to run command is too short, use simple method
        set minunit 1

        if {[expr {[string length $timeunit] > 0}]} {
            set timeprecision [senv timePrecision]
            set minunitlen [expr {[string length $timeprecision] - [string length $timeunit] -1}]
            set minunit [string trim [string range $timeprecision 0 $minunitlen]]
            chkpt_debug_puts "minimum unit is $minunit with time unit $timeunit"
        }

        if {[expr {$period < (4 * $minunit)}]} {
            chkpt_debug_puts "period is too short, using method 0"
            set method 0
        }

        ;# now only support 3 methods
        if {[expr {$method > 2}]} {
            chkpt_debug_puts "using method 2"
            set method 2
        }

        switch $method {
            "0" {
                set cpid1 [checkpoint -add]
                ucli_run $period$timeunit
                checkpoint -join $cpid1
                ucli_run $period$timeunit
            }
            "1" {
                chkpt_debug_puts "using method 1"
                set section [expr {[expr {int($period / $minunit / 4)}] * $minunit}]
                chkpt_debug_puts "section is $section"
                ucli_run $section$timeunit
                set cpid1 [checkpoint -add]
                ucli_run $section$timeunit
                set cpid2 [checkpoint -add]
                ucli_run $section$timeunit
                set cpid3 [checkpoint -add]
                ;# running another section, not necessarily reaching the end of period
                ucli_run $section$timeunit
                checkpoint -join $cpid3
                checkpoint -join $cpid2
                checkpoint -join $cpid1
                set rest [expr {$period - $section}]
                ucli_run $rest$timeunit
            }
            "2" {
                config -autocheckpoint on
                set section [expr {[expr {int($period / $minunit / 4)}] * $minunit}]
                set cpid1 [checkpoint -add]
                ucli_run $section$timeunit
                set cpid2 [checkpoint -add]
                ucli_run $section$timeunit
                set cpid3 [checkpoint -add]
                ucli_run $section$timeunit
                set cpid4 [checkpoint -add]
                ;# running another section, not necessarily reaching the end of period
                ucli_run $section$timeunit
                checkpoint -join $cpid4
                ucli_run $section$timeunit
                checkpoint -join $cpid3
                ucli_run $section$timeunit
                checkpoint -join $cpid2
                ;# leaving two checkpoints at the begging and the current location
                set rest [expr {$period - $section}]
                ucli_run $rest$timeunit
                config -autocheckpoint off
            }
            default {
                ;# actually, we should not reach here
                ucli_run $period$timeunit
            }
        }
    }

}
