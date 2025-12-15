#
#    Copyright (c) 2003 Synopsys...
#
#    File:    run.tcl
#    Summary: Synopsys UCLI run command details
#
#             Routines associated with advancing the tool using 'run'
#             For example:
#                 synopsys::run <time>           // == run -relative <time>
#                 synopsys::run -relative | absolute <time><precision>
#                 synopsys::run -file <file> -line <nbr> -instance <nid>
#                                                       [-thread <id>]
#                 synopsys::run -posedge | negedge | change <nid>
#                 synopsys::run -rising  | falling | event <nid>
#                 synopsys::run -delta
#                 synopsys::run -nba
#
#    Author:  Leigh Brady

package require Tcl 8.3
package require reverse

package provide run 1.0

;# -----------------------------------------------------------
;#  Extend the 'synopsys' namespace
;# -----------------------------------------------------------

;#
;#  Extend the 'synopsys' package to support core 'run' implementation
;#
namespace eval synopsys {

    proc run { args } {
        set ucliGUI::state running
        set code [catch { eval run::run $args } result]
        set ucliGUI::state [synEnv::getValue state]
        return -code $code $result
    }

}


;# -----------------------------------------------------------
;#  Run namespace
;# -----------------------------------------------------------

namespace eval run {

    # package variables
    variable Var
    variable _Map
    variable _ICL
    variable hasRunPoint
    variable auto_continue_after_bp

    #  Fill mapping array
    set _Map(flit)   "Reverse File Line Instance Thread Keep"
    set _Map(time)   "Reverse Relative Absolute Keep"
    set _Map(change) "Posedge Negedge Change Rising Falling Event Keep"
    set _Map(delta)  "Delta"
    set _Map(nba)    "Nba"

    # Fill ICL supported  -- match cmd options with ICL
    array set _ICL { \
                flit      _icl_stopFLIT \
                time      _icl_stopAbsolute \
                change    _icl_stopEvent \
                delta     _icl_stopDelta \
            }

    set hasRunPoint 0
    set auto_continue_after_bp 0

    # 'run -keep' related variables
    variable runkeep_stack
    variable runkeep_index 0
    variable runkeep_status 0
    variable runkeep_restore_pause 0

    # debug variables
    variable _rTrace 0

    variable tempTimeBreakpoint_ ""
    variable tempLineBreakpoint_ ""

    variable trackingEvents 0
}


;# -----------------------------------------------------------
;#  Run initialization routines
;# -----------------------------------------------------------
proc run::_init { } { }

namespace eval run { _init }   ;# force initial settings


# Install execution event tracking.
proc run::trackExecutionEvents {} {
    variable trackingEvents
    if {$trackingEvents} {
        return
    }
    set trackingEvents 1

    register::postCommandAdd synopsys::next { run::executionEventNext }
    register::postCommandAdd synopsys::step { run::executionEventStep }
    register::postCommandAdd synopsys::run  { run::executionEventRun }
}


# Run from past optimization in "keep future" mode.
# Return 1 if the run was done, 0 - if not.
proc run::runFromPast {} {
    # Overwritten in C++ (see ucli_impl/run.cc). 
    return 0
}


# Process the given execution event.
proc run::executionEvent {event args} {
    # Overwritten in C++ (see ucli_impl/run.cc). 
}


# This procedure is called after "next" command.
proc run::executionEventNext {returnStatus args} {
    executionEvent "next" "$args"
}


# This procedure is called after "step" command.
proc run::executionEventStep {returnStatus args} {
    executionEvent "step" "$args"
}

# This procedure is called after "run" command.
proc run::executionEventRun {returnStatus args} {
    executionEvent "run" "$args"
}


;# -----------------------------------------------------------
;#  Run command
;# -----------------------------------------------------------
proc run::run { args } {
    variable Var
    variable hasRunPoint
    variable runkeep_index
    variable runkeep_stack
    variable runkeep_status

    if { [llength $args] == 1 } {
        set args [lindex $args 0]
    }

    # DVE uses 'run -resume' to continue
    # the simulation after a temporary stop.
    set resume 0
    if [synUtils::matches "-resume" $args] {
        set resume 1
        set args ""
    }

    if [synUtils::matches "-help" $args] {
        return [help synopsys::run]
    }

    ucliCore::Verify_Sim_Tool_Is_Attached "'run'"
    if [info exists synopsys::env(hasZebu)] dump::SimXLPendingEnable
    runkeep_cleanup

    if {$hasRunPoint && !$resume && ![reverse::reexecute]} {
        run::deleteRunPoint 0
    }
    ;# Check if need to update env array because FollowActiveScopes changed
    synEnv::followActiveScopeEnvUpdate

    run::processRun $args              ;# may throw error if bad args

    set cur_run_with_keep [info exists Var(Keep)]

    if { [info exists Var(Breakpoint)] } {
        if { [catch {_runBreakpoint} result] == 1 } {
            return -code error $result
        }
        return ""
    }

    register::preExists "synopsys::run" $args

    if { [info exists Var(Reverse)] } {
        set rtn ""
        if { [catch {_runReverse} result] == 1 } {
            register::postExists "synopsys::run" $rtn $args
            return -code error $result
        }
        register::postExists "synopsys::run" $rtn $args
        return ""
    }

    # Need to do the following only by forward execution.
    checkpoint::checkDeleteActivePoint

    if {[runFromPast]} {
        register::postExists "synopsys::run" "" $args
        return ""
    }

    set forceStep 0
    set forceBp 0
    set forceId 0
    if {[checkpoint::executionInPast] && [reverse::reexecute]==0} {
        if {[checkpoint::checkJoinToForceCheckpoint]} {
            run::recreateTempBreakpoints
        }

        set forceId [checkpoint::getForceCheckpoint]
        if {$forceId > 0} {
            set forceStep [checkpoint::getCheckpointStep $forceId]
            set forceBp [stop -counter step -value $forceStep]
        }
    }

    set needRestoreListing 0
    if {$checkpoint::keepFuture_} {
        # Avoid that listing is printed when stopped at this 
        # temporary breakpoint.
        set needRestoreListing $listing::enabled
        listing -disable
    }

    set type ""
    set keepGoing 1
    set hitActivePoint 0
    set checkActivePointTime 1
    set runWithArg [llength $args]
    if $cur_run_with_keep {incr runWithArg -1}
    while { $keepGoing } {
        # BPs with '-continue':
        # * Automatically continue once we are completely done with
        #   the BP. Exception: no continue if the BP has a command which
        #   issues a "run" command itself (nested run commands).
        # * decision whether to continue or not is stored as token in
        #   run::auto_continue_after_bp. "1" = token present = continue
        # * Token is set by watch::stopActions early on when BP is processed
        #   Token is always removed here in run::run, this will catch
        #   nested run commands.
        set run::auto_continue_after_bp 0

        ;# reset variable used in temp pause
        set ucliCore::tempPauseFlag 0
        set ucliCore::safePauseFlag 0
        set keepGoing 0

        if $cur_run_with_keep {
            set runkeep_status 1
            set runkeep_stack($runkeep_index,state) 1 ;# running
            if $runkeep_stack($runkeep_index,hasBP)>0 {
                stop -halt $runkeep_stack($runkeep_index,hasBP)
            }
        }
        synEnv::setValue state "running"   ;# change env(state) -> running
        set ucliGUI::state [synEnv::getValue state]
        set lrtn [ synUtils::sendTool -active _icl_continue ]
        set stopCont 0
        set rtn ""
        if [ucliCore::isRestoreThroughStask] {
            if !$runWithArg {
                set keepGoing 1
                continue
            }
            break
        }
        set type [synUtils::getCodeType]

        if { [synUtils::isStopState] } {
            set stopId [synUtils::getCodeLabel]
            set stopCont [watch::isKindContinue $stopId]
            set eventType [lindex [watch::getEntryList $stopId] 0]

            if { [_reverseHitSkipBP $stopId] } {
                break
            }

            if {[string equal $eventType "-assert"] || [string equal $eventType "-thread"]} {
                if {[watch::getEntryAttribute $stopId quiet] == ""} {
                    append rtn [synUtils::caughtStopStatus] "reason: " $lrtn
                    if { [ucliGUI::guiActive] } {
                        puts $rtn
                        set rtn ""
                    }
                } else {
                    append rtn [synUtils::caughtStopStatus]
                }
            } else {
                append rtn $lrtn [synUtils::caughtStopStatus]
            }

            if $cur_run_with_keep {
                if [string equal $type external_intr] {
                    ;# Ctrl_C during 'run -keep'
                    set runkeep_status 0
                    set runkeep_stack($runkeep_index,state) 2 ;# pause
                    if $runkeep_stack($runkeep_index,hasBP)>0 {
                        stop -continue $runkeep_stack($runkeep_index,hasBP)
                    }
                    if [synopsys::do -nofilepause 3 $runkeep_index] {
                        break ;# abort
                    }
                    if $runkeep_stack($runkeep_index,hasBP)==-1 {
                        break ;# resume and BP is hit
                    }
                    set keepGoing 1 ;# resume but BP is not hit yet
                }
            } elseif {$stopId==""} {
                # This could be a step breakpoint, step 
                # breakpoints don't send their ids in ICL response.
                # Also it could be that simulation is stopped after reaching an active point.
                set activePoint [checkpoint::reachedActivePoint 0]
                if {$activePoint > 0 && [reverse::reexecute]==0} {
                    set activePointTime [checkpoint::getCheckpointTime $activePoint]
                    if {$synopsys::env(time) < $activePointTime} {
                        if {$hitActivePoint} {
                            # This shouldn't happen normally. Probably the
                            # step counter is screwed up
                            # (e.g. non-deterministic simulation re-execution).
                            # Finish run and rewind to active point.
                            synUtils::ucliMsgReportWarn UCLI-INTERNAL {run::run (run.tcl)} \
                                    {non-determinstic simulation execution is detected when running in the past}
                            set checkActivePointTime 0
                        } else {
                            # Simulation could stop at the beginning of delay, like "#10".
                            # In this case we need to run until active point time is reached
                            # or some other time breakpoint is hit.
                            set stopCont 1
                            set keepGoing 1
                            set hitActivePoint 1
                        }
                    }
                } elseif {$forceBp > 0} {
                    set currentStep [reverse::getStepCounter]
                    if {$currentStep==$forceStep} {
                        stop -delete $forceBp
                        set forceBp 0

                        checkpoint::enableUndo 0
                        checkpoint -join $forceId -keep
                        checkpoint::enableUndo 1

                        run::recreateTempBreakpoints
                        set stopCont 1
                        set keepGoing 1

                        # There are eventually more forces going forward.
                        set forceId [checkpoint::getForceCheckpoint]
                        if {$forceId > 0} {
                            set forceStep [checkpoint::getCheckpointStep $forceId]
                            set forceBp [stop -counter step -value $forceStep]
                        }
                    }
                }
            }
        } elseif [string equal "running" [synEnv::getValue state]] {
            set keepGoing 1
        }

        if { [synopsys::do::return_code] != "ok" } {
            break
        }

        if { $run::auto_continue_after_bp && ! [string equal $type internal_intr]} { 
            set keepGoing 1 
        }
    } ;# end while

    if { [synEnv::getValue state] != "terminated" } {
        catch {synEnv::setValue state "stopped"} ;# change env(state) -> stopped
    }

    ;# DVE needs the ucliGUI::state change BEFORE postExists is called
    set ucliGUI::state [synEnv::getValue state]

    if {$needRestoreListing} {
        listing -enable
        if {[reverse::reexecute]==0} {
            listing::printCurrentLocation
        }
    }
    if {$forceBp > 0} {
        stop -delete $forceBp
    }
    if {[checkpoint::reachedActivePoint $checkActivePointTime] > 0} {
        # Join to active point will happen now.
        # The return value here could be something like "10 s".
        # It will be wrong if checkpoint was at time "9 s".
        # See test unit_UCLI/reverse_debug/keep_future/reverse_continue_time.vgt
        set rtn ""
        checkpoint::checkJoinActivePoint
    }

    if {$hasRunPoint &&
        $type != "cosim_intr" && $type != "finish" &&
        ![ucliCore::isTempPause] && ![reverse::reexecute]} {
        run::deleteRunPoint 0
    }

    if $cur_run_with_keep {
        pop_runkeep_stack
    }

    register::postExists "synopsys::run" $rtn $args

    if {[string equal $type external_intr] &&
        [string equal [synUtils::getCodeLabel] verdi] &&
        [info commands setUcliVerdiStatus] != ""} {
        if { [llength [status file]] == 0 } {
            ;# in case of "run" not in a script:
            ;# will execute "run" after detaching
            runAfterDetachVerdi 1
        }
        setUcliVerdiStatus 2 ;# 2==ucliVerdiAttaching defined in DVE/Prod/NoGui/noGuiMain.cxx
        return $rtn
    }
    ;# As needed by star 9000365782
    ;# when hit stop button in DVE during running do scripts, need skip error
    if { ! [info exists ::env(VCS_CTRLC_NO_ERR)] && [ucliCore::isTempPause] == 0 && !$cur_run_with_keep } {
        if { [string equal $type external_intr] } { return -code error $rtn }
    }
    return -code [synopsys::do::return_code] $rtn
}


;# -----------------------------------------------------------
;#  Run command when running reverse
;# -----------------------------------------------------------
proc run::_runReverse { } {
    variable reverseStopId -1

    # This is needed for DVE to do rewind during reverse
    # execution correctly.
    set ucliGUI::state "stopped"
    set reverseStopId -1
    set reverse_keep_going 1

    while { $reverse_keep_going } {
        set reverse_keep_going 0

        if { [catch {reverse::runBack} result] == 1 } {
            return -code error $result
        }

        if { $reverseStopId != -1 } {
            if { ![watch::_checkSkipNum $reverseStopId] } {
                return ""
            }
            array set bpEntry $watch::watchList($reverseStopId)
            if { [info exists bpEntry(skip,$reverseStopId)] } {
                set nrSkip $bpEntry(skip,$reverseStopId)
                if { $nrSkip > 0 } {
                    set reverse_keep_going 1
                }
            }
            set reverseStopId -1
        }
    }
    return ""
}

;#
;#  Process the command line arguments specified to 'synopsys::run'
;#
proc run::processRun { args } {
    # strip off outside curly braces
    if {[llength $args] == 1} {set args [lindex $args 0]}
    _parseOptions $args
    _verifyArgCombo
    return
}


;#
;#  Scan the arguments given
;#
proc run::_parseOptions { args } {
    variable Var
    variable hasRunPoint

    # strip off outside curly braces
    if {[llength $args] == 1} {set args [lindex $args 0]}

    # clear the variable 'Var' (from previous 'run' invocatons)
    array unset Var
    set type ""

    set argCount [ llength $args ]

    ;# by default run command will set up a tempory watchpoint except
    ;# simple "run" command
    set hasRunPoint 1
    if { $argCount == 0 } {
        ;# a run command without any argument
        set hasRunPoint 0
    }

    for { set idx 0 } { $idx < $argCount } { incr idx } {
        set flag [lindex $args $idx]
        switch -glob -- $flag {
            -ab* {
                if {![synUtils::matches "-absolute" $flag]} {
                set type Time; break}
                incr idx; set Var(Absolute) [lindex $args $idx]
                synUtils::check_for_trailing_unit Var(Absolute) idx args
            }
            -b* {
                if {![synUtils::matches "-breakpoint" $flag]} {
                set type Breakpoint; break}
                incr idx; set Var(Breakpoint) [lindex $args $idx]
            }
            -ch* {
                if {![synUtils::matches "-change" $flag]} {
                set type Event; break}
                incr idx; set Var(Change) [lindex $args $idx]
            }
            -d* {
                if {![synUtils::matches "-delta" $flag]} {
                set type Delta; break}
                set Var(Delta) ""
            }
            -e* {
                if {![synUtils::matches "-event" $flag]} {
                set type Event; break}
                incr idx; set Var(Change) [lindex $args $idx]
            }
            -f* {
                switch -glob -- $flag {
                    -fa* {
                        if {![synUtils::matches "-falling" $flag]} {
                        set type Event; break}
                        incr idx; set Var(Negedge) [lindex $args $idx]
                    }
                    -fi* {
                        if {![synUtils::matches "-file" $flag]} {
                        set type FLIT; break}
                        incr idx; set Var(File) [lindex $args $idx]
                    }
                    default {
                        return -code error [synUtils::ucliMsgReport UCLI-059 $flag "'-falling' or '-file'" run]
                    }
                }   ;# end switch
            }
            -i* {
                if {![synUtils::matches "-instance" $flag]} {
                set type FLIT; break}
                incr idx; set Var(Instance) [lindex $args $idx]
            }
            -k* {
                if {![synUtils::matches "-keep" $flag]} {
                set type Keep; break}
                if [info exists synopsys::env(hasZebu)] {
                    synUtils::ucliMsgReportWarn UCLI-CMDOPT-IGNOR "-keep" run "not working in SimXL mode" run
                } else {
                    set Var(Keep) $args
                }
            }
            -l* {
                if {![synUtils::matches "-line" $flag]} {
                set type FLIT; break}
                incr idx; set Var(Line) [lindex $args $idx]
            }
            -n* {
                switch -glob -- $flag {
                    -nb* {
                        if {![synUtils::matches "-nba" $flag]} {
                        set type Nba; break}
                        set Var(Nba) ""
                    }
                    -ne* {
                        if {![synUtils::matches "-negedge" $flag]} {
                        set type Event; break}
                        incr idx; set Var(Negedge) [lindex $args $idx]
                    }
                    default {
                        #set msg "Ambiguous option '$flag'; "
                        return -code error [synUtils::ucliMsgReport UCLI-059 $flag "'-nba' or '-negedge'" "run"]
                    }
                }  ;# switch
            }
            -r* {
                switch -glob -- $flag {
                    -rel* {
                        if {![synUtils::matches "-relative" $flag]} {
                        set type Time; break}
                        incr idx; set Var(Relative) [lindex $args $idx]
                        synUtils::check_for_trailing_unit Var(Relative) idx args
                    }
                    -rev* {
                        if {![synUtils::matches "-reverse" $flag]} {
                            set type Reverse; break
                        }
                        set Var(Reverse) ""
                    }
                    -ri* {
                        if {![synUtils::matches "-rising" $flag]} {
                        set type Event; break}
                        incr idx; set Var(Posedge) [lindex $args $idx]
                    }
                    default {
                        #set msg "Ambiguous option '$flag'; "
                        return -code error [synUtils::ucliMsgReport UCLI-059 $flag "'-relative' or '-rising'" run]
                    }
                }  ;# switch
            }
            -p* {
                if {![synUtils::matches "-posedge" $flag]} {
                set type Event; break}
                incr idx; set Var(Posedge) [lindex $args $idx]
            }
            -t* {
                if {![synUtils::matches "-thread" $flag]} {
                set type FLIT; break}
                incr idx; set Var(Thread) [lindex $args $idx]
            }
            -* {
                ;#Unknown flag
                return -code error [synUtils::ucliMsgReport UCLI-003 $flag run]
            }
            default {
                # assume number is relative time
                if {[info exists Var(Relative)]} {
                    return -code error [synUtils::ucliMsgReport UCLI-060 $flag run]
                }
                set Var(Relative) $flag
                synUtils::check_for_trailing_unit Var(Relative) idx args
            }
        }
    }  ;# end for

    # were any parse errors raised?
    if { [string length $type]} {
        ;#unknown flag
        return -code error [synUtils::ucliMsgReport UCLI-003 $flag run]
    }
    return
}

;#
;#  Verify legal argument combinations
;#
proc run::_verifyArgCombo {} {
    variable Var
    variable hasRunPoint

    if [info exists Var(Keep)] {
        # NYI: -keep not working with -reverse or -breakpoint
        if [info exists Var(Reverse)] {
            synUtils::ucliMsgReportWarn UCLI-CMDOPT-IGNOR "-keep" run "not working with \"-reverse\"" run
            unset Var(Keep)
        } elseif [info exists Var(Breakpoint)] {
            synUtils::ucliMsgReportWarn UCLI-CMDOPT-IGNOR "-keep" run "not working with \"-breakpoint\"" run
            unset Var(Keep)
        } else {
            set hasRunPoint 0
        }
    }

    # ---------------------------------------------------------------
    #  Time watch points (absolute/negative)
    # ---------------------------------------------------------------
    if { [info exists Var(Absolute)] || [ info exists Var(Relative) ] } {
        return [_setupTime]
    }
    # ---------------------------------------------------------------
    #  FLIT run points (file/line/instance/thread)
    # ---------------------------------------------------------------
    if { [info exists Var(File)] || [ info exists Var(Line) ] || \
                [info exists Var(Instance)] } {
        return [_setupFLIT]
    }

    # ---------------------------------------------------------------
    #  Posedge/Negedge/Change run points
    #  Rising/Falling/Event run points
    #  run -posedge|negedge|change <name>
    #  run -rising|falling|event <name>
    # ---------------------------------------------------------------
    if { [info exists Var(Posedge)] ||
        [info exists Var(Negedge)] ||
        [info exists Var(Change)] } {
        return [_setupChange]
    }

    # ---------------------------------------------------------------
    #  Delta run points     'run -delta'
    # ---------------------------------------------------------------
    if { [info exists Var(Delta)] } { return [_setupDelta] }

    # ---------------------------------------------------------------
    #  NBA run points     'run -nba'
    # ---------------------------------------------------------------
    if { [info exists Var(Nba)] } { return [_setupNba] }

    ;# allow 'run' with out any arguments to behave
    ;#  as 'continue' :-(
    ;#set msg "Option sequence not supported at this time"
    ;#return -code error $msg

    if [info exists Var(Keep)] {
        # push 'run -keep' into runkeep_stack
        push_runkeep_stack "-keep"
    }

    return
}


# Remove temporary 'run' breakpoint (if present).
# If 'allowRecreate' is 1, then the temporary breakpoint can
# be re-created by recreateTempBreakpoints. 
proc run::deleteRunPoint {allowRecreate} {
    variable tempTimeBreakpoint_
    variable tempLineBreakpoint_
    if {!$allowRecreate} {
        set tempTimeBreakpoint_ ""
        set tempLineBreakpoint_ ""
    }

    variable hasRunPoint
    if {!$hasRunPoint} {
        return
    }
    set hasRunPoint 0

    variable _rTrace
    set options "{run} {0}"

    ;# catch case where time BP deleted already by tool
    if { [catch {synUtils::sendTool _icl_stopDelete $options} rtn] } {
        if {$_rTrace} {puts "Failed to delete the run point"}
    }
}



;# ----------------------------------------------------------------------
;# ----------------------------------------------------------------------
;#   Internal utility routines
;# ----------------------------------------------------------------------
;# ----------------------------------------------------------------------

;# DEPRICATED
;#
;#  Verify that a line watch wasn't specified
;#
proc run::_verifyNoLine { type } {
    variable Var

    if { [info exists Var(File)] || [info exists Var(Line)] ||
        [info exists Var(Scope)] || [info exists Var(Thread)] } {
        set msg "Unable to specify '$type' and 'line' concurrently"
        return [ error $msg "" error ]
    }
    return
}


;# DEPRICATED
;#
;#  Verify that an event watch wasn't specified
;#
proc run::_verifyNoEvent { type } {
    variable Var

    if { [info exists Var(Qualifier)]  } {
        set msg "Unable to specify '$type' and 'event' concurrently"
        return [ error $msg "" error ]
    }
    return
}


;# DEPRICATED
;#
;#  Verify that an absolute or relative watch wasn't specified
;#
proc run::_verifyNoTime { type } {
    variable Var

    if { [info exists Var(Absolute)] || [info exists Var(Relative)] } {
        set msg "Unable to specify '$type' and 'time' concurrently"
        return [ error $msg "" error ]
    }
    return
}


# Create temporary time breakpoint (absolute or relative)
# when parsing 'run' command.
proc run::_setupTime  {} {
    variable Var
    variable _Map
    variable tempTimeBreakpoint_
    variable hasRunPoint

    synUtils::lookForExtras run time Var _Map
    synUtils::checkForTooMany Var   ;# check that only one 'type' was given

    set hasReverse [info exists Var(Reverse)]
    if [ info exists Var(Absolute) ] {
        set simTime [ watch::_absoluteTime $Var(Absolute) 1 $hasReverse ]
    } else {
        set t [ _analyzeTime $Var(Relative)]
        if {$t==0 && !$hasReverse} {
            if [info exists Var(Keep)] {
                unset Var(Keep)
                set hasRunPoint 1
                synUtils::ucliMsgReportWarn UCLI-CMDOPT-IGNOR "-keep" run "not working with relative time \"0\"" run
            }
            synUtils::sendTool2 _icl_stopDelta 0 run
            return
        } else {
            set simTime [ watch::_relativeTime $Var(Relative) $hasReverse ]
        }
    }

    if [info exists Var(Keep)] {
        #if ![catch {eval stop -once -absolute $simTime} bpid] {}
        if ![catch {eval stop -once -quiet -hidden -absolute $simTime} bpid] {
            push_runkeep_stack $Var(Keep) $bpid
            return
        } else {
            return -code error $bpid
        }
    }

    set tempTimeBreakpoint_ $simTime
    synUtils::sendTool2 _icl_stopAbsolute $simTime "" "" run 0
}


# Re-create temporary breakpoints (if present).
proc run::recreateTempBreakpoints {} {
    variable hasRunPoint
    variable tempTimeBreakpoint_
    variable tempLineBreakpoint_

    if {$tempTimeBreakpoint_ != ""} {
        synUtils::sendTool2 _icl_stopAbsolute $tempTimeBreakpoint_ "" "" run 0
        set hasRunPoint 1
    }
    if {$tempLineBreakpoint_ != ""} {
        _addFLIT $tempLineBreakpoint_
        set hasRunPoint 1
    }
}

;# -----------------------------------------------------------
;#  check whether a BP is hit with a skip count > 0 while
;#  executing run -reverse
;# -----------------------------------------------------------
proc run::_reverseHitSkipBP { args } {
    variable reverseStopId -1

    set stopId $args

    if { [reverse::reexecute] } {
        if { $stopId != "" } {
            if { [info exists watch::watchList($stopId)] } {
                array set bpEntry $watch::watchList($stopId)
                if { [info exists bpEntry(skip,$stopId)] } {
                    set nrSkip $bpEntry(skip,$stopId)
                    if { $nrSkip > 0 } {
                        set reverseStopId $stopId
                        return 1
                    }
                }
            }
        }
    }
    return 0
}

#  FLIT run point
proc run::_setupFLIT {} {
    variable Var
    variable _Map
    variable tempLineBreakpoint_

    ;# scan args specified and report extra ones
    synUtils::lookForExtras run flit Var _Map
    ;#        _lookForExtras flit  ;# scan args specified and report extra ones

    # set 'file' based on user's input for current location w/i env array
    if {[info exists Var(File)]} { set file $Var(File)
    } else { set file [synEnv::getValue file]}

    # set 'line' based on user's input or return error
    if {[info exists Var(Line)]} { set line $Var(Line)
    } else {
        ;# run command incomplete
        return -code error [synUtils::ucliMsgReport UCLI-069 "'-line <nbr>'"]
    }

    # set 'instance' based on user's input for cur location w/i env array
    if {[info exists Var(Instance)]} { set instance $Var(Instance)
    } else { set instance "\"\"" }

    # set 'thread' based on what was passed in or current env array
    if {[ info exists Var(Thread) ]} {
        set thread $Var(Thread)
        if { ! [string is integer -strict $thread ] } {
            ;#value missing or incorrect
            return -code error [synUtils::ucliMsgReport UCLI-001 "-thread" $thread run run]
        }
    } else { set thread "" }

    if [info exists Var(Keep)] {
        set opts [list -file $file -line $line -instance $instance]
        if {$thread!=""} {lappend opts -thread $thread}
        # if ![catch {eval stop -once $opts} bpid] {}
        if ![catch {eval stop -once -quiet -hidden $opts} bpid] {
            push_runkeep_stack $Var(Keep) $bpid
            return
        } else {
            return -code error $bpid
        }
    }

    set tempLineBreakpoint_ [list $file $line $instance $thread]
    return [_addFLIT $tempLineBreakpoint_]
}


#  Add a file/line/instance/thread run point
proc run::_addFLIT { breakpointInfo } {
    set condition ""
    set object ""
    set object_id ""

    set sourceFile [lindex $breakpointInfo 0]
    set sourceLine [lindex $breakpointInfo 1]
    set instance [lindex $breakpointInfo 2]
    set thread [lindex $breakpointInfo 3]
    synUtils::sendTool2 -tool_first _icl_stopFLIT $sourceFile $sourceLine $instance $thread run 0 $condition $object $object_id
}


# Posedge/negedge/change run point
proc run::_setupChange {} {
    variable Var
    variable _Map

    ;# scan args specified and report extra ones
    synUtils::lookForExtras run change Var _Map
    ;#        _lookForExtras change  ;# scan args specified and report extra ones
    synUtils::checkForTooMany Var  ;# check that only one 'type' was given

    # there should be only one entry in Var array except -reverse -keep
    # which should be the correct text used for ICL
    foreach name [array names Var] {
        if [string equal $name Reverse] continue
        if [string equal $name Keep] continue
        set eventType [string tolower $name]  ;# e.g. posedge/negedge/change
        break
    }
    set nid $Var($name)

    if [info exists Var(Keep)] {
        #if ![catch {eval stop -once -$eventType $nid} bpid] {}
        if ![catch {eval stop -once -quiet -hidden -$eventType $nid} bpid] {
            push_runkeep_stack $Var(Keep) $bpid
            return
        } else {
            return -code error $bpid
        }
    }

    return [ _addChange $eventType $nid ]
}


#  Add the actual 'stop' point in the tool
#  or return error message if attempt fails
proc run::_addChange {eventType nid} {
    set scope [synEnv::getValue scope]
    set frame  [synEnv::getValue frame]
    set thread [synEnv::getValue thread]
    synUtils::sendTool2 _icl_stopEvent $eventType $nid $scope run 0 $frame $thread "" "" "" 0 ""
}


#  support '-delta'
proc run::_setupDelta {} {
    variable Var
    variable hasRunPoint

    if [info exists Var(Keep)] {
        unset Var(Keep)
        set hasRunPoint 1
        synUtils::ucliMsgReportWarn UCLI-CMDOPT-IGNOR "-keep" run "not working with \"-delta\"" run
    }

    ;# ICL syntax:  _icl_stopDelta <flag> <type>
    synUtils::sendTool2 _icl_stopDelta 1 run
}

#  support '-nba'
proc run::_setupNba {} {
    variable Var
    variable hasRunPoint

    if [info exists Var(Keep)] {
        unset Var(Keep)
        set hasRunPoint 1
        synUtils::ucliMsgReportWarn UCLI-CMDOPT-IGNOR "-keep" run "not working with \"-nba\"" run
    }

    ;# ICL syntax:  _icl_stopDelta <flag> <type>
    synUtils::sendTool2 _icl_stopDelta n run
}

#  support '-breakpoint'
proc run::_runBreakpoint {} {
    variable Var 

    set enList [watch::enableRunBreakpoints $Var(Breakpoint)]
    if { [info exists Var(Reverse)] } {
        run -reverse
    } else {
        puts [run]
    }
    watch::restoreRunBreakpoints $enList
}

;#  Take a user specified time value and normalize it
;#  to a global simulation time string
proc run::_analyzeTime { timeVal } {

    variable _rTrace
    if { ! [regexp "^(\[0-9\.]*)(\[mMuUnNpPfF]?\[sS])?\$" $timeVal junk timeNum unit] || ($timeNum == {})|| ($timeNum == ".") } {
        return -code error [synUtils::ucliMsgReport UCLI-RUN-INCORRECT-RELATIVE $timeVal]
    }
    if { $_rTrace } { puts " ------------- timeNum=$timeNum unit=$unit" }

    if { $unit == {} } { ;# xgli ...
        set unit [synopsys::config timebase]
        if { $unit == {} } {
            set simTime $timeNum
        } else {
            set simTime [watch::_convertUserTimeToSimTime $timeNum $unit]
            if { $simTime == {} } { return {} }
        }
    } else {
        set simTime [watch::_convertUserTimeToSimTime $timeNum $unit]
        if { $simTime == {} } { return {} }
    }

    set timePair [split $simTime '.']
    set integralSimTime [lindex $timePair 0]
    set fractionalSimTime [lindex $timePair 1]

    if { ! [regexp "^\[0]*$" $fractionalSimTime junk] } {
        ;#Warning-Time is too precise for simulator
        synUtils::ucliMsgReportWarn UCLI-007 $fractionalSimTime
    }
    return $integralSimTime
}

proc run::push_runkeep_stack { {opt ""} {hasBP 0} } {
    variable runkeep_stack
    variable runkeep_index
    incr runkeep_index
    if $hasBP {watch::setEntryAttribute $hasBP runkeep_index $runkeep_index}
    set runkeep_stack($runkeep_index,option) $opt
    set runkeep_stack($runkeep_index,hasBP) $hasBP
    set runkeep_stack($runkeep_index,state) 0
}

proc run::pop_runkeep_stack {} {
    variable runkeep_stack
    variable runkeep_index
    if !$runkeep_index return
    if $runkeep_stack($runkeep_index,hasBP)>0 {
        stop -delete $runkeep_stack($runkeep_index,hasBP)
    }
    unset runkeep_stack($runkeep_index,option)
    unset runkeep_stack($runkeep_index,hasBP)
    unset runkeep_stack($runkeep_index,state)
    incr runkeep_index -1
}

proc run::runkeep_cleanup {} {
    variable runkeep_stack
    variable runkeep_index
    variable runkeep_status
    if !$runkeep_index return
    set runkeep_status 0
    if !$runkeep_stack($runkeep_index,state) {
        ;# push is done but error out befor sending _icl_continue
        pop_runkeep_stack
    }
}

proc run::runkeep_curcmd {} {
    variable runkeep_stack
    variable runkeep_index
    if !$runkeep_index return
    return "run $runkeep_stack($runkeep_index,option)"
}

proc run::runkeep_info { idx } {
    variable runkeep_stack
    variable runkeep_index
    if $idx>$runkeep_index return 
    set result "Runkeep#$idx \"run $runkeep_stack($idx,option)\""
    if [set bpid $runkeep_stack($idx,hasBP)] {
        if $bpid==-1 {
            append result "\n  status: complete"
        } else {
            append result "\n  status: incomplete"
        }
    }
    return $result
}

proc run::runkeep_hitbp { idx } {
    variable runkeep_stack
    variable runkeep_index
    if $idx>$runkeep_index return 
    if $runkeep_stack($idx,state)==2 {
        # give a message when run point hit in pause mode
        puts "\nRunkeep#$idx \"run $runkeep_stack($idx,option)\" is complete."
    }
    set runkeep_stack($idx,hasBP) -1
}

proc run::runkeep_save {} {
    variable runkeep_stack
    variable runkeep_index
    if !$runkeep_index { return "" }
    set rst ""
    for { set idx 1 } { $idx <= $runkeep_index } { incr idx } {
        if $runkeep_stack($idx,hasBP)>0 {
            lappend rst $runkeep_stack($idx,hasBP)
        }
    }
    return $rst
}

proc run::runkeep_restore { args } {
    variable runkeep_stack
    variable runkeep_index
    ;# remove 'saved' run points
    if { $args != "" } { catch {eval stop -delete $args} }
    
    ;# cleanup runkeep stack
    if [ucliCore::isNativeUcliMode] return
    ;# ucli2Proc flow: make 'run -keep' (before restore) complete
    if !$runkeep_index return
    for { set idx 1 } { $idx <= $runkeep_index } { incr idx } {
        set runkeep_stack($idx,hasBP) -1
    }
}

;# It will only be used by nativeUcliMode
proc run::runkeep_pre_restore {} {
    variable runkeep_index
    if !$runkeep_index { return 0 }
    if ![synopsys::macro_is_running] { return 0 }
    if [synopsys::do::macro_nofile] { return 1 }
    return 0
}

;# It will only be used by nativeUcliMode
proc run::runkeep_post_restore { args } {
    variable runkeep_restore_pause
    if $args==1 { set runkeep_restore_pause 1 }
}

;#-------------------------------------------------------------------
;#  Man/help for 'run'
;#-------------------------------------------------------------------

helpdoc set {synopsys::run} {
    brief    [run::_manRunText]
    usage    [run::_manRunUsage]
    examples [run::_manRunExamples]
    options  { subst }
}

;#  Callable from outside
;#  usage: run::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
;#       'full' gives long  description
proc run::help { {type text} } {
    set msg ""

    switch -glob -- $type {
        text { append msg  [_manRunText ] }
        info { append msg [_manRunInfo ] }
        full { append msg [_manRunFull ] }
        examples { append msg [_manRunExamples ] }
        default { append msg [_manRunInfo] }
    }
    return $msg
}

proc run::_manRunText { } {
    return "Advance the tool and stop"
}

;#
;#  Return the valid options for the command '-info'
;#
proc run::_manRunInfo { } {
    set msg "[_manRunText]\n"
    append msg "usage: \n"
    append msg "[_manRunUsage]\n"
    return [string trim $msg]
}

proc run::_manRunUsage { } {
    append msg "    run \[\-reverse\] <time>    ;#  advance the tool a 'relative' time\n"
    append msg "        where 'time' is a <number>\[.<number\]\[unit\]\n"
    append msg "              'unit' is one of \[ s | ms | us | ns | ps | fs \]\n"
    append msg "        If '-reverse' is specified, go back in time.\n"
    append msg [_manRunTime]
    append msg [_manRunFLIT]
    append msg [_manRunEvent]
    append msg [_manRunBreakpoint]
    append msg [_manRunDelta]
    append msg [_manRunNba]
    if ![info exists synopsys::env(hasZebu)] { append msg [_manRunKeep] }
    return [string trimright $msg]
}


;#
;#  Full help for run (help -full run)
;#
proc run::_manRunFull {} {
    set msg "[_manRunInfo]\n"
    append msg "\nExamples:\n"
    append msg "[_manRunExamples]"
    return $msg
}


;#
;#  Man for 'run -file <file> -line <line> -instance <inst> -thread <tid>'
;#
proc run::_manRunFLIT {} {
    variable _ICL

    if { ! [synUtils::checkSupported flit _ICL] } { return }
    set msg "    run \[\-reverse\] -line <lineno> \[-file <file>\] \[-instance <nid>\] \[-thread <tid>\]\n"
    append msg "        where 'lineno' is a line number\n"
    append msg "              'file' is a file name\n"
    append msg "              'nid' is a nested identifier (hierarchical path name)\n"
    append msg "              'tid' is a thread id\n"
    append msg "        If '-reverse' is specified, go back to the specified line.\n"
    return $msg
}

;#
;#  Man for 'run -absolute | relative <time>'
;#
proc run::_manRunTime {} {
    variable _ICL

    if { ! [synUtils::checkSupported time _ICL] } { return }
    set msg "    run \[\-reverse\] -absolute | relative <time> \n"
    append msg "        where 'time' is a <number>\[.<number\]\[unit\]\n"
    append msg "              'unit' is one of \[ s | ms | us | ns | ps | fs \]\n"
    append msg "        If '-reverse' is specified, go back to the specified absolute or relative time.\n"
    return $msg
}

;#
;#  Man for 'run -posedge | negedge | change <nid>'
;#
proc run::_manRunEvent {} {
    variable _ICL

    if { ! [synUtils::checkSupported change _ICL] } { return }
    set msg    "    run -posedge | rising <nid> \n"
    append msg "    run -negedge | falling <nid> \n"
    append msg "    run -change  | event <nid> \n"
    append msg "        where 'nid' is a nested identifier (hierarchical path name)\n"
    return $msg
}

;#
;#  Man for 'run [-reverse] -breakpoints { bp1 bp2 ... }'
;#
proc run::_manRunBreakpoint {} {
    variable _ICL

    set msg    "    run \[-reverse\] -breakpoint bp1\n"
    append msg "    run \[-reverse\] -breakpoint { bp1 bp2 ... }\n"
    append msg "        run until the breakpoint is hit.\n"
    append msg "        where 'bp1, bp2' are valid breakpoint ids.\n"
    append msg "        If '-reverse' is specified, go back in time until the closest breakpoint is hit.\n"
    return $msg
} ;# run::_manRunBreakpoint

;#
;#  Man for 'run -delta'
;#
proc run::_manRunDelta {} {
    variable _ICL

    if { ! [synUtils::checkSupported delta _ICL] } { return }
    set msg "    run -delta \n"
    append msg "        in pure Verilog design, only supported for v2k/nba event delta cycle\n"
    return $msg
}

;#
;#  Man for 'run -nba'
;#
proc run::_manRunNba {} {
    variable _ICL

    if { ! [synUtils::checkSupported delta _ICL] } { return }
    set msg    "    run -nba \n"
    append msg "        only supported in pure Verilog or MX design\n"
    return $msg
}

;#
;#  Man for 'run -keep *'
;#
proc run::_manRunKeep {} {
    set msg    "    run -keep \n"
    append msg "    run -keep <time> \n"
    append msg "    run -keep -absolute | relative <time> \n"
    append msg "    run -keep -line <lineno> \[-file <file>\] \[-instance <nid>\] \[-thread <tid>\]\n"
    append msg "    run -keep -posedge | rising <nid> \n"
    append msg "    run -keep -negedge | falling <nid> \n"
    append msg "    run -keep -change  | event <nid> \n"
    append msg "        If there is no Ctrl-C during run command execution, the behavior is same\n"
    append msg "        as the above one without '-keep'; otherwise, when '-keep' is specified,\n"
    append msg "        Ctrl-C pauses this command instead of cancelling it.\n"
    return $msg
}

;#
;#  Run examples
;#
proc run::_manRunExamples {} {

    set prompt [help::getPrompt]

    append msg [_manRunExampleTime $prompt]
    append msg [_manRunExampleFLIT $prompt]
    append msg [_manRunExampleEvent $prompt]
    append msg [_manRunExampleDelta $prompt]

    return $msg
}

proc run::_manRunExampleTime { prompt } {
    variable _ICL

    if { ! [synUtils::checkSupported time _ICL] } { return }
    append msg "$prompt" "run 4s\n"
    append msg "Run point triggered at time 4; \n"
    append msg "$prompt" "run -absolute 10\n"
    append msg "Run point triggered at time 10; \n"
    append msg "$prompt" "run -relative 4\n"
    append msg "Run point triggered at time 14; \n"
    return $msg
}

proc run::_manRunExampleFLIT { prompt } {
    variable _ICL

    if { ! [synUtils::checkSupported flit _ICL] } { return }
    append msg "$prompt" "run -line 55 -instance apex.top0.design_top1\n"
    append msg "Run point triggered at time 17; \n"
    return $msg
}

proc run::_manRunExampleEvent { prompt } {
    variable _ICL

    if { ! [synUtils::checkSupported change _ICL] } { return }
    append msg "$prompt" "run -change clk\n"
    append msg "Run point triggered at time 20; \n"
    return $msg
}

proc run::_manRunExampleDelta { prompt } {
    variable _ICL

    if { ! [synUtils::checkSupported delta _ICL] } { return }
    ;#return $msg
    return
}
