#
#    Copyright (c) 2004 Synopsys...
#
#
#    File:    call.tcl
#    Summary: Synopsys call package
#             Routines associated with calling a system task within the tool
#             For example:
#                 synopsys::call {<systemTask>}      // execute a system taks
#
#    Author:  Leigh Brady

package require Tcl 8.3

package provide call 1.0

;#
;#  Extend the 'synopsys' package to support 'call'
;#
namespace eval synopsys {

    ;#  Pass a tool task/function call along to the tool
    proc call { args } {
        if { $args == "" } {
            ;# one argument expected
            return -code error [synUtils::ucliMsgReport UCLI-062 call]
        }

        if { [synUtils::matches "-help" $args] } {
            return [help synopsys::call]
        }

        # Check whether the command is even valid to run at this stage.
        # Validity check is needed as now user can execute Tcl commands
        # thru PLIs using mhpi_ucliTclExec calls and during PLI calls
        # time advancing routines are prohibited. Kaushal 03 Jul 08
        if { [catch {lindex $args 0} cmdName] } {
            set cmdName $args
        }
        if { $cmdName == "mhpiUclisps_interactive" } {
            ;# OK for svInit phase
            set validState [ synUtils::validateCmdToRun "callFsdbCmd0" ]
        } elseif { [string match {mhpiUclifsdb*} $cmdName] || \
                    [string match {mhpiUclisps_interactive*} $cmdName] || \
                    [string match {mhpiUcliridbDump*} $cmdName] } {
            set validState [ synUtils::validateCmdToRun "callFsdbCmd" ]
        } else {
            set validState [ synUtils::validateCmdToRun "call" ]
        }
        if {$validState != "OK" } {
            return -code error $validState
        }

        # Some commands need a special handling in "keep future" mode.
        set command ""
        if { [string match {mhpiUclifsdb*} $cmdName] } {
            set command "FSDB dump"
            if {[string first "mhpiUclifsdbDumpfile" $args] >= 0} {
                # After restore Verdi can call the above command 
                # when execution is in past. 
                # Ignore command in this case.
                set command "ignore"
            }
            if {[string first "mhpiUclifsdbDumpflush" $args] >= 0} {
                set command "ignore"
            }
            if {[string first "mhpiUclifsdbDumpFinish" $args] >= 0} {
                set command "finish"
            }
        }

        set callCommand [reverse::callChangesSimulationState $args]
        if {$callCommand != ""} {
            set command $callCommand
        }

        if {$command != ""} {
            if {[checkpoint::executionInPast]} {
                if {$command=="ignore"} {
                    # Ignore 'fsdbDumpflush' command.
                    return
                } elseif {$command=="finish"} {
                    # We need to rewind to active point and leave RO mode
                    # to correctly finalize FSDB file.
                    checkpoint::joinActivePoint
                } else {
                    return -code error [synUtils::ucliMsgReport UCLI-REV-RO $command]
                }
            } elseif {$command=="FSDB dump"} {
                # After dump simulation FSDB state will be changed, hence
                # we need to delete active point if present.
                checkpoint::checkDeleteActivePoint
            }
        }

        register::preExists "synopsys::call" [list $args]

        set scope [synEnv::getValue scope]
        set frame [synEnv::getValue frame]
        set thread [synEnv::getValue thread]

        ;# Check if need to update env state because FollowActiveScopes changed
        synEnv::followActiveScopeEnvUpdate

        set task [join $args]
        set rtn [synUtils::sendTool2 _icl_call $task $scope $frame $thread]

        register::postExists "synopsys::call" $rtn $args

        if { [synUtils::isStopState] } {
            synUtils::caughtStopStatus
        }
        return $rtn
    }

    ;# use the _icl_call routine to configure NTBGUI
    proc tbgui { args } {

        set options "debug_on_start, debug_on_error, debug_on_interrupt, debug_off"

        if { [synUtils::matches "-help" $args] } {
            return "tbgui options are $options"
        }

        ;# always pass "+tbgui" first so _icl_call code will know this
        ;# is a backdoor to NTB configuration, not a $task call
        set arglist "+tbgui"

        set on 0
        set off 0

        foreach arg $args {
            if { [string equal "debug_off" $arg] } {
                lappend arglist "debug_off"
                set off 1
            } elseif { [string equal "debug_on_error" $arg] } {
                lappend arglist "debug_on_error"
                set on 1
            } elseif { [string equal "debug_on_start" $arg] } {
                lappend arglist "debug_on_start"
                set on 1
            } elseif { [string equal "debug_on_interrupt" $arg] } {
                lappend arglist "debug_on_interrupt"
                set on 1
            } else {
                return -code error [synUtils::ucliMsgReport UCLI-110 $options "'debug_off', 'debug_on_error', 'debug_on_start', or 'debug_on_interrupt'"]
            }
        }

        if { $on && $off } {
            set msg "debug_off cannot be used with debug_on options"
            return -code error [synUtils::ucliMsgReport UCLI-004 debug_off debug_on call]
        }

        set scope [synEnv::getValue scope]
        set frame [synEnv::getValue frame]
        set thread [synEnv::getValue thread]

        set task [join $arglist]

        if {$on || $off} {
            cbug::tbgui_cb $on $task
        }
        return [synUtils::sendTool2 _icl_call $task $scope $frame $thread]

    } ;# tbgui

}


;# -----------------------------------------------------------
;#  Call namespace
;# -----------------------------------------------------------

namespace eval call {

    variable _ICL         ;# store ICL with command options

    # Fill ICL supported
    array set _ICL { call _icl_call }

    # debug variables
    variable _cTrace 0
}


;# -----------------------------------------------------------
;#  Call initialization routines
;# -----------------------------------------------------------
proc call::_init { } {
}

namespace eval call { _init }   ;# force initial settings


#-----------------------------------------------------------------
#  Man/help for 'call'
#-----------------------------------------------------------------

helpdoc set {synopsys::call} {
    brief    [call::_manCallText]
    usage    [call::_manCallBase]
    examples [call::_manCallExamples]
    options  { subst }
}

;#  Callable from outside
;#  usage: call::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
;#       'full' gives long  description
;#       'example' display examples
proc call::help { {type text} } {
    variable _ICL
    set msg ""
    # return if 'call' not registered
    ;# if { ! [synUtils::checkSupported call _ICL] } { return }

    switch -glob -- $type {
        text { append msg  [_manCallText ] }
        info { append msg [_manCallInfo ] }
        full { append msg [_manCallFull ] }
        example { append msg [_manCallExamples ] }
        default { append msg [_manCallInfo] }
    }
    return $msg
}

proc call::_manCallText { } {
    ;#variable _ICL
    ;#if { ! [synUtils::checkSupported call _ICL] } { return }
    return "Execute a Verilog system task/function, a Verilog PLI task/function, or a VHDL foreign procedure"
    ;#return "Execute a system task/function(/DKI routine) within the tool"
}

;#
;#  Return the valid options for the command '-info'
;#
proc call::_manCallInfo { } {
    set msg "[_manCallText]\n"
    append msg "usage: \n"
    append msg "[_manCallBase]"
    return [string trim $msg]
}

proc call::_manCallBase { } {
    set msg "    call <tool_routine>         ;# execute a tool routine\n"
    return $msg
}

;#
;#  Full help for call (help -full call)
;#
proc call::_manCallFull {} {
    set msg "[_manCallInfo]\n"
    append msg "\nExamples:\n"
    append msg "[_manCallExamples]"
    return $msg
}

;#
;#  Call examples
;#
proc call::_manCallExamples {} {

    set prompt [help::getPrompt]

    append msg "$prompt" "call {\$display(\"Hello!\")}     ;# execute a system task \n"
    append msg "Hello!\n"
    return $msg
}
