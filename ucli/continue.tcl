#
#    Copyright (c) 2004 Synopsys...
#
#
#    File:    continue.tcl
#    Summary: Synopsys continue package
#             Routines associated with returning control back to tool
#             For example:
#                    continue
#
#    NOTE: Use of the 'run' command is preferred over 'continue'.
#
#    Author:  Leigh Brady

package require Tcl 8.3

package provide continue 1.0


;#
;#  Extend the 'synopsys' package to support 'continue'
;#
namespace eval synopsys {

    #
    #  return control back to the tool to allow simulation to continue
    #
    proc continue { args } {
        # Check whether the command is even valid to run at this stage.
        # Validity check is needed as now user can execute Tcl commands
        # thru PLIs using mhpi_ucliTclExec calls and during PLI calls
        # time advancing routines are prohibited. Kaushal 03 Jul 08
        set validState [ synUtils::validateCmdToRun "continue" ]
        if {$validState != "OK" } {
            return -code error $validState
        }
        set ucliGUI::state running
        set code [catch { eval continue::continue $args } result]
        set ucliGUI::state [synEnv::getValue state]
        return -code $code $result
    }

}


;# -----------------------------------------------------------
;#  Continue namespace
;# -----------------------------------------------------------

namespace eval continue {

    variable _ICL

    # Fill ICL supported  -- match cmd options with ICL
    array set _ICL { continue    _icl_continue }

    # debug variables
    variable _sTrace 0
}

;# -----------------------------------------------------------
;#  Continue initialization routines
;# -----------------------------------------------------------

;# NOTE: synopsys::continue is only used by GUI; customers use "run" cmd
;#    proc continue::_init { } { help::register "synopsys::continue" "continue::help" }
;#    namespace eval continue { _init }   ;# force initial settings


;# -----------------------------------------------------------
;#  Continue procedures
;# -----------------------------------------------------------

proc continue::continue { args } {
    variable _sTrace

    set arglist_length [ llength $args ]
    if { $arglist_length == 1 && [synUtils::matches "-help" $args] } {
        return [continue::help info]
    } elseif { $arglist_length == 1  && [synUtils::matches "-resume" $args] } {
        if { $synUtils::StopCode(type) != "external_intr" } {
            return "continue -resume not sent; simulator is not at a temporary stop"
        }
    } elseif {  $arglist_length > 0 } {
        ;#no arguments expected
        return -code error [synUtils::ucliMsgReport UCLI-061 continue]
    }

    ucliCore::Verify_Sim_Tool_Is_Attached "'run'"
    if [info exists synopsys::env(hasZebu)] dump::SimXLPendingEnable
    if !$arglist_length run::runkeep_cleanup

    register::preExists "synopsys::continue" {}

    ;# See run.tcl for comments about auto_continue_after_bp
    set run::auto_continue_after_bp 0
    set keep_going 1

    while { $keep_going } {
        set keep_going 0

        synEnv::setValue state "running"   ;# change env(state) -> running
        set ucliGUI::state [synEnv::getValue state]

        set rtn [ synUtils::sendTool2 -active _icl_continue $args ]
        if [ucliCore::isRestoreThroughStask] {
            set keep_going 1
            continue
        }
        if {$_sTrace} {
            puts "s::continue - rtn is '$rtn'"
            puts "after _icl_continue $args sent -- About to call 'caughStopStatus'"
        }
        if [synUtils::isStopState] { append rtn [synUtils::caughtStopStatus] }
        if {$_sTrace} { puts "after 'caughtStopStatus'" }
        if { [synopsys::do::return_code] != "ok" } break

        if { $run::auto_continue_after_bp } { set keep_going 1 }
    }

    register::postExists "synopsys::continue" $rtn {}
    ;# for GUI, still echo the message to let user know why simulation stopped
    if { [info exists ucliGUI::GUI] && $ucliGUI::GUI == 1 } {
        puts "$rtn"
        return -code [synopsys::do::return_code] ""
    } else {
        return -code [synopsys::do::return_code] $rtn
    }
}

;#-------------------------------------------------------------------
;#  HACK to distinguish between INTEL and INTELSV branches. Should
;#  be deleted in the future.
;#-------------------------------------------------------------------
proc continue::supportsResume { } {
    return "ok"
}

;#-------------------------------------------------------------------
;#  Man/help for 'continue'
;#-------------------------------------------------------------------

;#  Callable from outside
;#  usage: continue::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
;#       'full' gives long  description
;#       'example' gives example usage
proc continue::help { {type text} } {
    set msg ""

    switch -glob -- $type {
        text { append msg  [_manContinueText ] }
        info { append msg [_manContinueInfo ] }
        full { append msg [_manContinueFull ] }
        examples { append msg [_manContinueExamples ] }
        default { append msg [_manContinueInfo] }
    }
    return $msg
}

proc continue::_manContinueText { } {
    return "Pass control to the tool for processing to continue"
}

;#
;#  Return the valid options for the command '-info'
;#
proc continue::_manContinueInfo { } {
    set msg "[_manContinueText]\n"
    append msg "usage: \n"
    append msg "[_manContinueBase]\n"
    return [string trim $msg]
}

proc continue::_manContinueBase { } {
    variable _ICL

    if { ! [synUtils::checkSupported continue _ICL] } { return }
    set    msg "    continue \n"
    append msg "          ;# pass control to tool \n"
    return $msg
}


;#
;#  Full help for continue (help -full continue)
;#
proc continue::_manContinueFull {} {
    set msg "[_manContinueInfo]\n"
    append msg "\nExamples:\n"
    append msg "[_manContinueExamples]"
    return $msg
}


;#
;#  Continue examples
;#
proc continue::_manContinueExamples {} {
    variable _ICL

    if { ! [synUtils::checkSupported continue _ICL] } { return }

    set prompt [help::getPrompt]

    append msg "$prompt" "stop -relative 10 \n"
    append msg "1\n"
    append msg "$prompt" "scontinue \n"
    append msg "Stop point '1' triggered at time 10; '-absolute 10'\n"

    return $msg
}
