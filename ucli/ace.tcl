#
#    Copyright (c) 2004 Synopsys...
#
#
#    File:    ace.tcl
#    Summary: Synopsys ace package
#             Routines support the commands set in nanosim
#             For example:
#                    ace <analog-cmd>
#
#    NOTE: Evaluate analog simulator command
#
#    Author: Jing Yao

package require Tcl 8.3

package provide ace 1.0


;#
;#  Extend the 'synopsys' package to support 'ace'
;#
namespace eval synopsys {

    proc ace { args } {
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "ace" ]
        if {$validState != "OK" } {
            return -code error $validState
        }
        # Ensure that a <cmdName> was specified
        if { $args == "" } {
            ;# one arg expected
            return -code error [synUtils::ucliMsgReport UCLI-062 ace]
        }

        if [synUtils::matches "-help" $args] {
            return [help synopsys::ace]
        }

        register::preExists "synopsys::ace" [list $args]

        set rtn [ synUtils::sendTool2 _icl_ace [join $args " "] ];# STAR 9000369014: update args to remove {}

        register::postExists "synopsys::ace" $rtn [list $args]

        return  $rtn
    }
}


;# -----------------------------------------------------------
;#  Ace namespace
;# -----------------------------------------------------------

namespace eval ace {

    variable _ICL

    # Fill ICL supported  -- match cmd options with ICL
    array set _ICL { ace    _icl_ace }

    # debug variables
    variable _sTrace 0
}

;# -----------------------------------------------------------
;#  Ace initialization routines
;# -----------------------------------------------------------

proc ace::_init { } { }
namespace eval ace { _init }   ;# force initial settings


;# -----------------------------------------------------------
;#  Ace procedures
;# -----------------------------------------------------------

;#-------------------------------------------------------------------
;#  Man/help for 'ace'
;#-------------------------------------------------------------------

helpdoc set {synopsys::ace} {
    brief    [ace::_manAceText]
    usage    [ace::_manAceBase]
    options  { subst }
}

;#  Callable from outside
;#  usage: ace::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
proc ace::help { {type text} } {
    set msg ""
    switch -glob -- $type {
        text { append msg [_manAceText ] }
        info { append msg [_manAceInfo ] }
        default { append msg [_manAceInfo] }
    }
    return $msg
}

proc ace::_manAceText { } {
    return "Evaluate analog simulator command"
}

;#
;#  Return the valid options for the command '-info'
;#
proc ace::_manAceInfo { } {
    set msg "[_manAceText]\n"
    append msg "usage:\n"
    append msg "[_manAceBase]\n"
    return [string trim $msg]
}

proc ace::_manAceBase { } {
    variable _ICL

    ;#if { ! [synUtils::checkSupported ace  _ICL] } { return }
    set    msg "      ace <analog-cmdName> \[options\] \[-help\] \n"
    return $msg
}
