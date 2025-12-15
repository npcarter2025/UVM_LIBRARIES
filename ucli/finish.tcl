#
#    Copyright (c) 2004 Synopsys...
#
#
#    File:    finish.tcl
#    Summary: Synopsys finish package
#             Routines associated with finishing tool processing and
#                returning control back to UCLI
#             For example:
#                    finish
#
#    Author:  Leigh Brady

package require Tcl 8.3

package provide finish 1.0


;#
;#  Extend the 'synopsys' package to support 'finish'
;#
namespace eval synopsys {

    #
    #  Finish the tool processing
    #  return control back to the tool to allow the tool to finish
    #   and then return back to UCLI
    #
    proc finish { args } {
        # Check whether the command is even valid to run at this stage.
        # Validity check is needed as now user can execute Tcl commands
        # thru PLIs using mhpi_ucliTclExec calls and during PLI calls
        # time advancing routines are prohibited. Kaushal 03 Jul 08
        set validState [ synUtils::validateCmdToRun "finish" ]
        if {$validState != "OK" } {
            return -code error $validState
        }
        set ucliGUI::state running
        set code [catch { finish::finish $args } result]

        # Modify the checkpoint db changed flag
        set checkpoint::_checkpointDbChanged 0
        checkpoint::resetCheckpointIdx

        set ucliGUI::state [synEnv::getValue state]
        return -code $code $result
    }

}


;# -----------------------------------------------------------
;#  Finish namespace
;# -----------------------------------------------------------

namespace eval finish {

    variable _ICL

    # Fill ICL supported  -- match cmd options with ICL
    array set _ICL { finish    _icl_finish }

    # debug variables
    variable _fTrace 0
}

;# -----------------------------------------------------------
;#  Finish initialization routines
;# -----------------------------------------------------------
proc finish::_init { } { }

namespace eval finish { _init }   ;# force initial settings


;# -----------------------------------------------------------
;#  Finish procedures
;# -----------------------------------------------------------

proc finish::finish { args } {
    variable in_finish

    if { [llength $args] == 1 } {
        set args [lindex $args 0]
    }

    set arglist_length [ llength $args ]
    if { $arglist_length == 1 &&  [synUtils::matches "-help" $args] } {
        return [help synopsys::finish]
    } elseif { $arglist_length == 1 &&  ([synUtils::matches "-immediate" $args] || [synUtils::matches "-immediate_from_verdi" $args]) } {
        # Allow one hidden argument '-immediate'.
    } elseif { $arglist_length > 0} {
        return -code error [synUtils::ucliMsgReport UCLI-061 finish]
    }

    ;# Hack to prevent recursive finish call in ONEINTERP mode
    if { [info exists in_finish] } { return 3 }

    set in_finish 1

    if {[checkpoint::executionInPast]} {
        # We need to rewind to active point and leave RO mode
        # to correctly finalize FSDB file.
        checkpoint::joinActivePoint
    }

    register::preExists "synopsys::finish" {}

    # execute any registered event when the tool stops
    synUtils::_checkEventRegistry

    # check if there are open 'dump' files; if yes flush and close them
    # dump::finishCleanUp didn't close the vpd file since sva dump will
    # add info into vpd file when simulation finish
    if {[dump::queryDumping]} { dump::finishCleanUp }

    # send 'finish' to tool

    if {[ucliCore::toolActive]} {
        if {[ucliCore::cbugActive] && [ucliCore::cbugActivePoint]} {
            set rtn [ucliCore::stop_cbug finish]
        } else {
            set rtn [synUtils::sendTool -active _icl_finish $args]
        }
    } else {
        set rtn ""
    }

    if [synUtils::isStopState] { synUtils::caughtStopStatus }
    ;#ucliCore::_stopService

    register::postExists "synopsys::finish" $rtn {}

    unset in_finish

    return $rtn
}

;#-------------------------------------------------------------------
;#  Man/help for 'finish'
;#-------------------------------------------------------------------

helpdoc set {synopsys::finish} {
    brief    [finish::_manFinishText]
    usage    [finish::_manFinishBase]
    examples [finish::_manFinishExamples]
    options  { subst }
}

;#  Callable from outside
;#  usage: finish::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
;#       'full' gives long  description
;#       'example' gives example usage
proc finish::help { {type text} } {
    set msg ""

    switch -glob -- $type {
        text { append msg  [_manFinishText ] }
        info { append msg [_manFinishInfo ] }
        full { append msg [_manFinishFull ] }
        examples { append msg [_manFinishExamples ] }
        default { append msg [_manFinishInfo] }
    }
    return $msg
}

proc finish::_manFinishText { } {
    return "Allow the tool to finish then return control back to UCLI"
}

;#
;#  Return the valid options for the command '-info'
;#
proc finish::_manFinishInfo { } {
    set msg "[_manFinishText]\n"
    append msg "usage: \n"
    append msg "[_manFinishBase]\n"
    return [string trim $msg]
}

proc finish::_manFinishBase { } {
    variable _ICL

    if { ! [synUtils::checkSupported finish _ICL] } { return }
    set    msg "    finish   \n"
    append msg "            ;# pass control to tool to finish processing\n"
    return $msg
}


;#
;#  Full help for finish (help -full finish)
;#
proc finish::_manFinishFull {} {
    set msg "[_manFinishInfo]\n"
    append msg "\nExamples:\n"
    append msg "[_manFinishExamples]"
    return $msg
}


;#
;#  Finish examples
;#
proc finish::_manFinishExamples {} {
    variable _ICL

    if { ! [synUtils::checkSupported finish _ICL] } { return }

    set prompt [help::getPrompt]
    append msg "$prompt" "finish \n"
    append msg "           V C S   S i m u l a t i o n   R e p o r t \n"
    append msg "Time: 0\n"
    append msg "CPU Time:      0.010 seconds;       Data structure size:   0.0Mb\n"
    append msg "Wed Jun  9 12:18:05 2004\n"
    append msg "$prompt" " \n"

    return $msg
}
