#
#    Copyright (c) 2004 Synopsys...
#
#
#    File:    change.tcl
#    Summary: Synopsys change package
#             Routines associated with changing the value of variable
#             For example:
#                  change <nid> <value> // change the value of nested identifier
#
#    Author:  Leigh Brady

package require Tcl 8.3

package provide change 1.0


;#
;#  Extend the 'synopsys' package to support 'change'
;#
namespace eval synopsys {

    ;#
    ;#  Change(set) the value of a variable
    ;#
    proc change { args } {
        # The change command is obsolete, but still used in some regression and
        # benchmarks
        if {![change::_regr_mode]} {
            return -code error [synUtils::ucliMsgReport UCLI-164]
        }
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "change" ]
        if {$validState != "OK" } {
            return -code error $validState
        }
        set arglist_length [ llength $args ]
        if { $arglist_length == 1 &&  [synUtils::matches "-help" $args]} {
            return [help synopsys::change]
        } elseif { $arglist_length != 2 } {
            return -code error [synUtils::ucliMsgReport UCLI-111 "change <name> <value>" change]
        }

        set name [ lindex $args 0 ]
        set value [ lindex $args 1 ]

        register::preExists "synopsys::change" [list $name $value]

        set scope  [ synEnv::getValue scope ]
        set frame  [ synEnv::getValue frame ]
        set thread [ synEnv::getValue thread ]

        set thisRtn [ synUtils::sendTool2 _icl_valueSet \
                $name $value $scope $frame $thread ]

        register::postExists "synopsys::change" $thisRtn [list $name $value]

        return $thisRtn
    }
}


;# -----------------------------------------------------------
;#  Change namespace
;# -----------------------------------------------------------

namespace eval change {

    variable _ICL

    # Fill ICL supported  -- match cmd options with ICL
    array set _ICL { change    _icl_valueSet }

    # debug variables
    variable _cTrace 0
}

;# this proc is copy from cbug.tcl
proc change::_regr_mode {} {
    if { [info exists ::env(VCS_RUNNING_REGRESSION)] } { return 1 }
    if { [info exists ::env(SCSIM_RUNNING_REGRESSION)] } { return 1 }
    if { [info exists ::env(VCS_RUNNING_BENCHMARK)] } { return 1 }
    return 0
}

;# -----------------------------------------------------------
;#  Change initialization routines
;# -----------------------------------------------------------
proc change::_init { } {
    ;# change command is now obsolete; removing help registration
    ;# but leaving the command active so existing scripts will work.
}

namespace eval change { _init }   ;# force initial settings


;# -----------------------------------------------------------
;#  Change procedures
;# -----------------------------------------------------------

;#-------------------------------------------------------------------
;#  Man/help for 'change'
;#-------------------------------------------------------------------

helpdoc set {synopsys::change} {
    brief    [change::_manChangeText]
    usage    [change::_manChangeBase]
    examples [change::_manChangeExamples]
    options  { subst hidden }
}

;#  Callable from outside
;#  usage: change::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
;#       'full' gives long  description
proc change::help { {type text} } {
    set msg ""

    switch -glob -- $type {
        text { append msg  [_manChangeText ] }
        info { append msg [_manChangeInfo ] }
        full { append msg [_manChangeFull ] }
        examples { append msg [_manChangeExamples ] }
        default { append msg [_manChangeInfo] }
    }
    return $msg
}

proc change::_manChangeText { } {
    return "Change the value of a variable; the tool may override value"
}

;#
;#  Return the valid options for the command '-info'
;#
proc change::_manChangeInfo { } {
    set msg "[_manChangeText]\n"
    append msg "usage: \n"
    append msg "[_manChangeBase]\n"
    return [string trim $msg]
}


proc change::_manChangeBase { } {
    variable _ICL

    set    msg "    The 'change' command is obsolete - use 'force -deposit' instead.\n"
    append msg "    For more information, enter 'force -help' and refer to the UCLI User's Guide."

    if { ! [synUtils::checkSupported change _ICL] } { return }
    ;# The change command is not supported, the usage info is useless.
    ;#append msg "    change <nid> <value> \n"
    ;#append msg "        where 'nid' is a nested identifier (hierarchical path name)\n"
    ;#append msg "              'value' is the new value to be applied\n"
    return $msg
}


;#
;#  Full help for change (help -full change)
;#
proc change::_manChangeFull {} {
    set msg "[_manChangeInfo]\n"
    append msg "\nExamples:\n"
    append msg "[_manChangeExamples]"
    return $msg
}


;#
;#  Change examples
;#
proc change::_manChangeExamples {} {
    variable _ICL

    if { ! [synUtils::checkSupported change _ICL] } { return }

    set prompt [help::getPrompt]

    append msg "$prompt" "change clock 1\n"
    append msg "1\n"

    return $msg
}
