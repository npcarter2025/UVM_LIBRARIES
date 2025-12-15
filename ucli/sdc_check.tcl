#
#    Copyright (c) 2004 Synopsys...
#
#
#    File:    sdc_check.tcl
#    Summary: Synopsys sdc_check package
#             Routines associated with the runtime control of sdc check(s)
#             For example:
#                    sdc_check [-on|-off]
#
#    NOTE: disable/enable sdc checks using ucli command
#
#    Author: Soumadeep Basu

package require Tcl 8.3

package provide sdc_check 1.0


;#
;#  Extend the 'synopsys' package to support 'sdc_check'
;#
namespace eval synopsys {

    proc sdc_check { args } {
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "sdc_check" ]
        if {$validState != "OK" } {
            return -code error $validState
        }

        if [synUtils::matches "-help" $args] {
            return [help synopsys::sdc_check]
        }

        set argCount [ llength $args ]

        if { $argCount != 1 } {
            return -code error [synUtils::ucliMsgReport UCLI-062 sdc_check]
        }

        # initialize variables to the default value

        # parse command and options
        set arg0 [ lindex $args 0]

        # mode is 1 with arg0=-on
        set modeVal 1
        if { [synUtils::matches "-on" $arg0] } {
            set modeVal 1
        } else {
            if { [synUtils::matches "-off" $arg0] } {
                set modeVal 0
            } else {
                return -code error [synUtils::ucliMsgReport UCLI-003 $arg0 sdc_check]
            }
        }

        # register callbacks
        register::preExists "synopsys::sdc_check" [list $args]

        # send ICL to tool and get tool response
        set rtn [ synUtils::sendTool2 _icl_sdc_check $arg0 ]

        # register post callback
        register::postExists "synopsys::sdc_check" $rtn [list $args]

        return  $rtn
    }
}


;# -----------------------------------------------------------
;#  sdc_check namespace
;# -----------------------------------------------------------

namespace eval sdc_check {

    variable _ICL

    # Fill ICL supported  -- match cmd options with ICL
    array set _ICL { sdc_check        _icl_sdc_check }

    # debug variables
    variable _sTrace 0
}

;# -----------------------------------------------------------
;#  sdc_check initialization routines
;# -----------------------------------------------------------

proc sdc_check::_init { } { }
namespace eval sdc_check { _init }   ;# force initial settings


;# -----------------------------------------------------------
;#  sdc_check procedures
;# -----------------------------------------------------------

;#-------------------------------------------------------------------
;#  Man/help for 'sdc_check'
;#-------------------------------------------------------------------

helpdoc set {synopsys::sdc_check} {
    brief    [sdc_check::_manSdcCheckText]
    usage    [sdc_check::_manSdcCheckBase]
    options  { subst }
}

;#  Callable from outside
;#  usage: sdc_check::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
proc sdc_check::help { {type text} } {
    set msg ""
    switch -glob -- $type {
        text { append msg [_manSdcCheckText ] }
        info { append msg [_manSdcCheckInfo ] }
        default { append msg [_manSdcCheckInfo] }
    }
    return $msg
}

proc sdc_check::_manSdcCheckText { } {
    return "Switch sdc checks on/off"
}

;#
;#  Return the valid options for the command '-info'
;#
proc sdc_check::_manSdcCheckInfo { } {
    set msg "sdc_check\t\t"
    append msg "[_manSdcCheckText]\n"
    append msg "usage:\n"
    append msg "[_manSdcCheckBase]\n"
    return [string trim $msg]
}

proc sdc_check::_manSdcCheckBase { } {
    variable _ICL

    ;#if { ! [synUtils::checkSupported sdc_check _ICL] } { return }
    set msg "      sdc_check <-on|-off>  \n"
    append msg "   start the sdc checks with on/off args \n"
    return $msg
}
