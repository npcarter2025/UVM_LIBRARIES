#
#    Copyright (c) 2004 Synopsys...
#
#
#    File:    next.tcl
#    Summary: Synopsys next package
#             Routines associated with advancing the tool
#             For example:
#                    next                    // advance over the next command
#                    next -lang < verilog | VHDL | VERA | OVA | C>
#                    next -end               // advance sim to end of task/func
#    <NOT supported> next -thread <id>       // attach to thread id
#
#    Author:  Leigh Brady

package require Tcl 8.3

package provide next 1.0

;#
;#  Extend the 'synopsys' package to support 'next'
;#
namespace eval synopsys {

    ;#
    ;#  Advance the tool stepping over tasks/functions
    ;#
    proc next { args } {
        # Check whether the command is even valid to run at this stage.
        # Validity check is needed as now user can execute Tcl commands
        # thru PLIs using mhpi_ucliTclExec calls and during PLI calls
        # time advancing routines are prohibited. Kaushal 03 Jul 08
        set validState [ synUtils::validateCmdToRun "next" $args ]
        if {$validState != "OK" } {
            return -code error $validState
        }
        set ucliGUI::state running
        set code [catch { eval next::next $args } result]
        set ucliGUI::state [synEnv::getValue state]
        return -code $code $result
    }

}


;# -----------------------------------------------------------
;#  Next namespace
;# -----------------------------------------------------------

namespace eval next {

    variable Var          ;# array containing args from cmd line
    variable _Map         ;# array containing legal cmd line combinations
    variable _ICL         ;# store ICL with command options

    # Valid switch combination.
    set _Map(limit) "Thread End Reverse"
    set _Map(lang)  "Lang"

    # Fill ICL supported
    array set _ICL { \
                end      _icl_nextLimit \
                hdl      _icl_nextLimit \
                thread   _icl_nextLimit \
                macro    _icl_nextLimit \
                language _icl_next \
            }  ;# match cmd options with ICL
    ;# NOT SUPPORTED currently    thread _icl_nextLimit

    # debug variables
    variable _nTrace 0
}


;# -----------------------------------------------------------
;#  Next initialization routines
;# -----------------------------------------------------------
proc next::_init { } {

}

namespace eval next { _init }   ;# force initial settings


;# -----------------------------------------------------------
;#  Next procedures
;# -----------------------------------------------------------

proc next::next { args } {
    variable Var

    if { [llength $args] == 1 } {
        set args [lindex $args 0]
    }

    if [synUtils::matches "-help" $args] {
        return [help synopsys::next]
    }

    ucliCore::Verify_Sim_Tool_Is_Attached "'next'"
    if [info exists synopsys::env(hasZebu)] dump::SimXLPendingEnable
    run::runkeep_cleanup

    register::preExists "synopsys::next" $args

    # parse command and options
    eval next::_parseOptions $args

    if { [info exists Var(Reverse)] } {
        # This is needed for DVE to do rewind during reverse
        # execution correctly.
        set ucliGUI::state "stopped"

        if { [catch {next::reverse} rtn] == 1 } {
            return -code error $rtn
        }
    } else {
        checkpoint::checkDeleteActivePoint
        set startStep 0
        if {$checkpoint::keepFuture_} {
            set startStep [reverse::getStepCounter]
            checkpoint::checkJoinToForceCheckpoint
        }

        synEnv::setValue state "running"   ;# change env(state) -> running

        # send ICL to tool and get tool response
        if { [catch {next::_issueICL} rtn] == 1 } {
            ;# there is an error e.g. debug level check failed
            ;# reset state or you end up with a "running" simulation
            synEnv::setValue state "stopped"
            return -code error $rtn
        }
        if [ucliCore::isRestoreThroughStask] {
            ;# TODO
        }
        # Step a bit further in case simv stops in an internal file.
        # Use a plain _icl_next, repeating the previous ICL command
        # may not work in case that we crossed C/HDL border, then
        # the meaning of next -end, next -hdl will change.
        while {[synUtils::file_is_internal [senv activeFile]]} {
            if { [catch {synUtils::sendTool -active _icl_next} rtn] == 1 } {
                synEnv::setValue state "stopped"
                return -code error $rtn
            }
        }

        if {[synUtils::isStopState]} {
            if { $rtn != "" } { append rtn "\n" }
            append rtn [synUtils::caughtStopStatus]
        }

        checkpoint::checkRerunFromForce $startStep
        checkpoint::checkJoinActivePoint
    }

    # register post callback
    register::postExists "synopsys::next" $rtn $args

    return -code [synopsys::do::return_code] $rtn
}


# Executed desired reverse next command.
proc next::reverse {} {
    variable Var
    if { [info exists Var(End)] } {
        set args ""
        if {[info exists Var(SkipUvm)]} {
            set args "-skip_uvm"
        }
        reverse::finishBack $args
    } elseif { [info exists Var(Thread)] } {
        reverse::nextBackThread $Var(Thread)
    } elseif { [info exists Var(Macro)] } {
        reverse::nextBackMacro
    } else {
        reverse::nextBack
    }
}


# Parse arguments of 'next' command and populate 'Var' array.
proc next::_parseOptions { args } {
    variable Var

    array unset Var
    set type ""

    set argCount [ llength $args ]
    for { set idx 0 } {$idx < $argCount} { incr idx } {
        set flag [lindex $args $idx]
        switch -glob -- $flag {
            -e* {
                if { ![synUtils::matches "-end" $flag]} {set type end; break}
                set Var(End) ""
            }
            -h* {
                if { ![synUtils::matches "-hdl" $flag]} {set type hdl; break}
                set Var(Hdl) ""
            }
            -l* {
                if { ![synUtils::matches "-language" $flag]} {set type lang; break}
                incr idx; set Var(Lang) [lindex $args $idx]
            }
            -rev* {
                if { ![synUtils::matches "-reverse" $flag]} {set type Reverse; break}
                set Var(Reverse) ""
            }
            -t* {
                if { ![synUtils::matches "-thread" $flag]} {set type thread; break}
                # was a number specified? '-thread <number>'
                if { $idx < [expr $argCount - 1] } {
                    # was an integer given? 'next -thread 2'
                    set next [ lindex $args [expr $idx + 1 ]]
                    if {[string index $next 0]=="-"} {
                        # This is a next option and not an argument.
                        set Var(Thread) "null"
                    } else {
                        ;# check that an integer was given
                        if { [ string is integer -strict $next ] } {
                            incr idx; set Var(Thread) $next
                        } else {
                            return -code error [synUtils::ucliMsgReport  UCLI-001 "-thread" $next "a positive integer" next]
                        }
                    }
                } else {
                    ;# next in current thread (as none given)
                    ;# it should behave as no argument,
                    ;# so set the id as "null", and after verify arg combo, unset Var
                    set Var(Thread) "null"
                }
            }
            -m* {
                if { ![synUtils::matches "-macro" $flag]} {set type macro; break}
                ;# internal-use-only by DVE and Verdi
                set Var(Macro) ""
            }
            -skip_uvm {
                # Internal switch (used by Verdi to implement 'Go Transaction Star'), 
                # It is currently supported for 'next -end -reverse' only.
                set Var(SkipUvm) ""
            }
            -* { set type Info; break }
            default { break }
        }
    }

    # test for errors
    if [ string length $type] {
        return -code error [synUtils::ucliMsgReport UCLI-003 $flag next ]
    }

    # verify legal argument combinations
    return [ _verifyArgCombo ]
}


;#
;#  Verify that if any argument combinations were specified
;#  that they form a legal set
;#
proc next::_verifyArgCombo {} {
    variable Var
    variable _Map

    # check arg comb for '-thread <tid>' and '-end'
    if { [info exists Var(Thread)] || [info exists Var(End)] } {
        if {![info exists Var(SkipUvm)]} {
            synUtils::lookForExtras next limit Var _Map
            # expect one or other not both '-thread' and '-end'
            synUtils::checkForTooMany Var
        }
    }
    # check arg comb for '-language <lang>'
    if { [info exists Var(Lang)] } {
        synUtils::lookForExtras next lang Var _Map
        if { ! [ _verifyLang ] } {
            return -code error [synUtils::ucliMsgReport UCLI-001 "-language" $Var(Lang) "a <tool_lang>" next ]
        } else {
            # store the full language string
            set Var(Lang) [synUtils::getLanguageLong $Var(Lang)]
        }
    }

    if { [info exists Var(Thread)] } {
        if {$Var(Thread) == "null"} {
            ;# it's "next in current thread"
            set Var(Thread) [ synEnv::getValue activeThread ]
            if { $Var(Thread) == 0 } { 
                # Currently we get an error message when trying to step
                # in thread 0. Switch to simple "next" as a workaround.
                unset Var(Thread)
            }
        }
    }

    return
}


;#
;#  Verify that a valid 'language' was specified to 'next -lang <language>'
;#
proc next::_verifyLang {} {
    variable Var

    set lang $Var(Lang)
    return [synUtils::isRecognizedLanguage $lang]
}


;#
;#  Issue the correct ICL command given the arguments specified
;#
proc next::_issueICL { } {
    variable Var

    ;# Check if need to update env array because FollowActiveScopes changed
    synEnv::followActiveScopeEnvUpdate

    ;#  For SystemC only simulations we need to make sure that CBug
    ;#  is attached, and that we catch the first cross-step.
    if { [cbug::is_puresc] && ! [ucliCore::cbugActive] } {
        cbug -auto
        ucliCore::cbugMode_ last_run_command next
        ucliCore::cbugMode_ sysc_macro_debug 1
    }

    ;#  Process '-thread <tid>'
    if { [ info exists Var(Thread) ] } {
        set options "{thread} {$Var(Thread)}"
        set iclRtn [ synUtils::sendTool -active _icl_nextLimit $options ]
        return $iclRtn
    }

    ;#  Process '-end'
    if { [ info exists Var(End) ] } {
        set options "{end} {}"
        set iclRtn [ synUtils::sendTool -active _icl_nextLimit $options ]
        return $iclRtn
    }
    ;#  Process '-hdl'
    if { [ info exists Var(Hdl) ] } {
        set options "{hdl} {}"
        set iclRtn [ synUtils::sendTool -active _icl_nextLimit $options ]
        return $iclRtn
    }

    ;#  Process '-language'
    if { [ info exists Var(Lang) ] } {
        if {$Var(Lang)=="C"} { return [next::_issue_next_lang_C] }
        set options ""
        set tool [ synUtils::fromLangGetTool $Var(Lang)]
        append options ":" "$tool:_icl_next"
        set iclRtn [ synUtils::sendTool -active $options ]
        return $iclRtn
    }

    ;#  Process '-macro'
    if { [ info exists Var(Macro) ] } {
        set options "{macro} {}"
        set iclRtn [ synUtils::sendTool -active _icl_nextLimit $options ]
        return $iclRtn
    }

    # send a generic 'next'
    set iclRtn [ synUtils::sendTool -active _icl_next ]

    return $iclRtn
}

;#
;# next -language C :
;# Step from HDL into next statement in C domain
;#
proc next::_issue_next_lang_C {} {
    if { ![ucliCore::cbugActive] } {cbug -auto}
    if { ![ucliCore::cbugActive] } {
        set msg "next -language C not possible: cbug not active."
        append msg " Type command \"cbug\" and try again."
        return -code error $msg
    }
    if { [synEnv::getValue activeDomain]=="CBug" } {
        # already inside CBug: just a plain 'next'
        ucliCore::cbugMode_ last_run_command next_C
        return [ synUtils::sendTool -active _icl_next ]
    } else {
        # Tell CBug to enable all cross-step-in BPs
        # continue simv so we reach BP inside C quickly
        ucliCore::cbugMode_ last_run_command next_C
        set iclRtn [ synUtils::sendTool -active _icl_continue ]
        return $iclRtn
    }
}


;#
;#  Format the output in a user readable form
;#
proc next::_formatOutput { iclRtn } {

}

#-----------------------------------------------------------------
#  Man/help for 'next'
#-----------------------------------------------------------------

helpdoc set {synopsys::next} {
    brief    [next::_manNextText]
    usage    [next::_manNextUsage]
    examples [next::_manNextExamples]
    options  { subst }
}

;#  Callable from outside
;#  usage: next::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
;#       'full' gives long  description
proc next::help { {type text} } {
    set msg ""

    switch -glob -- $type {
        text { append msg  [_manNextText ] }
        info { append msg [_manNextInfo ] }
        full { append msg [_manNextFull ] }
        default { append msg [_manNextInfo] }
    }
    return $msg
}

proc next::_manNextText { } {
    return "Advance the tool stepping over tasks and functions"
}

;#
;#  Return the valid options for the command '-info'
;#
proc next::_manNextInfo { } {
    set msg "[_manNextText]\n"
    append msg "usage: \n"
    append msg [_manNextUsage]
    return [string trim $msg]
}

proc next::_manNextUsage { } {
    append msg "    next \[\-reverse\]       ;# [string tolower [_manNextText]]\n"
    append msg "        If '-reverse' is specified, go back to the previous statement,\n"
    append msg "        stepping over tasks and functions before the current statement.\n"
    append msg [_manNextEnd]
    append msg [_manNextThread]
    append msg [_manNextLanguage]
    return [string trimright $msg]
}


;#
;#  Full help for next (help -full next)
;#
proc next::_manNextFull {} {
    set msg "[_manNextInfo]\n"
    append msg "\nExamples:\n"
    append msg "[_manNextExamples]"
    return $msg
}

;#
;#  Next examples
;#
proc next::_manNextExamples {} {
    variable _ICL

    set prompt [help::getPrompt]

    append msg "$prompt" "next                 ;# [string tolower [_manNextText]]\n"
    append msg "fir.v, 184 :   twait (3);\n"

    # check if '-thread' supported
    if { [synUtils::checkSupported thread _ICL] } {
        append msg "$prompt" "next -thread         ;# advance the tool in the current thread\n"
        append msg "fir.v, 185 :   reset <= 0;\n"
        append msg "$prompt" "next -thread 2       ;# advance the tool in the thread specified\n"
        append msg "fir.v, 186 :   twait (2);\n"
    }

    # check if '-language' supported
    if { [synUtils::checkSupported language _ICL] } {
        set lang [lindex [synUtils::getValidLanguages] 0]
        append msg "$prompt" "next -language $lang  ;# advance the tool in the language specified\n"
        append msg "fir.v, 175 :   repeat (count) @clock0;\n"
    }
    return $msg
}


;#
;#  Man for 'next -thread [<tid>]'
;#
proc next::_manNextThread {} {
    variable _ICL

    # check if '-thread' supported
    if { ! [synUtils::checkSupported thread _ICL] } { return }

    append msg "    next \[\-reverse\] \[\-thread \[tid\]\]  ;# advance the tool in the current/specific thread\n"
    append msg "        where 'tid' is a thread ID within the tool\n"
    append msg "        If '-reverse' is specified, go back to the previous statement in the thread.\n"   
    return $msg
}


;#
;#  Man for 'next -end'
;#
proc next::_manNextEnd {} {
    variable _ICL

    # check if '-end' supported
    if { ! [synUtils::checkSupported end _ICL] } { return }

    append msg "    next \[\-reverse\] \[\-end\]     ;# finish execution of the current task/function\n"
    append msg "                    ;# and stop in the caller\n"
    append msg "        If '-reverse' is specified, go back to the invocation of the current task/function.\n"
    return $msg
}


;#
;#  Man for 'next -langugage <tool_lang>'
;#
proc next::_manNextLanguage {} {
    variable _ICL

    # check if '-language' supported
    if { ! [synUtils::checkSupported language _ICL] } { return }

    set msg "    next \[-language <tool_lang>\] \[-hdl\]\n"
    append msg "        where '-hdl' forces simulation to stop on the next HDL statement to execute\n"
    append msg "        where 'tool_lang' specifies the type of language statement to execute\n"
    set lang [synUtils::getValidLanguages]
    # remove "C" since it is not supported
    regsub " C " $lang " "  tmp
    regsub " C$" $tmp {}  tmp
    regsub "^C " $tmp {}  lang
    append msg "        valid 'tool_lang' are: $lang \n"
    return $msg
}
