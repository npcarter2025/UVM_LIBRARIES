# SYNOPSYS CONFIDENTIAL -- This is an unpublished, proprietary work
# of Synopsys, Inc., and is fully protected under copyright and trade
# secret laws. You may not view, use, disclose, copy, or distribute
# this file or any information contained herein except pursuant to a
# valid written license from Synopsys.

# TCL part of reverse debug implementation.
# It mostly provides interface to other parts of UCLI.
# Core reverse debug algorithms are implemented in C++, see
# vgcommon/ucli_impl/reverse.cc

package require Tcl 8.3
package require listing
package require watch
package require synUtils

package provide reverse 1.0


namespace eval reverse {
    # Set to 1 when some reverse command is being executed.
    variable executingReverseCommand_ 0

    # Set to 1 when 'run' or 'step' command us used 
    # for reverse execution command implementation.
    variable reexecute_ 0

    variable restoreCheckpointGenerate_ 0
    variable oldCheckpointGenerate_ 0

    # Passed as argument for "Reverse Next in Thread" and "Reverse Step in Thread".
    variable activeThread_ 0

    # Enable basic block optimization.
    variable basicBlockOptimization_ 1

    # Enable run from past optimization in "keep future" mode.
    variable runFromPastOptimization_ 1

    # Print out some text when "run from past"
    # optimization was done (used for testing).
    variable traceRunFromPastOptimization_ 0

    # Allow "repeat reverse command" optimization.
    variable repeatOptimization_ 1

    # Flags to enable some tracing info (for testing and debugging).
    variable traceRepeatOptimzation_ 0

    # Trace checkpoint number to which rewind is done
    # during execution of reverse command.
    variable traceCheckpointRewind_ 0

    # Enable tracing for debugging.
    variable trace_ 0

    # Enable ICL tracing.
    variable traceIcl_ 0

    # Enable tracing of undo/redo functionality.
    variable traceUndo_ 0

    # Display simulation output during reverse command execution.
    variable traceOutput_ 0

    # Fill-in checkpoint interval (in ms).
    variable fillinInterval 250

    # Need create checkpoint before the following run/next/step command.
    variable needCheckpoint_ 0

    # When set to 1 use a new 'Reverse Finish' implementation
    # (which is based on a breakpoint + 'Reverse Continue').
    # There are still a few cases where old implementation works better:
    # unit_UCLI/reverse_debug/reverse_finish/reverse_finish_task.vgt
    # unit_UCLI/reverse_debug/keep_future/next_cross_force.vgt
    # unit_UCLI/reverse_debug/basic_block_opt/basic_block_finish_notb.vgt
    variable newFinishImpl_ 1

    # When set to 1 use new 'Reverse Next in Thread' implementation
    # (which is similar to 'Reverse Next').
    variable newNextThreadImpl_ 1

    # Which command caused needCheckpoint_ set to 1.
    variable checkpointTrigger_ ""

    # Display simulation output until the end of the
    # currently executing reverse command.
    variable outputUntilCommandEnd_ 0

    # Set to 1 when reverse execution is done
    # from simulation crash.
    variable startFromCrash_ 0

    # Convert value change breakpoints to line breakpoints
    # based on driver info when possible for interface
    # and class members respectively.
    variable convertInterfaceMemberBreakpoint_ 1
    variable convertClassMemberBreakpoint_ 1

    # Set to 1 after one from the above two variable is changed
    # from default value.
    variable convertDefaultChanged_ 0

    # Set to 1 when Specman 'sn' command 
    # has already been wrapped.
    variable specmanCommandWrapped_ 0

    # Set to 1 after pre-/post- commands are registered. 
    variable commandHooksInstalled_ 0
}


# Called immediately after simulation startup.
proc reverse::afterSimulationStart {} {
    set enableByStart [synUtils::sendTool -active "_icl_getExecutionInfo -enable_by_start"]
    if {$enableByStart} {
        # simv -reverse_debug 
        if {[reverse::canEnable]} {
            config reversedebug on
            config keepfuture on
        }
    }
}


# Return 1 if running under DVE.
proc reverse::runningUnderDve {} {
    return [ucliGUI::guiActive]
}


# Wrapper over Specman 'sn' command.
proc wrapperSpecmanSn {args} {
    reverse::needCheckpoint "Specman command"
    return [eval ::originalSpecmanSn $args]
}


# Wrap around Specman 'sn' command to add a checkpoint
# when "sn load" or "sn test" is called after reverse 
# debug is enabled.
proc reverse::wrapSpecmanCommand {} {
    variable specmanCommandWrapped_
    if {$specmanCommandWrapped_} {
        return 
    }

    if {[info commands sn]==""} {
        return 
    }

    set specmanCommandWrapped_ 1
    rename ::sn ::originalSpecmanSn
    rename ::wrapperSpecmanSn ::sn
}


# Return 1 if reverse debug or keep future mode can be turned on.
# Otherwise issue error message why it can't be turned on
# and return 0.
proc reverse::canEnableFeature {feature featureMiddle} {
    if {[ucliCore::isNativeUcliMode]} {
        synUtils::ucliMsgReportWarn UCLI-REV-NU $feature   
        return 0
    }

    set designInfo [synUtils::sendTool -active "_icl_designInfo"]
    if {$designInfo == 2} {
        # Pure VHDL designs are not supported.
        synUtils::ucliMsgReportWarn UCLI-REV-VHDL $feature $feature
        return 0
    }

    cbug::check_puresc
    if {[cbug::is_puresc]} {
        synUtils::ucliMsgReportWarn UCLI-REV-SC $feature $feature
        return 0
    }

    set hasAce [synUtils::sendTool -active "_icl_reverseDebug -has_ace"]
    if {$hasAce} {
        synUtils::ucliMsgReportWarn UCLI-REV-ACE $feature $feature
        return 0
    }

    set hasSimprofile [synUtils::sendTool -active "_icl_reverseDebug -has_simprofile"]
    if {$hasSimprofile} {
        synUtils::ucliMsgReportWarn UCLI-REV-SIMPROFILE $feature $feature   
        return 0
    }

    set hasSpecmanGui [synUtils::sendTool -active "_icl_reverseDebug -has_specman_gui"]
    if {$hasSpecmanGui} {
        synUtils::ucliMsgReportWarn UCLI-REV-SPECMAN-GUI $feature $feature  
        return 0
    }

    set hasSpecman [synUtils::sendTool -active "_icl_reverseDebug -has_specman"]
    if {$hasSpecman && $feature=="Reverse debug"} {
        wrapSpecmanCommand
    }

    set hasAccess [synUtils::sendTool -active "_icl_reverseDebug -has_access_flag"]
    if {!$hasAccess} {
        # Missing '-debug_access+reverse'.
        synUtils::ucliMsgReportWarn UCLI-REV-CAP $feature   
        return 0
    }

    if {[runningUnderDve]} {
        synUtils::ucliMsgReportWarn UCLI-REV-DVE $feature
        return 0
    }

    return 1
}


# Return 1 if reverse debug can be turned on.
# Otherwise issue error message why it can't be turned on
# and return 0.
proc reverse::canEnable {} {
    return [canEnableFeature "Reverse debug" "reverse debug"]
}


# Return 1 if "keep future" mode can be enabled.
proc reverse::canEnableKeepFuture {} {
    return [canEnableFeature "Keep future mode" "keep future mode"]
}


# This is needed for "repeat command" optimization.
proc reverse::reverseSaveUcliCommand {command} {
    # Implemented in C++.
}


# Store current UCLI command which is being executed.
proc reverse::saveUcliCommand {command} {
    if {[ucliCore::isNativeUcliMode]} {
        return
    }

    if {[executingReverseCommand]} {
        return
    }

    reverseSaveUcliCommand $command
}


# Save current "next" UCLI command together with arguments.
proc reverse::saveNextArgs {args} {
    saveUcliCommand "next $args" 
}


# Save current "step" UCLI command together with arguments.
proc reverse::saveStepArgs {args} {
    saveUcliCommand "step $args" 
}


# Save current "run" UCLI command together with arguments.
proc reverse::saveRunArgs {args} {
    saveUcliCommand "run $args" 
}


# Clear current UCLI command checkpoint join or kill.
proc reverse::saveCheckpointArgs {args} {
    if {[string first "-join" $args] >= 0} {
        saveUcliCommand "" 
    }
}


# Clear current UCLI command.
proc reverse::clearCommand {args} {
    saveUcliCommand ""
}


# Clear current UCLI command after 'stop' UCLI-command
# unless 'stop -show' is done.
proc reverse::clearCommandStop {args} {
    if {[string first "-show" $args] < 0} {
        saveUcliCommand ""
    }
}


# Need create checkpoint before the following run/next/step.
proc reverse::needCheckpoint {command} {
    variable needCheckpoint_
    variable checkpointTrigger_

    if {$config::env(reversedebug)=="on"} {
        set needCheckpoint_ 1
        set checkpointTrigger_ $command
    }

    # When force etc. is done simulation state is changed and
    # we need to delete active point if present.
    checkpoint::checkDeleteActivePoint
}


# Need create checkpoint after force.
proc reverse::needCheckpointAfterForce {args} {
    needCheckpoint "force"
}


# Need create checkpoint after release.
proc reverse::needCheckpointAfterRelease {args} {
    needCheckpoint "release"
}


# Need create checkpoint after constraints.
proc reverse::needCheckpointAfterConstraints {args} {
    needCheckpoint "constraints"
}


# Check if the given 'call' command can change simulation state
# and if so, return the name of the command (to be shown to the user
# as checkpoint label or in error message).
# Return "" if the command can't change the simulation state.
proc reverse::callChangesSimulationState {args} {
    if {[string first ".rand_mode(" $args] >= 0} {
        return "rand mode change"
    } elseif {[string first ".constraint_mode(" $args] >= 0} {
        return "constraint mode change"
    } elseif {[string first "\$asserton(" $args] >= 0} {
        return "assert on"
    } elseif {[string first "\$assertoff(" $args] >= 0} {
        return "assert off"
    } elseif {[string first "\$assertkill(" $args] >= 0} {
        return "assert kill"
    } elseif {[string first "mhpiUclifsdbDumpon" $args] >= 0 && \
                [string first "+delta" $args] >= 0 } {
        return "delta cycle on"
    } elseif {[string first "mhpiUclifsdbDumpoff" $args] >= 0 && \
                [string first "+delta" $args] >= 0 } {
        return "delta cycle off"
    } else {
        return ""
    }
}


# Check if need create checkpoint after call command.
proc reverse::needCheckpointAfterCall {args} {
    set command [callChangesSimulationState $args]
    if {$command!=""} {
        needCheckpoint "$command"
    }
}


# Check if need create checkpoint after step command.
proc reverse::needCheckpointAfterStep {args} {
    if {[string first " -re_randomize " $args] >= 0} {
        needCheckpoint "re-randomize"
    }
}


# Check if current can run the given command.
# Return 0 if execution is in the past in "keep future" mode and the command
# can potentially change simulation state.
proc reverse::canRunCommand {command} {
    if {($command=="force" || $command=="release" || $command=="constraints") 
        && [checkpoint::executionInPast]} { 
        return 0
    } else {
        return 1
    }
}


# Create checkpoint if there was previous force.
proc reverse::createCheckpointIfNeeded {args} {
    variable needCheckpoint_
    variable checkpointTrigger_

    if {$needCheckpoint_ && $config::env(reversedebug)=="on"} {
        set needCheckpoint_ 0
        checkpoint -add "after $checkpointTrigger_" -automatic_force
        set checkpointTrigger_ ""
    }
    return ""
}


# Cleanup some internal variables and reset internal state before restore.
proc reverse::cleanBeforeRestore {} {
    variable needCheckpoint_
    set needCheckpoint_ 0

    variable checkpointTrigger_
    set checkpointTrigger_ ""

    reverse::undoRedoImpl "reset"
}


# Create checkpoint before rewind in "keep future" mode 
# if there was previous force.
# This is needed since active point checkpoint is deleted eventually
# and force effect would be lost. Special force checkpoint
# prevents this.
proc reverse::createCheckpointBeforeJoin {args} {
    variable needCheckpoint_
    variable checkpointTrigger_

    if {$config::env(keepfuture)=="on" \
                && [string first "-join" $args] >= 0 } {
        createCheckpointIfNeeded $args
    }
}


# Return the current step counter.
proc reverse::getStepCounter {} {
    return [synUtils::sendTool -active "_icl_getExecutionInfo -step_counter"]
}


# Check that step counter is correctly implementing when stepping
# through the design. Use for testing.
proc reverse::testStepCounter {endStep} {
    set currentStep [getStepCounter]
    while {$currentStep <= $endStep} {
        synopsys::step
        if {"[senv state]"=="terminated"} {
            puts "Simulation terminated at step $currentStep"
            break
        }

        set newStep [getStepCounter]
        if {$currentStep==$newStep} {
            if {"[senv activeDomain]"=="VHDL"} {
                # Step counter is not yet supported for VHDL 
                # and will not be increased.
                continue
            }

            puts "ERROR: Step counter is not increased at step $currentStep!!!"
            incr newStep
        } elseif {$newStep > $currentStep+1} {
            puts "ERROR: Step counter increased by more than one at step $currentStep!!!"
        }
        set currentStep $newStep
    }    
}


# Check that line counter is correctly implemented when stepping
# through the design. Use for testing.
proc reverse::testLineCounter {count {verbose 0}} {
    synUtils::sendTool -active "_icl_collectExecutionInfo -line_counter"
    set previous 0
    for {set i 1} {$i<=$count} {incr i} {
        if {$verbose} {
            puts "= step #$i"
        }
        synopsys::step
        if {$verbose} {
            listing::printCurrentLocation
            puts "time = [senv time]"
        }

        set current [synUtils::sendTool -active "_icl_getExecutionInfo -move_counter"]
        if {$current != $previous + 1} {
            set stepCounter [synUtils::sendTool -active "_icl_getExecutionInfo -step_counter"]
            puts "ERROR: current is $current, previous is $previous after step $i, step counter $stepCounter"
        }
        set previous $current
    }
}


# Check that call depth is correctly computed.
# After 'Next' command the call depth should not increase
# (if active thread doesn't change).
# Run the test given number of times.
proc reverse::testCallDepth {count} {
    set previuosActiveThread 0
    set previousCallDepth 0
    for {set i 0} {$i<$count} {incr i} {
        set currentStep [getStepCounter]

        synopsys::next
        if {"[senv state]"=="terminated"} {
            puts "Simulation terminated at step $currentStep"
            break
        }

        set callDepth [synUtils::sendTool -active "_icl_getExecutionInfo -call_depth"]
        set activeThread [synUtils::sendTool -active "_icl_getExecutionInfo -active_thread"]
        if {$activeThread==$previuosActiveThread} {
            if {$callDepth > $previousCallDepth} {
                puts "ERROR: Call depth is increased from $previousCallDepth to $callDepth at step $currentStep (thread: $activeThread)!!!"
            }
        }

        set previuosActiveThread $activeThread
        set previousCallDepth $callDepth
    }
}


# Check that 'Step Reverse' after 'Step' goes to the same
# place where it was before. 
proc reverse::testReverseStep {count} {
    for {set i 0} {$i<$count} {incr i} {
        set currentStep [getStepCounter]
        synopsys::step
        if {"[senv state]"=="terminated"} {
            puts "Simulation terminated at step $currentStep"
            break
        }

        set startFile [senv activeFile]
        set startLine [senv activeLine]

        set currentStep [getStepCounter]
        synopsys::step
        if {"[senv state]"=="terminated"} {
            puts "Simulation terminated at step $currentStep"
            break
        }

        set currentStep [getStepCounter]
        synopsys::step -reverse
        set currentFile [senv activeFile]
        set currentLine [senv activeLine]

        if {$startFile!=$currentFile || $startLine!=$currentLine} {
            puts "ERROR: Reverse step went to $currentFile, $currentLine instead of $startFile, $startLine at step $currentStep!!!"

            # Stop after the first error, otherwise we might get an infinite loop.
            break
        }
    }
}


# Measure time in seconds for the given command.
proc reverse::measureTime {command} {
    set start [clock seconds]
    eval $command
    set end [clock seconds]
    return [expr $end - $start]
}


# Run some reverse debug performance tests for the current design.
# The command can be run immediately after simulation start-up 
# and produces 'performance.log' file with performance measurements
# of some reverse debug commands. 
# For example: "reverse::testPerformance {run 2000000} 20".
proc reverse::testPerformance { {forwardRunCommand run} {checkpoints 40} {session 0} } {
    config endofsim noexit
    config reversedebug on
    config keepfuture on
    config checkpointgenerate $checkpoints

    set fid [open performance.log w]
    puts $fid "[exec cat /proc/meminfo | grep MemFree]"

    puts $fid "\n* $forwardRunCommand: [measureTime $forwardRunCommand]s"
    set endTime [lindex [senv time] 0]
    set unit [lindex [senv time] 1]

    if {$session} {
        set saveCommand "checkpoint -save -session test.cpdb"
        puts $fid "save session: [measureTime $saveCommand]s"
        puts $fid "session size: [exec du -hs test.cpdb.checkpoints]"
        set checkpointFiles [exec ls  test.cpdb.checkpoints]
        set checkpointCount [expr [llength $checkpointFiles]/3]
        puts $fid "saved checkpoints: $checkpointCount"

        set restoreCommand "checkpoint -restore -session test.cpdb"
        puts $fid "restore session: [measureTime $restoreCommand]s"
    }

    set fractions "128 64 32 16 8 4 2"
    foreach fraction $fractions {
        set relativeTime [expr $endTime/$fraction]
        if {$relativeTime > 0} {
            set command "run -reverse $relativeTime$unit"
            puts $fid "run -reverse t/$fraction: [measureTime $command]s"
        }

        # Run back to active point
        run
    }

    set targetTime [expr $endTime*1/4]
    set command "run -reverse -absolute $targetTime$unit"
    puts $fid "run -absolute t/4: [measureTime $command]s"

    puts $fid "[exec cat /proc/meminfo | grep MemFree]"

    close $fid
}


# Test memory overhead of checkpoints.
# Can be used in the same way as "reverse::testPerformance" above.
proc reverse::testMemory { {forwardRunCommand run} {checkpoints 40}} {
    config endofsim noexit
    config reversedebug on
    config keepfuture on
    config checkpointgenerate $checkpoints

    set fid [open memory.log w]
    puts $fid "[exec cat /proc/meminfo | grep MemFree]"

    puts $fid "\n* $forwardRunCommand: [measureTime $forwardRunCommand]s"
    puts $fid [checkpoint -memory]
    puts $fid "[exec cat /proc/meminfo | grep MemFree]"

    close $fid
}


# Test rewind performance to a virtual checkpoint.
# We assume that some UVM error checkpoints will be created.
# Measure rewind performance to the last such checkpoint.
proc reverse::testRewindPerformance { {forwardRunCommand run} } {
    config endofsim noexit
    config reversedebug on
    config keepfuture on

    set fid [open performance.log w]
    puts $fid "$forwardRunCommand: [measureTime $forwardRunCommand]s"

    set allCheckpoints [checkpoint -tclList]
    foreach checkpoint $allCheckpoints {
        set id [lindex $checkpoint 0]
        set command "checkpoint -join $id"
        puts $fid "$command: [measureTime $command]s"
    }
    close $fid
}


# Run the specified unit test.
proc reverse::runTest {test} {
    synUtils::sendTool -active "_icl_checkpoint -test $test"
}


# Enable reverse debug tracing. Possible flags:
# * on - enable reverse execution tracing (default);
# * off - switch off all tracing;
# * List of the following (enable additionally to reverse execution tracing):
#   + cp - enable checkpoint tracing;
#   + undo - enable undo tracing;
#   + icl - enable icl tracing, e.g. breakpoint conversion.
# * all - the same as {cp undo icl}
proc reverse::trace { {flags on} } {
    variable trace_
    variable traceIcl_
    variable traceUndo_
    variable traceOutput_
    if {$flags=="off"} {
        set trace_ 0
        set traceUndo_ 0
        set traceIcl_ 0
        set traceOutput_ 0

        synUtils::sendTool -active {_icl_checkpoint -log 0}
        updateIclLog
    } else {
        set trace_ 1
        if {$flags=="all" || [string first "cp" $flags] >= 0} {
            synUtils::sendTool -active {_icl_checkpoint -log 1}
        }
        if {$flags=="all" || [string first "undo" $flags] >= 0} {
            set traceUndo_ 1
        }
        if {$flags=="all" || [string first "icl" $flags] >= 0} {
            set traceIcl_ 1
            updateIclLog
        }
        if {$flags=="all" || [string first "out" $flags] >= 0} {
            set traceOutput_ 1
        }
    }
}


# Run to the desired execution step.
proc reverse::runToStep {step {disableListing 0}} {
    set needRestoreListing 0
    if {$disableListing} {
        set needRestoreListing $listing::enabled
        listing -disable
    }

    set id [stop -counter step -value $step]
    synopsys::run
    stop -delete $id

    if {$needRestoreListing} {
        listing -enable
    }    
}


# Useful for debugging and testing (to compare with synopsys::stack command).
# Print out call stack without currently active source location.
proc reverse::stack {} {
    synUtils::sendTool -active "_icl_getExecutionInfo -call_stack"
}


# Set to 1 when some reverse command is being executed.
proc reverse::executingReverseCommand {} {
    variable executingReverseCommand_
    return $executingReverseCommand_
}


# Return 1 when 'run' or 'step' command us used 
# for reverse execution command implementation.
proc reverse::reexecute {} {
    variable reexecute_
    return $reexecute_
}


# Register pre-/post- commands as needed for reverse debug,
proc reverse::installCommandHooks {} {
    variable commandHooksInstalled_

    if {$commandHooksInstalled_} {
        return
    }

    set commandHooksInstalled_ 1

    # Commands, for which we can optimize subsequent 
    # reverse execution commands.
    register::preCommandAdd synopsys::next { reverse::saveNextArgs}
    register::preCommandAdd synopsys::step { reverse::saveStepArgs }
    register::preCommandAdd synopsys::run  { reverse::saveRunArgs }

    # Commands, which might change the current simulation time
    # or invalidate cached reverse execution values.
    register::preCommandAdd synopsys::checkpoint { reverse::saveCheckpointArgs }
    register::preCommandAdd synopsys::stop { reverse::clearCommandStop }
    register::preCommandAdd synopsys::watch { reverse::clearCommandStop }
    register::preCommandAdd synopsys::continue { reverse::clearCommand }
    register::preCommandAdd synopsys::finish { reverse::clearCommand }
    register::preCommandAdd synopsys::restore { reverse::clearCommand }
    register::preCommandAdd synopsys::start { reverse::clearCommand }
    register::preCommandAdd synopsys::restart { reverse::clearCommand }

    # Commands, which need a checkpoint created before the following run.
    register::postCommandAdd synopsys::force { reverse::needCheckpointAfterForce }
    register::postCommandAdd synopsys::release { reverse::needCheckpointAfterRelease }
    register::postCommandAdd synopsys::constraints { reverse::needCheckpointAfterConstraints }
    register::postCommandAdd synopsys::call { reverse::needCheckpointAfterCall }
    register::postCommandAdd synopsys::step { reverse::needCheckpointAfterStep }

    # Create checkpoint if one of the preceding commands was executed.
    register::preCommandAdd synopsys::next { reverse::createCheckpointIfNeeded }
    register::preCommandAdd synopsys::step { reverse::createCheckpointIfNeeded }
    register::preCommandAdd synopsys::run  { reverse::createCheckpointIfNeeded }
    register::preCommandAdd synopsys::checkpoint  { reverse::createCheckpointBeforeJoin }
}


# Enable/disable reverse debug after config change.
proc reverse::updateConfig {} {
    variable restoreCheckpointGenerate_
    variable oldCheckpointGenerate_
    variable oldUvmErrorCheckpoints_

    if {$config::env(reversedebug)=="on"} {
        installCommandHooks
        run::trackExecutionEvents

        set enabled [synUtils::sendTool -active "_icl_reverseDebug -enable 1"]
        if {!$enabled} {
            set config::env(reversedebug) "off"
            return
        }

        set oldCheckpointGenerate_ [config checkpointgenerate]
        set oldUvmErrorCheckpoints_ [config uvmdebugpoints]

        config uvmdebugpoints on
        config checkpointgenerate 40
        if {[checkpoint::hasCheckpoints]} {
            set restoreCheckpointGenerate_ 1
        } else {
            # Failed to create checkpoint, reverse debug is not possible.
            config checkpointgenerate 0
            config uvmdebugpoints off
            set config::env(reversedebug) "off"
            synUtils::sendTool -active "_icl_reverseDebug -enable 0"
        }
    } else {
        if {$restoreCheckpointGenerate_} {
            config checkpointgenerate $oldCheckpointGenerate_
            set restoreCheckpointGenerate_ 0
            config uvmdebugpoints $oldUvmErrorCheckpoints_
        }
        synUtils::sendTool -active "_icl_reverseDebug -enable 0"

        # Step counter will not be incremented after reverse debug is switched 
        # off, so we need to delete old undo positions.
        reverse::undoRedoImpl "reset"

        # Rewind to virtual checkpoints depends on
        # reverse debug being enabled.
        checkpoint::commandImpl "kill_all_virtual"
    }
}


# Return requested execution info.
proc reverse::getExecutionInfo {arg} {
    set result [synUtils::sendTool -active "_icl_getExecutionInfo $arg"]
    if {$ucliCore::ucTrace} {
        puts "* reverse::getExecutionInfo $arg, result=$result"
    }
    return $result
}


# Turn on/off repeat optimization.
proc reverse::setRepeatOptimization {enable} {
    variable repeatOptimization_
    set repeatOptimization_ $enable
}


# Turn on/off tracing of repeat optimization.
proc reverse::setTraceRepeatOptimization {enable} {
    variable traceRepeatOptimzation_
    set traceRepeatOptimzation_ $enable
}


# Update "convert value change breakpoints to line breakpoints"
# flag in the current simulation process based on convertVcBp_ flag.
proc reverse::updateConvertVcBp {} {
    variable convertInterfaceMemberBreakpoint_
    variable convertClassMemberBreakpoint_
    variable convertDefaultChanged_

    if {$convertDefaultChanged_} {
        synUtils::sendTool -active "_icl_reverseDebug -convert_vc_bp $convertInterfaceMemberBreakpoint_ $convertClassMemberBreakpoint_"
    }
}


# Update ICL log state.
proc reverse::updateIclLog {} {
    variable traceIcl_
    synUtils::sendTool -active "_icl_log $traceIcl_"
}


# Update ICL state in the current simulation process after rewind.
proc reverse::updateIclState {} {
    updateConvertVcBp
    updateIclLog
    if {$config::env(reversedebug)=="on"} {
        synUtils::sendTool -active "_icl_reverseDebug -enable 1"
    }
}


# Convert value change breakpoints to line breakpoints
# based on driver info when possible.
proc reverse::convertVcBp { {interfaceMember 1} {classMember 1}} {
    variable convertInterfaceMemberBreakpoint_
    variable convertClassMemberBreakpoint_
    variable convertDefaultChanged_

    set convertInterfaceMemberBreakpoint_ $interfaceMember
    set convertClassMemberBreakpoint_ $classMember
    set convertDefaultChanged_ 1

    updateConvertVcBp
}


# Undo/Redo implementation. Possible arguments:
# 'undo', 'redo', 'init', 'reset'.
proc reverse::undoRedoImpl {command} {
    # Implemented in C++.
}


# Set/reset "keep future" mode.
# In this mode later checkpoints are not deleted after rewind.
# No files are written during execution in the past.
proc reverse::setKeepFuture {flag} {
    # Implemented in C++.
}


# Implement reverse command execution.
proc reverse::reverseRunBackCommon {command args} {
    # Implemented in C++
}


# Called directly before executing reverse command.
proc reverse::beforeReverseCommand {} {
    variable outputUntilCommandEnd_
    set outputUntilCommandEnd_ 0

    variable executingReverseCommand_
    set executingReverseCommand_ 1

    if { [ ucliCore::cbugActive ] } {
        ucliCore::cbugMode reversible on
    }
}


# Called directly after executing reverse command.
proc reverse::afterReverseCommand {} {
    if { [ ucliCore::cbugActive ] } {
        ucliCore::cbugMode reversible off
    }

    variable executingReverseCommand_
    set executingReverseCommand_ 0
}


# Common code for all reverse commands 
# except "Reverse Step".
proc reverse::runBackCommon {command {args ""}} {
    if {[ucliCore::isNativeUcliMode]} {
        synUtils::ucliMsgReportWarn UCLI-REV-NU "Reverse debug"   
        return ""
    }

    reverse::beforeReverseCommand
    reverseRunBackCommon $command $args
    reverse::afterReverseCommand

    return ""
}


# Reverse continue implementation.
proc reverse::runBack {} {
    runBackCommon "run"
}


# If thread is empty, get an active thread from the simulation.
proc reverse::normalizeThread {thread} {
    if {$thread == ""} {
        # Happens for designs without SVTB when
        # stepping in initial block of a module.
        return [getExecutionInfo -active_thread]
    } else {
        return $thread
    }
}


# Reverse next in the given thread.
proc reverse::nextBackThread {thread} {
    variable activeThread_
    set activeThread_ [normalizeThread $thread]
    runBackCommon "next_thread"
}


# Reverse next implementation.
proc reverse::nextBack {} {
    runBackCommon "next"
}


# Reverse next in macro implementation.
proc reverse::nextBackMacro {} {
    runBackCommon "next_macro"
}


# Reverse finish implementation.
proc reverse::finishBack {args} {
    runBackCommon "finish" $args
}


# Reverse step.
proc reverse::stepBack {} {
    runBackCommon "step"
}


# Reverse step in macro.
proc reverse::stepBackMacro {} {
    runBackCommon "step_macro"
}


# Reverse step in testbench.
proc reverse::stepBackTestbench {} {
    runBackCommon "step_tb"
}

# Reverse step in testbench, but avoid uvm-core code
proc reverse::stepBackUser {} {
    runBackCommon "step_user"
}

# Reverse step in active thread.
proc reverse::stepBackThread {thread} {
    variable activeThread_
    set activeThread_ [normalizeThread $thread]
    runBackCommon "step_thread"
}
