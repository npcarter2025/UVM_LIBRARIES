#
#    Copyright (c) 2003 Synopsys...
#
#
#    File:    step.tcl
#    Summary: Synopsys step package
#             Routines associated with stepping the tool
#             For example:
#                           synopsys::step
#                           synopsys::step -lang < verilog | VHDL | VERA | OVA >
#                           synopsys::step -thread <tid>
#
#    Author:  Leigh Brady

package require Tcl 8.3
package require reverse

package provide step 1.0

;#
;#  Extend the 'synopsys' package to support 'step'
;#
namespace eval synopsys {

    proc step { args } {
        # Check whether the command is even valid to run at this stage.
        # Validity check is needed as now user can execute Tcl commands
        # thru PLIs using mhpi_ucliTclExec calls and during PLI calls
        # time advancing routines are prohibited. Kaushal 03 Jul 08
        set validState [ synUtils::validateCmdToRun "step" $args ]
        if {$validState != "OK" } {
            return -code error $validState
        }
        if {[string first " -re_randomize " $args] >= 0} {
            if {[checkpoint::executionInPast]} {
                return -code error [synUtils::ucliMsgReport UCLI-REV-RO "re-randomize"]
            }
        }
        set ucliGUI::state running
        set code [catch { eval step::step $args } result]
        set ucliGUI::state [synEnv::getValue state]
        if { [synEnv::getValue state] == "running" } {
            set ucliGUI::state "stopped"
        }
        return -code $code $result
    }
}


;# -----------------------------------------------------------
;#  Step namespace
;# -----------------------------------------------------------

namespace eval step {

    variable Var          ;# array containing args from cmd line
    variable _Map         ;# array containing legal cmd line combinations
    variable _ICL         ;# store ICL with command options

    # Fill mapping array
    set _Map(limit) "Thread"
    set _Map(lang)  "Lang"

    # Fill ICL supported
    array set _ICL { \
                limit _icl_stepLimit  \
            }  ;# match cmd options with ICL
    ;#  language _icl_step  \

    # debug variables
    variable _sTrace 0
}

;# -----------------------------------------------------------
;#  Step initialization routines
;# -----------------------------------------------------------
proc step::_init { } {

}

namespace eval step { _init }   ;# force initial settings



;# -----------------------------------------------------------
;#  Step procedures
;# -----------------------------------------------------------

proc step::step { args } {
    variable Var

    if { [llength $args] == 1 } {
        set args [lindex $args 0]
    }

    if { [synUtils::matches "-help" $args] } {
        return [help synopsys::step]
    }

    ucliCore::Verify_Sim_Tool_Is_Attached "'step'"
    if [info exists synopsys::env(hasZebu)] dump::SimXLPendingEnable
    run::runkeep_cleanup

    register::preExists "synopsys::step" [list $args]

    # parse command and options
    eval step::_parseOptions $args
    set activeThread 0
    if { [info exists Var(Thread)] } { 
        set activeThread $Var(Thread)
    }

    if { [info exists Var(Reverse)] } {
        # This is needed for DVE to do rewind during reverse
        # execution correctly.
        set ucliGUI::state "stopped"
        if { [catch {step::reverse} iclRtn] == 1 } {
            return -code error $iclRtn
        }
    } else {
        checkpoint::checkDeleteActivePoint
        set startStep 0
        if {[checkpoint::executionInPast] && [reverse::reexecute]==0} {
            set startStep [reverse::getStepCounter]
            checkpoint::checkJoinToForceCheckpoint
        }

        synEnv::setValue state "running"  ;# change env(state) -> running

        # send ICL to tool and get tool response
        if { [catch {step::_issueICL} iclRtn] == 1 } {
            ;# there is an error e.g. debug level check failed
            ;# reset state or you end up with a "running" simulation
            synEnv::setValue state "stopped"
            return -code error $iclRtn
        }
        if [ucliCore::isRestoreThroughStask] {
            ;# TODO
        }
        # Step a bit further in case simv stops in an internal file.
        while {[synUtils::file_is_internal [senv activeFile]]} {
            if { [catch {synUtils::sendTool -active _icl_step} rtn] == 1 } {
                synEnv::setValue state "stopped"
                return -code error $rtn
            }
        }

        ## keep track of the current stop status
        set isTmpStopState 0
        if { [synUtils::isStopState] } {
            set tmpIclRtn [synUtils::caughtStopStatus]
            set isTmpStopState 1
        }
        if {  $activeThread != 0 } {
            if { [thread::isValidThread $activeThread] } {
                while { $activeThread != [senv thread] } {
                    set isTmpStopState 0
                    if { ! [thread::isValidThread $activeThread] } {
                        break;
                    }
                    set options "{thread} {$activeThread}"
                    if { [catch {synUtils::sendTool -active _icl_nextLimit ${options}} rtn] == 1 } {
                        synEnv::setValue state "stopped"
                        return -code error $rtn
                    }
                    if { [synUtils::isStopState] } {
                        if { ( $synUtils::Code(type) == "internal_intr") ||
                            ( $synUtils::Code(type) == "external_intr") ||
                            ( $synUtils::Code(type) == "cosim_intr") } {
                            break;
                        }
                    }
                }
            }
        } 

        if { $isTmpStopState } {
            if { $iclRtn != "" } { append iclRtn "\n" }
            append iclRtn $tmpIclRtn
        } elseif { [synUtils::isStopState] } {
            if { $iclRtn != "" } { append iclRtn "\n" }
            append iclRtn [synUtils::caughtStopStatus]
        }

        checkpoint::checkRerunFromForce $startStep
        checkpoint::checkJoinActivePoint
    }

    register::postExists "synopsys::step" $iclRtn [list $args]
    return -code [synopsys::do::return_code] $iclRtn
}


# Reverse step implementation for different options.
proc step::reverse {} {
    variable Var

    if { [info exists Var(ProgramName)] } {
        reverse::stepBackTestbench
    } elseif { [info exists Var(Thread)] } {
        reverse::stepBackThread $Var(Thread)
    } elseif { [info exists Var(Macro)] } {
        reverse::stepBackMacro
    } elseif { $config::env(stepintotblib) == "off" } {
        reverse::stepBackUser
    } else {
        reverse::stepBack
    }
}


proc step::_parseOptions { args } {
    variable Var

    array unset Var
    set type ""

    set argCount [ llength $args ]
    for { set idx 0 } {$idx < $argCount} { incr idx } {
        set flag [lindex $args $idx]
        switch -glob -- $flag {
            -l* {
                if { ![synUtils::matches "-language" $flag]} {set type Language; break}
                incr idx; set Var(Lang) [lindex $args $idx]
            }
            -tb -
            -p* {
                if { [synEnv::getValue hasTB] == "" } {
                    ;# illegal option when there is no TB
                    ;#Need active testbench for these commands to be supported
                    return -code error [synUtils::ucliMsgReport UCLI-108]
                }
                set Var(ProgramName) ""
                if {[synUtils::matches "-prog" $flag] ||
                    [synUtils::matches "-tb" $flag]} {
                    set nextIndex [expr $idx + 1]
                    set nextArg [lindex $args $nextIndex]
                    if {$nextArg!="" && [string index $nextArg 0]!="-"} {
                        # Optional program name is specified.
                        set Var(ProgramName) $nextArg
                        incr idx
                    }
                }
            }
            -th* {
                if { ![synUtils::matches "-thread" $flag]} {set type Thread; break}
                # was a number specified? '-thread <number>'
                if { $idx < [expr $argCount - 1] } {
                    # was an integer given? 'step -thread 2'
                    set next [ lindex $args [expr $idx + 1 ]]
                    if {[string index $next 0]=="-"} {
                        # This is a next option (e.g. '-reverse').
                        set Var(Thread) [ synEnv::getValue activeThread ]
                    } else {
                        ;# check that an integer was given
                        if { [ string is integer -strict $next ] } {
                            incr idx; set Var(Thread) $next
                        } else {
                            ;# illegal option type
                            return -code error [synUtils::ucliMsgReport  UCLI-001 "-thread" $next "a positive integer" step]
                        }
                    }
                } else {
                    ;# step in current thread (as none given)
                    set Var(Thread) [ synEnv::getValue activeThread ]
                }
            }
            -m* {
                if { ![synUtils::matches "-macro" $flag]} {set type Macro; break}
                ;# internal-use-only by DVE and Verdi
                set Var(Macro) ""
            }
            -so* {
                if { ![synUtils::matches "-solver" $flag]} {set type Solver; break}
                set Var(Solver) ""
            }
            -rev* {
                if { ![synUtils::matches "-reverse" $flag]} {set type Reverse; break}
                set Var(Reverse) ""
            }
            -re_rand* {
                if { ! [synUtils::matches "-re_randomize" $flag]} {set type ReRand;  break}
                if { [synEnv::getValue activeDomain] != "RandomizeCall" } {
                    return -code error [ synUtils::ucliMsgReport UCLI-INCORRECT-FLAG-USAGE "-re_randomize" "constraint solver debug" "step" ]
                }
                set Var(ReRand) "re_randomize"
            }
            -dist* {
                if { [synUtils::matches "-dist_num" $flag] } {
                    if { $idx < [expr $argCount - 1] } {
                        incr idx
                        set next [ lindex $args $idx ]
                        if { [ string is integer -strict $next ]  && int($next) > 1 && int($next) < 100000 } {
                            set Var(Dist) $next
                        } else {
                            return -code error [ synUtils::ucliMsgReport  UCLI-001 "-dist_num" $next "a positive integer in range \{2, 99999\}" step ]
                        }
                    } else {
                        return -code error [ synUtils::ucliMsgReport  UCLI-001 "-dist_num" "" "a positive integer in range \{2, 99999\}" step ]
                    }
                } elseif { [synUtils::matches "-dist_cont" $flag] } {
                    set Var(DistCont) ""
                }
            }

            -* { set type Info; break }
            default { break }
        }
    }

    # test for errors
    if [ string length $type] {
        return -code error [synUtils::ucliMsgReport UCLI-003 $flag step ]
    }

    # verify legal argument combinations
    return [ _verifyArgCombo ]
}


;#
;#  Verify that if any argument combinations were specified
;#  that they form a legal set
;#
proc step::_verifyArgCombo {} {
    variable Var
    variable _Map

    if { [info exists Var(Lang)] } {
        synUtils::lookForExtras step lang Var _Map
        if { ! [ _verifyLang ] } {
            return -code error [synUtils::ucliMsgReport UCLI-001 "-language" $Var(Lang) "a <tool_lang>" step]
        } else {
            # store the full language string
            set Var(Lang) [synUtils::getLanguageLong $Var(Lang)]
        }
    }

    return
}


;#
;#  Verify that a valid 'language' was specified to 'step -lang <language>'
;#
proc step::_verifyLang {} {
    variable Var

    set lang $Var(Lang)
    return [synUtils::isRecognizedLanguage $lang]
}


;#
;#  Issue the correct ICL command given the arguments specified
;#
proc step::_issueICL { } {
    variable Var

    ;#  For SystemC only simulations we need to make sure that CBug
    ;#  is attached, and that we catch the first cross-step.
    if { [cbug::is_puresc] && ! [ucliCore::cbugActive] } {
        cbug -auto
        ucliCore::cbugMode_ last_run_command step
        ucliCore::cbugMode_ sysc_macro_debug 1
    }
    ;# Check if need to update env array because FollowActiveScopes changed
    synEnv::followActiveScopeEnvUpdate

    ;#  Process '-prog' and '-tb'.
    if { [ info exists Var(ProgramName) ] } {
        set options "{program} {$Var(ProgramName)}"
        set iclRtn [ synUtils::sendTool -active _icl_stepLimit $options ]
        return $iclRtn
    }

    ;#  Process '-thread'
    if { [ info exists Var(Thread) ] } {
        set options "{thread} {$Var(Thread)}"
        set iclRtn [ synUtils::sendTool -active _icl_stepLimit $options ]
        return $iclRtn
    }

    ;#  Process '-language'
    if { [ info exists Var(Lang) ] } {
        set options ""
        set tool [ synUtils::fromLangGetTool $Var(Lang)]
        append options ":" "$tool:_icl_step"
        set iclRtn [ synUtils::sendTool -active $options ]
        return $iclRtn
    }

    ;#  Process '-solver'
    if { [ info exists Var(Solver) ] } {
        if { [synEnv::getValue activeDomain]=="CBug" } {
            # not supported in C-bug
            return -code error [synUtils::ucliMsgReport UCLI-CBUG-INVALID-STEP]

        } else {

            ;# show -re-randomize
            if { [info exists Var(ReRand)] } {
                if { [info exists Var(Dist)] } {
                    if { [info exists Var(DistCont)] } {
                        set dist_num -$Var(Dist)
                    } else {
                        set dist_num $Var(Dist)
                    }
                } else {
                    if { [info exists Var(DistCont)] } {
                        return -code error [ synUtils::ucliMsgReport  UCLI-005 "-dist_cont" "-dist_num" "step" ]
                    }
                    set dist_num 1
                }
                set iclRtn [ synUtils::sendTool2 _icl_constraintsWhere -2 $dist_num ]
                return $iclRtn
            } else {
                if { [info exists Var(Dist)] } {
                    return -code error [ synUtils::ucliMsgReport  UCLI-005 "-dist_num" "-re_randomize" "step" ]
                } elseif { [info exists Var(DistCont)] } {
                    return -code error [ synUtils::ucliMsgReport  UCLI-005 "-dist_cont" "-re_randomize -dist_num" "step" ]
                }
            }

            set aDomain [synEnv::getValue activeDomain]
            set options ""
            if { $aDomain == "TB" || $aDomain == "Verilog" || $aDomain == "RandomizeCall" } {
                set aThread [synEnv::getValue activeThread]
                append options "{$aThread}"
            } else {
                append options "{}"
            }

            if { [ info exists Var(Macro) ] } {
                append options " {macro}"
            } else {
                append options " {}"
            }
            set iclRtn [ synUtils::sendTool -active _icl_stepSolver $options]
            return $iclRtn
        }
    } else {
        if { [info exists Var(ReRand)] } {
            return -code error [ synUtils::ucliMsgReport  UCLI-005 "-re_randomize" "-solver" "step" ]
        } elseif { [info exists Var(Dist)] } {
            return -code error [ synUtils::ucliMsgReport  UCLI-005 "-dist_num" "-solver -re_randomize" "step" ]
        } elseif { [info exists Var(DistCont)] } {
            return -code error [ synUtils::ucliMsgReport  UCLI-005 "-dist_cont" "-solver -re_randomize -dist_num" "step" ]
        }
    }

    ;#  Process '-macro'
    if { [ info exists Var(Macro) ] } {
        set options "{macro} {}"
        set iclRtn [ synUtils::sendTool -active _icl_stepLimit $options ]
        return $iclRtn
    }

    # send a generic 'step'
    set iclRtn [ synUtils::sendTool -active _icl_step ]

    return $iclRtn
}


#-----------------------------------------------------------------
#  Man/help for 'step'
#-----------------------------------------------------------------

helpdoc set {synopsys::step} {
    brief    [step::_manStepText]
    usage    [step::_manStepUsage]
    examples [step::_manStepExamples]
    options  { subst }
}

;#  Callable from outside
;#  usage: step::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
;#       'full' gives long  description
proc step::help { {type text} } {
    set msg ""

    switch -glob -- $type {
        text { append msg  [_manStepText ] }
        info { append msg [_manStepInfo ] }
        full { append msg [_manStepFull ] }
        default { append msg [_manStepInfo] }
    }
    return $msg
}

proc step::_manStepText { } {
    return "Advance the tool one statement"
}

;#
;#  Return the valid options for the command '-info'
;#
proc step::_manStepInfo { } {
    set msg "[_manStepText]\n"
    append msg "usage: \n"
    append msg "[_manStepUsage]\n"
    return [string trim $msg]
}

proc step::_manStepUsage { } {
    append msg "    step \[\-reverse\]    ;# advance the tool one statement\n"
    append msg "        If '-reverse' is specified, go back to the previous statement.\n"
    append msg [_manStepThread]
    append msg [_manStepProgram]
    append msg [_manStepLanguage]
    append msg [_manStepSolver]
    return [string trimright $msg]
}


;#
;#  Full help for step (help -full step)
;#
proc step::_manStepFull {} {
    set msg "[_manStepInfo]\n"
    append msg "\nExamples:\n"
    append msg "[_manStepExamples]"
    return $msg
}

;#
;#  Step examples
;#
proc step::_manStepExamples {} {
    variable _ICL

    set prompt [help::getPrompt]

    append msg "$prompt" "step           ;# advance the tool one statement\n"
    append msg "fir.v, 223 :   clock0 = 0;\n"
    if { [synUtils::checkSupported limit _ICL] } {
        append msg "$prompt" "step -thread   ;# advance the tool one statement in the current thread\n"
        append msg "fir.v, 226 :     repeat (10) begin\n"
        append msg "$prompt" "step -thread 2 ;# advance the tool one statement in the thread specified\n"
        append msg "fir.v, 119 : always @clock begin\n"
    }
    if { [synUtils::checkSupported language _ICL] } {
        set lang [lindex [synUtils::getValidLanguages] 0]
        append msg "$prompt" "step -language $lang ;# advance the tool one statement in the language specified\n"
        append msg "fir.v, 175 :   repeat (count) @clock0;\n"
    }
    return $msg
}


;#
;#  Man for 'step -thread [<tid>]'
;#
proc step::_manStepThread {} {
    variable _ICL

    # check if '-thread' supported
    if { ! [synUtils::checkSupported limit _ICL] } { return }

    append msg "    step \[\-reverse\] \[\-thread \[tid\]\]  ;# advance the tool in the current/specific thread\n"
    append msg "        where 'tid' is a thread ID within the tool.\n"
    append msg "        If '-reverse' is specified, go back to the previous statement in the thread.\n"
    return $msg
}


;#
;#  Man for 'step -prog [<instanceFullName>]'
;#
proc step::_manStepProgram {} {

    append msg "    step \[\-reverse\] \[\-prog \[instanceFullName\]\]\n"
    append msg "    step \[\-reverse\] \[\-tb \[instanceFullName\]\]\n"
    append msg "        where 'instanceFullName' is optional.\n"
    append msg "        If 'instanceFullName' is specified, advance the tool in the specified testbench instance.\n"
    append msg "        If 'instanceFullName' is not specified, advance the tool in any testbench instance.\n"
    append msg "        In order for the step command to succeed, the instance must be a program instance or\n"
    append msg "        any module instance containing testbench constructs. If the step command fails,\n"
    append msg "        the command will return and simulation will not advance.\n"
    append msg "        If '-reverse' is specified, go back to the previous statement in the program.\n"
    return $msg
}


;#
;#  Man for 'step -langugage <tool_lang>'
;#
proc step::_manStepLanguage {} {
    variable _ICL

    # check if '-language' supported
    if { ! [synUtils::checkSupported language _ICL] } { return }

    set msg "    step \[-language <tool_lang>\]\n"
    append msg "        where 'tool_lang' specifies the type of language statement to execute\n"
    set lang [synUtils::getValidLanguages]
    append msg "        valid 'tool_lang' are: $lang \n"
    return $msg
}


;#  Man for 'step -solver'
;#
proc step::_manStepSolver {} {

    set msg "    step \[-solver \[-re_randomize \[-dist_num <N> \[-dist_cont\]\]\]\]\n"
    append msg "        where -solver specifies it will step into the constraint debug mode, \n"
    append msg "        if the current line has the randomize call. \n"
    append msg "              Use -re_randomize to do re-randomize.\n"
    append msg "                    Use -dist_num to do distribution re-randomize, where 'N' specifies the number of re-randomize calls.\n"
    append msg "                    Use -dist_cont together with -dist_num to continue from last distribution re-randomize.\n"
    return $msg
}

