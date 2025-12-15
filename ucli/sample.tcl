#
#    Copyright (c) 2004 Synopsys...
#
#
#    File:    sample.tcl
#    Summary: Synopsys sample package
#             Routines associated with the AURA runtime handle of sample object
#             For example:
#                    sample -create <clock>
#                    sample -id <sample_id> -hwtrace <hwtrace_id_list>
#                    sample -id <sample_id> on|off
#                    sample -delete <sample_id>  #NYI
#
#    NOTE: AURA runtime handle sample object
#
#    Author: Guoying Jin

package require Tcl 8.3

package provide sample 1.0


;#
;#  Extend the 'synopsys' package to support 'sample'
;#
namespace eval synopsys {

    proc sample { args } {
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "sample" ]
        if {$validState != "OK"} {
            return -code error $validState
        }

        if [synUtils::matches "-help" $args] {
            return [help synopsys::sample]
        }

        if { ![info exists synopsys::env(hasZebu)] } {
            return -code error [synUtils::ucliMsgReport UCLI-170 sample]
        }

        register::preExists "synopsys::sample" [list $args]

        # parse command and options
        eval sample::_parseOptions $args

        # send ICL to the tool and get a tool response
        set iclRtn [sample::_issueICL]
        register::postExists "synopsys::sample" $iclRtn [list $args]

        return $iclRtn
    }
}


;# -----------------------------------------------------------
;#  sample namespace
;# -----------------------------------------------------------

namespace eval sample {
    variable Var ;# array containning args from cmd line
    variable Action; # array containning action from cmd line
}

;# -----------------------------------------------------------
;#  sample initialization routines
;# -----------------------------------------------------------

proc sample::_init { } { }
namespace eval sample { 
    _init 
}   ;# force initial settings


;# -----------------------------------------------------------
;#  sample procedures
;# -----------------------------------------------------------
proc sample::_parseOptions { args } {
    variable Var
    variable Action

    array unset Var
    array unset Action

    set argCount [ llength $args ] 
    for { set idx  0 } {$idx < $argCount} { incr idx } {
        set flag [lindex $args $idx]
        switch -glob -- $flag {
            -create {
                if [catch {synUtils::getNextArg $idx $argCount $args} nxt] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 $flag sample]
                }
                incr idx; set Var(Create) $nxt
            }
            -delete {
                if [catch {synUtils::getNextArg $idx $argCount $args} nxt] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 $flag sample]
                }
                incr idx; set Var(Delete) $nxt
            }
            -hwtrace {
                if [catch {synUtils::getNextArg $idx $argCount $args} nxt] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 $flag sample]
                }
                incr idx; set Var(Hwtrace) $nxt
                set Action(Hwtrace) 1
            }
            -id {
                if [catch {synUtils::getNextArg $idx $argCount $args} nxt] {
                    return -code error [synUtils::ucliMsgReport UCLI-079 $flag sample]
                }
                incr idx; set Var(Id) $nxt
            }
            off -
            on {
                set Action(Status) $flag
            }
            default {
                return -code error [synUtils::ucliMsgReport UCLI-003 $flag sample]
            }
        }
    }
    # verify legal argument combinations
    return [ _verifyArgCombo ]
}

proc sample::_verifyArgCombo {} {
    variable Var
    variable Action
    set optCount [array size Var]
    set actCount [array size Action]
    if { [ info exists Var(Create) ] } {
        if { $optCount == 1 && $actCount == 0 } return
        return -code error [synUtils::ucliMsgReport UCLI-060 -create sample]
    }
    if { [ info exists Var(Delete) ] } {
        if { $optCount == 1 && $actCount == 0 } return
        return -code error [synUtils::ucliMsgReport UCLI-060 -delete sample]
    }
    if { [ info exists Var(Id) ] } {
        if { [ info exists Action(Hwtrace) ] && [ info exists Action(Status) ] } {
            return -code error [synUtils::ucliMsgReport UCLI-004 -hwtrace $Action(Status) sample]
        }
        return
    }
    if { [ info exists Action(Hwtrace) ] } {
        return -code error [synUtils::ucliMsgReport UCLI-005 -hwtrace -id sample]
    }
    if { [ info exists Action(Status) ] } {
        return -code error [synUtils::ucliMsgReport UCLI-005 $Action(Status) -id sample]
    }
}

proc sample::_issueICL { } {
    variable Var
    variable Action

    set rst ""
    if { [ info exists Var(Create) ] } {
        if [catch {synUtils::sendTool2 _icl_simxlzebu_sample 0 $Var(Create)} rst] {
            return -code error $rst
        }
        return $rst
    }
    if { [ info exists Var(Delete) ] } {
        if [catch {synUtils::sendTool2 _icl_simxlzebu_sample 1 $Var(Delete)} rst] {
            return -code error $rst
        }
        return $rst
    }
    if { [ info exists Var(Id) ] } {
        if { [ info exists Action(Hwtrace) ] } {
            if [catch {synUtils::sendTool2 _icl_simxlzebu_sample 2 $Var(Id) $Action(Hwtrace) $Var(Hwtrace)} rst] {
                return -code error $rst
            }
        } elseif { [ info exists Action(Status) ] } {
            if [catch {synUtils::sendTool2 _icl_simxlzebu_sample 3 $Var(Id) $Action(Status)} rst] {
                return -code error $rst
            }
        }
    }
    return $rst
}

;#-------------------------------------------------------------------
;#  Man/help for 'sample'
;#-------------------------------------------------------------------

helpdoc set {synopsys::sample} {
    brief    [sample::_manSampleText]
    usage    [sample::_manSampleUsage]
    options  { subst }
}

;#  Callable from outside
;#  usage: sample::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
proc sample::help { {type text} } {
    set msg ""
    switch -glob -- $type {
        text { append msg [_manSampleText ] }
        info { append msg [_manSampleInfo ] }
        default { append msg [_manSampleInfo] }
    }
    return $msg
}

proc sample::_manSampleText { } {
    return "Create/handle/delete sample object. This command is available in SimXL mode only"
}

;#
;#  Return the valid options for the command '-info'
;#
proc sample::_manSampleInfo { } {
    set msg "sample\t\t"
    append msg "[_manSampleText]\n"
    append msg "usage:\n"
    append msg "[_manSampleUsage]\n"
    return [string trim $msg]
}

proc sample::_manSampleUsage { } {
    append msg "[_manSampleCreate] \n"
    append msg [_manSampleDelete]
}

proc sample::_manSampleCreate { } {
    set msg "      sample -create <clock>"
    return $msg
}

proc sample::_manSampleDelete { } {
    set msg "      sample -delete <sample_id>"
    return $msg
}
