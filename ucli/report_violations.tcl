#
#    Copyright (c) 2004 Synopsys...
#
#
#    File:    report_violations.tcl
#    Summary: Synopsys report_violations package
#             Routines associated with the runtime control of report violations
#             For example:
#                    report_violations {-type { oob_index_rd | oob_index_wr | x_index_rd |
#                                               x_index_wr | lossy_conversion | enum_cast | ffdcheck }* 
#                                       -severity { warn | error } | -on | -off }
#
#    NOTE: runtime control of report violations
#
#    Author: Saurin Shroff

package require Tcl 8.3

package provide report_violations 1.0


;#
;#  Extend the 'synopsys' package to support 'report_violations'
;#
namespace eval synopsys {

    proc report_violations { args } {
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "report_violations" ]
        if {$validState != "OK" } {
            return -code error $validState
        }

        if [synUtils::matches "-help" $args] {
            return [help synopsys::report_violations]
        }

        set argCount [ llength $args ]
        if { $argCount < 3 } {
            return -code error [synUtils::ucliMsgReport UCLI-080 three report_violations report_violations]
        }
        if { $argCount > 4 } {
            return -code error [synUtils::ucliMsgReport UCLI-052 report_violations $argCount "4 or less"]
        }

        ## parse the command line
        ## -type is required.
        set arg0 [ lindex $args 0]
        if { ![synUtils::matches "-type" $arg0] } {
            return -code error [synUtils::ucliMsgReport UCLI-063 "\"$arg0\"" report_violations]
        }
        set typeList [ lindex $args 1]
        set typeListCount [ llength $typeList ]
        if  { $typeListCount < 1 } {
            return -code error [synUtils::ucliMsgReport UCLI-063 "\"$typeList\"" report_violations]
        }
        ## check correctness of each type arg.
        for {set idx 0} {$idx < $typeListCount} {incr idx} {
            set typeArg [lindex $typeList $idx]
            if {![synUtils::matches "x_index_rd" $typeArg] &&
                ![synUtils::matches "x_index_wr" $typeArg] &&
                ![synUtils::matches "oob_index_rd" $typeArg] &&
                ![synUtils::matches "oob_index_wr" $typeArg] &&
                ![synUtils::matches "lossy_conversion" $typeArg] &&
                ![synUtils::matches "enum_cast" $typeArg] &&
                ![synUtils::matches "ffdcheck" $typeArg] } {
                return -code error [synUtils::ucliMsgReport UCLI-063 "\"$typeArg\"" report_violations]
            }
        }

        ## one of -severity, -on or -off
        set arg2 [ lindex $args 2]
        if { [synUtils::matches "-severity" $arg2] } {
            set severity [ lindex $args 3]
            if { ![synUtils::matches "warn" $severity] && ![synUtils::matches "error" $severity] } {
                return -code error [synUtils::ucliMsgReport UCLI-063 "\"$severity\"" report_violations]
            }
            if { [synUtils::matches "error" $severity] } {
                set severity "fatal"
            }
        } else {
            if { $argCount > 3 } {
                return -code error [synUtils::ucliMsgReport UCLI-063 "\"$args\"" report_violations]
            }
            set severity [lindex $args 2]
            if { [synUtils::matches "-on" $severity ] } {
                set severity "on"
            } elseif { [synUtils::matches "-off" $severity ] } {
                set severity "off"
            } else {
                return -code error [synUtils::ucliMsgReport UCLI-063 "\"$severity\"" report_violations]
            }
        }
        set scope  [ synEnv::getValue scope ]
        set frame  [ synEnv::getValue frame ]
        set thread [ synEnv::getValue thread ]

        set rtn [ synUtils::sendTool2 _icl_report_violations $typeList $severity $scope $frame $thread]
    }
}


;# -----------------------------------------------------------
;#  report_violations namespace
;# -----------------------------------------------------------

namespace eval report_violations {

    variable _ICL

    # Fill ICL supported  -- match cmd options with ICL
    array set _ICL { report_violations    _icl_report_violations }

    # debug variables
    variable _sTrace 0
}

;# -----------------------------------------------------------
;#  report_violations initialization routines
;# -----------------------------------------------------------

proc report_violations::_init { } { }
namespace eval report_violations { _init }   ;# force initial settings


;# -----------------------------------------------------------
;#  report_violations procedures
;# -----------------------------------------------------------

;#-------------------------------------------------------------------
;#  Man/help for 'report_violations'
;#-------------------------------------------------------------------

helpdoc set {synopsys::report_violations} {
    brief    [report_violations::_manReportViolationsText]
    usage    [report_violations::_manReportViolationsBase]
    options  { subst }
}

;#  Callable from outside
;#  usage: report_violations::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
proc report_violations::help { {type text} } {
    set msg ""
    switch -glob -- $type {
        text { append msg [_manReportViolationsText ] }
        info { append msg [_manReportViolationsInfo ] }
        default { append msg [_manReportViolationsInfo] }
    }
    return $msg
}

proc report_violations::_manReportViolationsText { } {
    return "Set various xprop related report violations"
}

;#
;#  Return the valid options for the command '-info'
;#
proc report_violations::_manReportViolationsInfo { } {
    set msg "report_violations \t\t"
    append msg "[_manReportViolationsText]\n"
    append msg "usage:\n"
    append msg "[_manReportViolationsBase]\n"
    return [string trim $msg]
}

proc report_violations::_manReportViolationsBase { } {
    variable _ICL

    set msg "      report_violations -type { oob_index_rd | oob_index_wr | x_index_rd | x_index_wr | lossy_conversion | enum_cast | ffdcheck }* | -severity { warn | error } | -on | -off "
    return $msg
}
