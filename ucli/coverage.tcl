#
#    Copyright (c) 2004 Synopsys...
#
#
#    File:    coverage.tcl
#    Summary: Synopsys ace package
#             Routines support coverage commands set in UCLI
#             For example:
#                    coverage -tgl  off/on
#                    coverage -line off/on
#
#    NOTE: Evaluate coverage command
#
#    Author: Jing Yao

package require Tcl 8.3

package provide coverage 1.0


;#
;#  Extend the 'synopsys' package to support 'coverage'
;#
namespace eval synopsys {

    proc coverage { args } {
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "coverage" ]
        if {$validState != "OK" } {
            return -code error $validState
        }

        ;# Ensure the option value was specified
        if { [synUtils::matches "-help" $args] } {
            set msg "[help synopsys::coverage]\n"
            return $msg
        }
        if { $args == "" } {
            ;#At least one argument expected to 'coverage'
            return -code error [synUtils::ucliMsgReport UCLI-080 one coverage coverage]
        }

        set arg_len [ llength $args ]

        set tgl_status ""
        set line_status ""

        if { $arg_len >= 1 } { set option [ lindex $args 0 ] }

        if { $arg_len == 1  &&  ([synUtils::matches "-tgl" $option] || [synUtils::matches "-line" $option]) } {
            return -code error [synUtils::ucliMsgReport UCLI-001 $option "" "on/off" coverage]
        } elseif { $arg_len == 1 } {
            return -code error [synUtils::ucliMsgReport UCLI-003 $option coverage]

        } elseif { $arg_len >=2 } {
            for { set idx 0 } { $idx < $arg_len } { incr idx } {
                set option [lindex $args $idx]
                if { [synUtils::matches "-tgl" $option] } {
                    incr idx
                    set tgl_status [lindex $args $idx]
                } elseif { [synUtils::matches "-line" $option] } {
                    incr idx
                    set line_status [lindex $args $idx]
                } else {
                    return -code error [synUtils::ucliMsgReport UCLI-001 $option "" "on/off" coverage]
                }
            }
        }

        register::preExists "synopsys::coverage" [list $tgl_status $line_status]

        set rtn [ synUtils::sendTool2 _icl_coverage $tgl_status $line_status ]

        register::postExists "synopsys::coverage" $rtn [list $tgl_status $line_status]

        return  $rtn
    }
}


;# -----------------------------------------------------------
;#  Coverage namespace
;# -----------------------------------------------------------

namespace eval coverage {

    variable _ICL

    # Fill ICL supported  -- match cmd options with ICL
    array set _ICL { coverage    _icl_coverage }

    # debug variables
    variable _sTrace 0
}

;# -----------------------------------------------------------
;#  Coverage initialization routines
;# -----------------------------------------------------------

proc coverage::_init { } { }
namespace eval coverage { _init }   ;# force initial settings


;# -----------------------------------------------------------
;#  Coverage procedures
;# -----------------------------------------------------------

;#-------------------------------------------------------------------
;#  Man/help for 'coverage'
;#-------------------------------------------------------------------

helpdoc set {synopsys::coverage} {
    brief    [coverage::_manCoverageText]
    usage    [coverage::_manCoverageBase]
    options  { subst }
}

;#  Callable from outside
;#  usage: coverage::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
proc coverage::help { {type text} } {
    set msg ""
    switch -glob -- $type {
        text { append msg [_manCoverageText ] }
        info { append msg [_manCoverageInfo ] }
        default { append msg [_manCoverageInfo] }
    }
    return $msg
}

proc coverage::_manCoverageText { } {
    return "Evaluate coverage command(s)"
}

;#
;#  Return the valid options for the command '-info'
;#
proc coverage::_manCoverageInfo { } {
    set msg "[_manCoverageText]\n"
    append msg "usage:\n"
    append msg "[_manCoverageBase]\n"
    return [string trim $msg]
}

proc coverage::_manCoverageBase { } {
    variable _ICL

    ;#if { ! [synUtils::checkSupported coverage  _ICL] } { return }
    set    msg "      coverage -tgl  \[on|off\] -line \[on|off\] \n"
    append msg "      \[-tgl on|off\]  (turn on/off toggle coverage)\n"
    append msg "      \[-line on|off\] (turn on/off line coverage)\n"
    return $msg
}
