#
#    Copyright (c) 2003 Synopsys...
#
#
#    File:    checkpoint.tcl
#    Summary: Synopsys checkpoint package
#             Routines associated with checkpoint feature for quick save/restore
#             usage:
#                 synopsys::checkpoint [-list] [-add <add description>] [-join <id to join to>]
#             For example:
#                 synopsys::checkpoint -list
#                 synopsys::checkpoint -add "Saving design @ time t to test..."
#                 synopsys::checkpoint -join 1
#
#    Author:  Kaushal Kishore

package require Tcl 8.3

package provide checkpoint 1.0

;#
;#  Extend the 'synopsys' package to support 'checkpoint'
;#
namespace eval synopsys {

    proc checkpoint { args } {
        # Check whether the command is even valid to run at this stage.
        # To keep DVE happy
        if { [ucliCore::isSimRunning] == 0 } { return }

        # check for CBug removed: it works now also with checkpoints and reverse

        set gui_mode 0
        if { [ucliGUI::guiActive] } { set gui_mode 1 }

        if { [synUtils::matches "on" [config::getEntry ckptfsdbcheck]] && [ucliCore::isFsdbPresentInDesign] } {
            return -code error [synUtils::ucliMsgReport UCLI-CHECKPOINT-FSDB]
        }

        if [synUtils::matches "-help" $args] {
            return [help synopsys::checkpoint]
        }

        if [ucliCore::isNativeUcliMode] {
            return -code error [synUtils::ucliMsgReport UCLI-132]
        }
        register::preExists "synopsys::checkpoint" [list $args]

        eval checkpoint::_parseOptions $args
        set iclRtn [ checkpoint::_issueICL ]

        catch {register::postExists "synopsys::checkpoint" $iclRtn [list $args]}

        # format output
        set result [ checkpoint::_formatOutput $iclRtn ]

        return $result
    }
}  ;# end of namespace


;# -----------------------------------------------------------
;#  Checkpoint namespace
;# -----------------------------------------------------------

namespace eval checkpoint {
    variable Var          ;# array containing args from cmd line
    variable _ICL         ;# store ICL with command options
    variable _gvar        ;# Scratch Var to dump global variable in session file

    # Fill ICL supported  -- match cmd options with ICL
    array set _ICL { \
                list     _icl_checkpoint \
                add      _icl_checkpoint \
                kill     _icl_checkpoint \
                join     _icl_checkpoint \
                save     _icl_checkpoint \
                restore  _icl_checkpoint \
            }

    # debug variables
    variable _chkptTrace    0
    variable currentCheckpointId_ 0 ;# Id of last joined or added checkpoint.
    variable _checkpointDbChanged 0 ;# trace var for DVE, to be written whenever checkpoint db is changed
    variable _rewindOccurred 0      ;# trace var for DVE, to be written after each rewind but before session reload
    variable _rewindFinished      0 ;# trace var for DVE, to be written in rewind immediately after VPD truncation but before even the checkpoint command returns
    variable checkpointsWithDump_ {} ;# List of checkpoints where VPD dumping is already active.
    variable _ignoreDumpCmd 0

    variable _cbugStatus            ;# Array contating the cbug status post chkpt add

    variable anyCheckpointCreated_ 0
    variable _killAsJoin 0

    variable userCheckpoints_ {}  ;# List of user created checkpoints.
    variable maxCheckpointsPerBreakpoint 1  ;# maximum number of checkpoints per breakpoint
    variable maxUvmCheckpointsPerBreakpoint 5 ;# maximum number of UVM error/fatal checkpoints per breakpoint

    # After checkpoint rewind keep the checkpoints in the simulation future.
    variable keepFuture_ 0

    # Set to 1 when synopsys::checkpoint is called to recreate checkpoint after rewind.
    variable recreatingCheckpoint_ 0

    # Need to add stop checkpoint at the current execution step.
    variable needInitStopCheckpoints_ 0

    # Set to 1 when run/next/step/rewind commands should be added to undo/redo stack.
    variable enableUndo_ 1

    # Set to 1 when in the middle of executing checkpoint rewind command.
    variable executingRewind_ 0

    # The file name which was used to create checkpoint shared memory.
    variable sharedMemoryFile_ ""

    register::preCommandAdd synopsys::next { checkpoint::initStopCheckpoints }
    register::preCommandAdd synopsys::step { checkpoint::initStopCheckpoints }
    register::preCommandAdd synopsys::run  { checkpoint::initStopCheckpoints }
}


;# -----------------------------------------------------------
;#  Checkpoint initialization routines
;# -----------------------------------------------------------
proc checkpoint::_init { } { }


namespace eval checkpoint { _init }   ;# force initial settings


# -----------------------------------------------------------
#  Checkpoint procedures
# -----------------------------------------------------------


# Notify DVE that ICL rewind command have been just finished.
proc checkpoint::notifyRewindOccured {} {
    variable _rewindOccurred
    incr _rewindOccurred
}


# Notify DVE that rewind command is done.
proc checkpoint::notifyRewindFinished {} {
    variable _rewindFinished
    incr _rewindFinished
}


# Notify DVE that the list of checkpoints has been changed.
proc checkpoint::notifyCheckpointListChanged {} {
    variable _checkpointDbChanged
    incr _checkpointDbChanged
}


# Set id of last added or joined checkpoint.
proc checkpoint::setCurrentCheckpoint {id} {
    variable currentCheckpointId_
    set currentCheckpointId_ $id
}


# Return 1 if there were checkpoints created since the start of the simulation.
proc checkpoint::anyCheckpointCreated {} {
    variable anyCheckpointCreated_
    return $anyCheckpointCreated_
}


# Cleanup checkpoint shared memory file.
proc checkpoint::cleanupByExit {} {
    variable sharedMemoryFile_
    catch {file delete $sharedMemoryFile_}
}


# Return 1 if there are currently active (not killed) checkpoints.
proc checkpoint::hasCheckpoints {} {
    if { [ucliCore::isNativeUcliMode] == 1 } {
        return 0;
    }
    set first [synUtils::sendTool -active "_icl_checkpoint -get_first"]
    if {$first > 0} {
        return 1
    } else {
        return 0
    }
}


# Return 1 when in the middle of executing checkpoint rewind command.
proc checkpoint::executingRewind {} {
    variable executingRewind_
    return $executingRewind_
}


proc checkpoint::simFinished {} {
    if { [checkpoint::anyCheckpointCreated] } {
        checkpoint::notifyCheckpointListChanged
    }
}


# Return 1 when simulation execution is in past in "keep future" mode.
proc checkpoint::executionInPast {} {
    variable keepFuture_
    if {!$keepFuture_} {
        return 0
    }

    set inPast [synUtils::sendTool -active "_icl_checkpoint -in_past"]
    return $inPast
}


# Rewind to active point checkpoint.
proc checkpoint::joinActivePoint {} {
    set activePoint [synUtils::sendTool -active "_icl_checkpoint -get_active_point"]
    if {$activePoint==0} {
        return
    }

    checkpoint -join $activePoint
}


# Check if "active point" is reached in "keep future" mode.
# If so, rewind to "active point" checkpoint to switch to
# normal mode.
proc checkpoint::checkJoinActivePoint {} {
    # To be overwritten in C++.
}


# If reached active point checkpoint, return its id.
# Otherwise return 0.
proc checkpoint::reachedActivePoint {checkTime} {
    variable keepFuture_
    if {!$keepFuture_} {
        return 0
    }

    set activePoint [synUtils::sendTool -active "_icl_checkpoint -reached_active_point"]

    if {$checkTime && $activePoint > 0} {
        set activePointTime [checkpoint::getCheckpointTime $activePoint]
        if {$synopsys::env(time) < $activePointTime} {
            return 0
        }
    }

    return $activePoint
}


# Check if "active point" is reached in "keep future" mode.
# If so, delete "active point" checkpoint (before the following simulation run).
proc checkpoint::checkDeleteActivePoint {} {
    if {[reverse::executingReverseCommand]} {
        return
    }

    set inPast [executionInPast]
    if {$inPast} {
        # Still need active point when in past.
        return
    }

    set activePoint [checkpoint::reachedActivePoint 0]
    if {$activePoint==0} {
        return
    }

    checkpoint -kill $activePoint
}


# Check if need to join to force checkpoint at the current step.
# Return 1 if rewind is really happened.
proc checkpoint::checkJoinToForceCheckpoint {} {
    variable currentCheckpointId_
    if {[checkpoint::executionInPast]} {
        set startStep [reverse::getStepCounter]
        set beforeStep [expr $startStep-1]
        set forceId [checkpoint::getLastForce $beforeStep $startStep]
        if {$forceId > 0 && $forceId!=$currentCheckpointId_} {
            # Join to force at the current step.
            checkpoint::enableUndo 0
            checkpoint -join $forceId
            checkpoint::enableUndo 1
            return 1
        }
    }
    return 0
}


# Check if rewind to last force needs to be done after next or step
# command with following execution to the current step.
proc checkpoint::checkRerunFromForce {startStep} {
    if {$startStep==0} {
        return
    }

    if {[checkpoint::executionInPast]} {
        set endStep [reverse::getStepCounter]
        set forceId [checkpoint::getLastForce $startStep $endStep]
        if {$forceId > 0} {
            checkpoint::enableUndo 0
            checkpoint -join $forceId
            set stepAfterRewind [reverse::getStepCounter]
            if {$stepAfterRewind < $endStep} {
                reverse::runToStep $endStep 1
            }
            checkpoint::enableUndo 1
        }
    }
}


# Clear user checkpoint list.
proc checkpoint::clearUserCheckpoints {} {
    variable userCheckpoints_
    set userCheckpoints_ {}
}


# Clear all info about checkpoints in UCLI.
proc checkpoint::resetCheckpointIdx {} {
    checkpoint::setCurrentCheckpoint 0

    variable anyCheckpointCreated_
    set anyCheckpointCreated_ 0

    commandImpl "reset"
    clearUserCheckpoints
}


# Close VPD before join to the given checkpoint if 
# VPD was not opened yet at that time.
proc checkpoint::closeLaterDumpFiles {joinId} {
    if {[reverse::executingReverseCommand]} {
        # Auto-checkpoints are not present in checkpointsWithDump_ list.
        return
    }

    variable checkpointsWithDump_
    variable _ignoreDumpCmd
    if { [lsearch $checkpointsWithDump_ $joinId] == -1 } {
        set _ignoreDumpCmd 1
        set vpdFileExists [ dump::vpdFileExists]
        if  { $vpdFileExists != 0 }  {
            set retVal [catch {dump -close} res ]
        }
        set _ignoreDumpCmd 0
    }
}

proc checkpoint::traceAdd { args } {
    if [ucliCore::cbugActivePoint] {
        return
    }
    set retVal [checkpoint -add "Autocheckpoint"]
}


# Called directly before checkpoint is re-created.
# Verdi overwrites this proc to call sps_interactive.
# This is needed in 'Save in UCLI/Restore in Verdi' flow.
# for better reverse execution performance (see Star 9001137587).
proc checkpoint::beforeRecreate {} {
}


# Re-create checkpoint to which the most recent rewind 
# have been done. This is needed since the checkpoint disappears after rewind
# but we want to keep it.
proc checkpoint::recreateCheckpointAfterRewind { } {
    variable recreatingCheckpoint_

    checkpoint::beforeRecreate
    set recreatingCheckpoint_ 1
    set ret1 [ checkpoint -add "__VCS_RECREATE_CHECKPOINT__"]
    if { $ret1 == 0 } {
        synUtils::ucliMsgReport UCLI-CHECKPOINT-INTERNAL Recreate "Failed to recreate last joined checkpoint"
    }
    set recreatingCheckpoint_ 0
}


proc checkpoint::traceJoin { args } {
    if [ucliCore::cbugActivePoint] {
        return
    }
    set retVal [checkpoint -join $args]
}


# Return 1 if the next argument is a value and not a switch
# (i.e. doesn't start with '-').
proc checkpoint::hasNextValue {args index} {
    set nextArg [lindex $args [expr $index+1]] 
    set first [string index $nextArg 0]
    return [expr [string equal $first "-"] != 1]
}


;#
;#  Parse the arguments to 'synopsys::checkpoint'
;#  Store the information in the 'Var' array
;#
proc checkpoint::_parseOptions { args } {
    variable Var

    array unset Var
    set type ""

    set argCount [ llength $args ]

    for { set idx 0 } {$idx < $argCount} { incr idx } {
        set flag [lindex $args $idx]
        switch -glob -- $flag {
            -l* {
                if { ![synUtils::matches "-list" $flag]} {
                    set type List;
                    break
                }
                set Var(List) 1
                set Var(all) ""
            }
            -tclList* {
                ;# internal-use-only: return list of checkpoints as a TCL list (used by DVE/Verdi)
                if { ![synUtils::matches "-tclList" $flag]} {
                    set type List;
                    break
                }
                set Var(List) 1
                set Var(TclList) 1 ;
                set Var(all) ""
            }
            ;# internal-use-only: used for reverse debug
            -automatic {
                set Var(Automatic) 1
            }
            ;# internal-use-only: used for reverse debug
            -automatic_time {
                set Var(Automatic) 1
                set Var(AutomaticTime) 1
            }
            ;# internal-use-only: used for reverse debug
            -automatic_force {
                set Var(AutomaticForce) 1
            }
            -debug_point {
                set Var(DebugPoint) 1
            }
            -virtual {
                set Var(Virtual) 1
            }
            -session {
                set Var(Session) ""
                if {[hasNextValue $args $idx]} {
                    incr idx; set Var(Session) [lindex $args $idx]
                }
            }
            -save_add {
                set Var(SaveAdd) ""
                if {[hasNextValue $args $idx]} {
                    incr idx; set Var(SaveAdd) [lindex $args $idx]
                }
            }
            -save {
                set Var(Save) ""
            }
            -max_size {
                set Var(MaxSize) ""
                if {[hasNextValue $args $idx]} {
                    incr idx; set Var(MaxSize) [lindex $args $idx]
                }
            }
            -memory {
                set Var(Memory) ""
            }
            -restore {
                set Var(Restore) ""
            }
            -ad* {
                if { ![synUtils::matches "-add" $flag]} {
                    set type Add;
                    break
                }

                set Var(Add) ""
                if {[hasNextValue $args $idx]} {
                    incr idx; set Var(Add) [lindex $args $idx]
                }
            }
            -al* {
                if { ![synUtils::matches "-all" $flag]} {
                    ;# internal use only
                    set type List
                    break;
                }
                set Var(all) "-all";
            }
            -j* {
                if { ![synUtils::matches "-join" $flag]} {
                    set type Join;
                    break
                }
                incr idx; set Var(Join) [lindex $args $idx]
            }
            -r* {
                if { ![synUtils::matches "-rewind" $flag]} {
                    ;# deprecated.  Same as -join
                    set type Join;
                    break
                }
                incr idx; set Var(Join) [lindex $args $idx]
            }
            -ki* {
                if { ![synUtils::matches "-kill" $flag]} {
                    set type Kill;
                    break
                }
                incr idx; set Var(Kill) [lindex $args $idx]
            }
            -ke* {
                if { ![synUtils::matches "-keep" $flag]} {
                    # Obsolete: -keep is default now.
                    set type Join;
                    break
                }
            }
            -d* {
                if { ![synUtils::matches "-discard" $flag]} {
                    # Obsolete: -discard is not supported anymore.
                    set type Join;
                    break
                }
            }
            ;# internal-use-only: used for reverse debug
            -q* {
                if { ![synUtils::matches "-quiet" $flag]} {
                    set type Join;
                    break
                }
                set Var(Quiet) 1
            }
            -* {
                set type Info; break
            }
            default {
                set type Info; break
            }
        }
    }

    if { $argCount == 0 } {
        set Var(List) 1 ;
        set Var(all) "";
        return ;
    }

    # test for errors
    if [ string length $type] {
        return -code error [synUtils::ucliMsgReport UCLI-003 $flag checkpoint]
    }

    return
}

proc checkpoint::_dumpGlobals {fileId} {
    variable _gvar
    set lvar [info globals]

    foreach _dmpGlbVar $lvar {
        global $_dmpGlbVar
        # Ignore dumping these special gloabal
        if { [string match "errorInfo" $_dmpGlbVar] == 1 || \
                    [string match "synopsys_root" $_dmpGlbVar] == 1 || \
                    [string match "synopsys_program_name" $_dmpGlbVar] == 1 || \
                    [string match "sh_*" $_dmpGlbVar] == 1 || \
                    [string match "tcl_prompt*" $_dmpGlbVar] == 1 || \
                    [string match "__Add_xxxAR*" $_dmpGlbVar] == 1 || \
                    [string match "tcl_*" $_dmpGlbVar] == 1 || \
                    [string match "PS1*" $_dmpGlbVar] == 1 || \
                [string match "auto_index" $_dmpGlbVar] == 1} { continue }

        if {[array exists $_dmpGlbVar]} {
            foreach elem [array names $_dmpGlbVar] {
                set value0 ${_dmpGlbVar}($elem)
                if {[regexp {\s+} $value0]} { continue }
                set _cmd "set value1 \$${_dmpGlbVar}\(\$elem\)"
                if {[catch {eval $_cmd}]} { continue }
                set _gvar $value1
                if { [string match {*\\*} $value1] == 1} {
                    set newVal [join [split $value1 '\\'] "\\\\"]
                    set _gvar $newVal
                    set value1 $_gvar
                }
                if { [string match {*\$*} $value1] == 1} {
                    set newVal [join [split $value1 '\$'] "\\$"]
                    set _gvar $newVal
                    set value1 $_gvar
                }
                if { [string match {*\"*} $value1] } {
                    set newVal [join [split $value1 '\"'] "\\\""]
                    set _gvar $newVal
                    set value1 $_gvar
                }
                if { [string match {*\[*} $value1] } {
                    set newVal [join [split $value1 '\['] "\\\["]
                    set _gvar $newVal
                    set value1 $_gvar
                }
                if { [string match {*\]*} $value1] } {
                    set newVal [join [split $value1 '\]'] "\\\]"]
                    set _gvar $newVal
                    set value1 $_gvar
                }
                if { $_gvar != "" } {
                    puts $fileId "set ::${_dmpGlbVar}($elem) \"$_gvar\""
                }
            }
        } else {
            set value0 $_dmpGlbVar
            if {[regexp {\s+} $value0]} { continue }

            set value1 [set $_dmpGlbVar]
            set _gvar $value1
            if { [string match {*\\*} $value1] == 1} {
                set newVal [join [split $value1 '\\'] "\\\\"]
                set _gvar $newVal
                set value1 $_gvar
            }
            if { [string match {*\$*} $value1] == 1} {
                set newVal [join [split $value1 '\$'] "\\$"]
                set _gvar $newVal
                set value1 $_gvar
            }
            if { [string match {*\"*} $value1] } {
                set newVal [join [split $value1 '\"'] "\\\""]
                set _gvar $newVal
                set value1 $_gvar
            }
            if { [string match {*\[*} $value1] } {
                set newVal [join [split $value1 '\['] "\\\["]
                set _gvar $newVal
                set value1 $_gvar
            }
            if { [string match {*\]*} $value1] } {
                set newVal [join [split $value1 '\]'] "\\\]"]
                set _gvar $newVal
                set value1 $_gvar
            }
            if { $_gvar != "" } { puts $fileId "set ::$_dmpGlbVar \"$_gvar\"" }
        }
    }
}


# Hide the given checkpoint.
proc checkpoint::hideCheckpoint { id } {
    if { [catch { synUtils::sendTool _icl_checkpoint -hide $id } iclRtn] } {
        synUtils::ucliMsgReport UCLI-CHECKPOINT-INTERNAL Hide {$iclRtn}
    }

    checkpoint::notifyCheckpointListChanged
}


# Return 1 if the given checkpoint exists.
proc checkpoint::checkpointExists { id } {
    set iclRtn 0
    if { [catch { synUtils::sendTool _icl_checkpoint -exists $id } iclRtn] } {
        synUtils::ucliMsgReport UCLI-CHECKPOINT-INTERNAL Exists {$iclRtn}
    }
    return $iclRtn
}


# Update list of checkpoints after join to checkpoint with the given id.
# Return updated list.
proc checkpoint::updateListAfterJoin {checkpointList id} {
    if {$id==0} {
        # Rewind to the most recent checkpoint.
        return $checkpointList
    }

    variable keepFuture_
    if {$keepFuture_} {
        # No checkpoints are deleted in this case.
        return $checkpointList
    }

    set oldCheckpointList $checkpointList
    set checkpointList {}
    foreach item $oldCheckpointList {
        if {[checkpointExists $item]} {
            lappend checkpointList $item
        }
    }

    if {[lsearch $oldCheckpointList $id] >= 0} {
        # The checkpoint '$id' will be recreated 
        # immediately after join. So, put it back.
        lappend checkpointList $id
    }

    return $checkpointList
}


# Update stop checkpoint list after checkpoint join (rewind).
proc checkpoint::updateCheckpointsAfterJoin { id } {
    variable userCheckpoints_
    set userCheckpoints_ [updateListAfterJoin $userCheckpoints_ $id]
}


# Delete the given item from the list.
# Return the resulting list.
proc checkpoint::deleteItem {sourceList item} {
    set index [lsearch -exact $sourceList $item]
    if {$index>=0} {
        return [lreplace $sourceList $index $index]
    } else {
        return $sourceList
    }
}


# Update user and stop checkpoint list after checkpoint kill (delete).
proc checkpoint::updateCheckpointsAfterKill { id } {
    variable userCheckpoints_
    set userCheckpoints_ [deleteItem $userCheckpoints_ $id]
}


# Update list of user checkpoints.
# Delete older checkpoints depending on 'config checkpointdepth' setting.
proc checkpoint::updateUserCheckpoints {id} {
    variable userCheckpoints_

    if {$id==1} {
        # This is a top-most checkpoint and
        # can't be killed. Don't add it to the list.
        return
    }

    variable recreatingCheckpoint_
    if {$recreatingCheckpoint_ == 1 } {
        # UCLI recreates a checkpoint after join.
        # We should already have $id as a last item in the list.
        return
    }

    lappend userCheckpoints_ $id
    set max [synopsys::config checkpointdepth]
    if {[llength $userCheckpoints_] > $max} {
        set oldest [lindex $userCheckpoints_ 0]
        set userCheckpoints_ [lrange $userCheckpoints_ 1 end]
        if {$ucliCore::ucTrace} {
            puts "updateUserCheckpoints: list is '$userCheckpoints_', killing $oldest"
        }
        checkpoint -kill $oldest
    }
}


# Flush VPD file if dumping is active.
proc checkpoint::flushVpd {} {
    set vpdFileName [synEnv::getValue vpdFilename]
    set vpdFile [synEnv::getValue vpdFile]
    set vcdFileName [synEnv::getValue vcdFilename]
    if { [string equal $vpdFileName ""] && [string equal $vpdFile ""] && [string equal $vcdFileName ""] } {
        ;#
    } else {
        catch {dump -flush} 
    }
}


# Detach CBug if it is active.
proc checkpoint::detachCbug {} {
    set cbugActive [ucliCore::cbugActive]
    if {$cbugActive} {
        synopsys::cbug -detach
    }
}


# Specify factor for session save (default is 5).
# The bigger the factor the less checkpoints are saved. 
# All checkpoints are saved when factor is 0.
# User checkpoints (non-virtual) are never saved when factor is bigger than 0.
proc checkpoint::sessionSaveFactor {factor} {
    synUtils::sendTool -active "_icl_checkpoint -session_save_factor $factor"
}


# Save checkpoint session.
proc checkpoint::saveSession {} {
    variable Var
    set session "$Var(Session)"

    set saveId ""
    if { [info exists Var(SaveAdd)] } {
        set saveId "$Var(SaveAdd)"
        if {$saveId==""} {
            return -code error [synUtils::ucliMsgReport "UCLI-079" "-save_add" "checkpoint"]
        }
    }

    set maxSize ""
    if { [info exists Var(MaxSize)] } {
        set maxSize "$Var(MaxSize)"
        if {$maxSize==""} {
            return -code error [synUtils::ucliMsgReport "UCLI-079" "-max_size" "checkpoint"]
        }

        if {[string is double $maxSize]==0} {
            return -code error [synUtils::ucliMsgReport "UCLI-001" \
                    "-max_size" $maxSize "an integer or real number" "checkpoint"]
        }
    }

    commandImpl "save" $session $saveId $maxSize
}


# Restore checkpoint session.
proc checkpoint::restoreSession {} {
    variable Var
    set session $Var(Session)

    # This is needed in case ICL input fd number by restore doesn't match
    # the one by save. This happens when session save is 
    # done after restart, see:
    # unit_UCLI/reverse_debug/session_save_restore/restart_before_save.vgt
    # Also this happens when running session save/restore under EMAN.
    synUtils::sendTool _icl_checkpoint -stdin $ucliCore::tool(_in)
    commandImpl "restore" $session
}


# Implement checkpoint save and restore functionality.
# Return result of the corresponding ICL command.
proc checkpoint::saveRestore {} {
    variable Var

    # Check invalid flag combinations.
    if { [info exists Var(Save)] && [info exists Var(Restore)] } {
        return -code error [synUtils::ucliMsgReport UCLI-004 "-save" "-restore" "checkpoint"]
    }
    if { [info exists Var(Save)] && [info exists Var(SaveAdd)] } {
        return -code error [synUtils::ucliMsgReport UCLI-004 "-save" "-save_add" "checkpoint"]
    }
    if { [info exists Var(Restore)] && [info exists Var(SaveAdd)] } {
        return -code error [synUtils::ucliMsgReport UCLI-004 "-restore" "-save_add" "checkpoint"]
    }

    if { ![info exists Var(Session)] } { 
        set flag "-save"
        if { [info exists Var(Restore)] } {
            set flag "-restore"
        } elseif { [info exists Var(SaveAdd)] } {
            set flag "-save_add"
        }

        # Incomplete flag combination.
        return -code error [synUtils::ucliMsgReport "UCLI-005" $flag "-session" "checkpoint"]
    }

    set session $Var(Session)
    if {$session==""} {
        return -code error [synUtils::ucliMsgReport "UCLI-079" "-session" "checkpoint"]
    }

    if { $synUtils::ucliSlaveMode } {
        return -code error [synUtils::ucliMsgReport UCLI-UNSUPP-CMD-SLAVE-MODE "checkpoint -save/-restore" ]
    }

    checkpoint::flushVpd
    checkpoint::detachCbug 

    if { [info exists Var(Restore)] } {
        checkpoint::restoreSession
    } else {
        checkpoint::saveSession
    }

    array unset Var
    return ""
}


# Add the given checkpoint id to the list of checkpoints with dump.
proc checkpoint::updateCheckpointsWithDump {id} {
    variable recreatingCheckpoint_
    variable checkpointsWithDump_

    set vpdFileExists [ dump::vpdFileExists]
    if  {$vpdFileExists != 0 && $recreatingCheckpoint_ == 0} {
        lappend checkpointsWithDump_ $id
    }
}


# Implement adding new checkpoint. Return id of newly added
# checkpoint or an error message if failed to do this.
proc checkpoint::addCheckpoint {} {
    variable Var
    variable sharedMemoryFile_

    set automatic [info exists Var(Automatic)]
    set automaticTime [info exists Var(AutomaticTime)]
    set automaticForce [info exists Var(AutomaticForce)]
    set debugPoint [info exists Var(DebugPoint)]

    set kind "user"
    if {$automaticTime == 1} {
        set kind "automatic_time"
    } elseif {$automaticForce == 1} {
        set kind "automatic_force"
    } elseif {$automatic == 1} {
        set kind "automatic"
    } elseif {$debugPoint == 1} {
        set kind "debug_point"
    }

    set description $Var(Add)

    set forceVirtual 0
    if {[info exists Var(Virtual)]} {
        set forceVirtual 1
    }

    set result [commandImpl "add" $kind $description $forceVirtual]
    if {$sharedMemoryFile_ == ""} {
        set sharedMemoryFile_ [synUtils::sendTool _icl_checkpoint -shared_memory_file]
    }

    array unset Var
    set Var(Add) 1

    return $result
}


# Kill checkpoint with the given id. Return the result
# of the corresponding ICL command.
proc checkpoint::killCheckpoint {checkpointId} {
    variable Var

    array unset Var
    set Var(Kill) $checkpointId

    set iclRtn [commandImpl "kill" $checkpointId]

    array unset Var
    set Var(Kill) 1
    return $iclRtn
}


# Send checkpoint join ICL command.
# Return the result of this command.
proc checkpoint::sendIclJoin {joinArg} {
    set prev_simv_stdin $ucliCore::subjob
    set iclRtn [ synUtils::sendTool _icl_checkpoint -join $joinArg]
    if { $prev_simv_stdin != $ucliCore::subjob && $iclRtn == "" && \
                $synUtils::Code(tool) == ""} {
        # This response is the extra ICL response for changing FIFO
        # Need to wait for another ICL response which is the real result
        set ucliCore::tool(blocking) 1
        ucliCore::vwait ucliCore::tool(blocking)
        if { [info exists ucliCore::tool(response)] } {
            set iclRtn [synUtils::createUniqueRtn $ucliCore::tool(response)]
        }
    }
    return $iclRtn
}


# Update 'env' after checkpoint command.
proc checkpoint::updateEnv {} {
    set disableActiveValueResponse [expr !($config::FollowActiveScope == 1) ]
    synUtils::sendTool2 _icl_env $disableActiveValueResponse
}


# Checkpoint command implementation.
proc checkpoint::commandImpl {command {arg1 ""} {arg2 ""}} {
    # Implemented in C++, see vgcommon/ucli_impl/checkpoint.cc,
    # function checkpointCommandImpl().
}


# Implement 'checkpoint -join' command using arguments saved in Var array.
proc checkpoint::joinCheckpoint {} {
    variable Var
    variable executingRewind_

    # $Var(Join) might be empty here, which means "join to the most recent checkpoint".
    set joinArg $Var(Join)

    set quiet 0
    if { [info exists Var(Quiet) ] } {
        set quiet $Var(Quiet)
    }

    array unset Var
    set Var(Join) $joinArg

    set executingRewind_ 1
    set iclRtn [commandImpl "join" $joinArg $quiet]
    set executingRewind_ 0

    array unset Var
    set Var(Join) 1

    ucliCore::simvSetUcliPid
    if $run::runkeep_index { run::runkeep_restore [run::runkeep_save] }
    return $iclRtn
}


# List all existing checkpoints with some additional info about them.
proc checkpoint::listCheckpoints {} {
    variable Var

    set all 0 
    if {$Var(all)=="-all"} {
        set all 1
    }

    set tclList 0
    if { [info exists Var(TclList) ] } {
        set tclList 1
    }

    set result [commandImpl "list" $tclList $all]
    array unset Var
    return $result
}


# Issue the correct ICL command given the arguments specified
# in Var() array.
proc checkpoint::_issueICL { } {
    variable Var

    set result ""
    set needUpdateEnv 0

    if { [ info exists Var(List) ] } {
        set result [checkpoint::listCheckpoints]
    } elseif { [info exists Var(Memory) ] } {
        set result [synUtils::sendTool -active "_icl_checkpoint -memory"]
    } elseif { [info exists Var(Save)] || [info exists Var(SaveAdd)] || [info exists Var(Restore)] } {
        set result [checkpoint::saveRestore]
        set needUpdateEnv 1
    } elseif { [info exists Var(Session) ] } {
        # '-session' without '-save', '-save_add' or '-restore'.
        return -code error [synUtils::ucliMsgReport UCLI-INVALID-SESSION]
    } elseif { [info exists Var(Add) ] } {
        set result [checkpoint::addCheckpoint]
        set needUpdateEnv 1
    } elseif { [info exists Var(Kill) ] } {
        set result [checkpoint::killCheckpoint $Var(Kill)]
    } else {
        set result [checkpoint::joinCheckpoint]
    }

    if {$needUpdateEnv} {
        checkpoint::updateEnv
    }

    return $result
}


;#
;#  Format the output
;#
proc checkpoint::_formatOutput { iclRtn } {
    set reAttachCbug 0
    set newWatchList {}

    if { [info exists Var(List) ] } {
        append rtn "List of checkpoints Created : \n$iclRtn"
    } elseif { [info exists Var(Add) ] } {
        append rtn "Added checkpoint : \n\$iclRtn"
        if { [ info exists _cbugStatus($iclRtn) ] } {
            set reAttachCbug 1
            set newWatchList $_cbugStatus($iclRtn)
        }
    }  else {
        append rtn "Joined Checkpoint : $iclRtn"
        if { [ info exists _cbugStatus($iclRtn) ] } {
            set reAttachCbug 1
            set newWatchList $_cbugStatus($iclRtn)
        }
    }

    if { $reAttachCbug } {
        synopsys::cbug
        watch::clearWatchList
        foreach item $newWatchList {
            set watchItem [lrange $item 1 end]
            set watchBP "synopsys::watch $watchItem"
            catch { eval $watchBP }
        }
    }
    return $iclRtn
}


# Use this for debugging.
proc checkpoint::debugCheckpointList { location } {
    puts "********** $location"
    puts [checkpoint -list]
    puts "********************"
}


# Called when 'config stopcheckpoints' changed from 0.
proc checkpoint::enabledStopCheckpoints {} {
    variable needInitStopCheckpoints_
    set needInitStopCheckpoints_ 1
    run::trackExecutionEvents
}


# Init stop checkpoints functionality if needed.
proc checkpoint::initStopCheckpoints {args} {
    variable needInitStopCheckpoints_
    if {$needInitStopCheckpoints_} {
        reverse::undoRedoImpl "init"
    }
    set needInitStopCheckpoints_ 0
}


# Undo last simulation run or rewind command.
proc checkpoint::undo {} {
    reverse::undoRedoImpl "undo"
    return ""
}


# Redo last simulation run or rewind command.
proc checkpoint::redo {} {
    reverse::undoRedoImpl "redo"
    return ""
}


# Specify if the following run/next/step/rewind commands should be added to undo/redo stack.
proc checkpoint::enableUndo {flag} {
    variable enableUndo_
    set enableUndo_ $flag
}


# Get the id of the next "force" checkpoint.
# Return 0 if there is none.
proc checkpoint::getForceCheckpoint {} {
    return [synUtils::sendTool -active "_icl_checkpoint -get_force"]
}


# Get the id of the last "force" checkpoint in the range.
# Range excludes startStep, but includes endStep.
# Return 0 if there is none.
proc checkpoint::getLastForce {startStep endStep} {
    return [synUtils::sendTool -active "_icl_checkpoint -get_last_force $startStep $endStep"]
}


# Get step counter for the given checkpoint.
proc checkpoint::getCheckpointStep {id} {
    return [synUtils::sendTool -active "_icl_checkpoint -get_step $id"]
}


# Get simulation time when the given checkpoint was created.
proc checkpoint::getCheckpointTime {id} {
    return [synUtils::sendTool -active "_icl_checkpoint -get_time $id"]
}


;#-------------------------------------------------------------------
;#  Man/help for 'checkpoint'
;#-------------------------------------------------------------------

helpdoc set {synopsys::checkpoint} {
    brief    [checkpoint::_manCheckpointText]
    usage    [checkpoint::_manCheckpointUsage]
    examples [checkpoint::_manCheckpointExamples]
    options  { subst }
}

;#  Callable from outside
;#  usage: checkpoint::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
;#       'full' gives long  description
proc checkpoint::help { {type text} } {
    set msg ""

    switch -glob -- $type {
        text { append msg [_manCheckpointText ] }
        info { append msg [_manCheckpointInfo ] }
        full { append msg [_manCheckpointFull ] }
        examples { append msg [_manCheckpointExamples ] }
        default { append msg [_manCheckpointInfo] }
    }
    return $msg
}


proc checkpoint::_manCheckpointText { } {
    return "Simulation checkpoint handling commands."
}

;#
;#  Return the valid options for the command '-info'
;#
proc checkpoint::_manCheckpointInfo { } {
    set msg "[_manCheckpointText]\n"
    append msg "usage: \n"
    append msg "[_manCheckpointUsage]\n"
    return [string trim $msg]
}

proc checkpoint::_manCheckpointUsage { } {
    append msg "    checkpoint -add <description> \[-debug_point\] \[-virtual\]\n"
    append msg "        Create a new checkpoint with the given description.\n"
    append msg "        Returns a checkpoint id.\n\n"
    append msg "    checkpoint -join <checkpoint id>\n"
    append msg "        Rewind to the given checkpoint.\n\n"
    append msg "    checkpoint -kill <checkpoint id>\n"
    append msg "        Delete the given checkpoint.\n\n"
    append msg "    checkpoint -list\n"
    append msg "        List all checkpoints.\n\n"
    append msg "    checkpoint -memory\n"
    append msg "        Show memory usage for all checkpoints.\n\n"
    append msg "    checkpoint -session <name> (-save | -save_add <checkpoint id>)\n"
    append msg "               \[-max_size <GB>\]\n"
    append msg "        Save checkpoints to the disk.\n"
    append msg "        Limit disk space size if '-max_size' is specified (real number, in GB).\n\n"
    append msg "    checkpoint -session <name> -restore\n"
    append msg "        Restore checkpoints from the disk.\n"
    append msg [_manCheckpointFormat]
    return $msg
}

;#
;#  Full help for checkpoint (help -full checkpoint)
;#
proc checkpoint::_manCheckpointFull {} {
    set msg "[_manCheckpointInfo]\n"
    append msg "\nExamples:\n"
    append msg "[_manCheckpointExamples]"
    return $msg
}

;#
;#  Man for 'checkpoint -list'
;#
proc checkpoint::_manCheckpointFormat {} {
    variable _ICL

    if { ! [synUtils::checkSupported format _ICL] } { return }
    set msg "    checkpoint \[-list | -add <desc> | -save <filename> | -restore <filename> | -join <checkpoint id> | -kill <checkpoint id>\] \n"
    append msg "        which results in nicely readable output format\n"
    return $msg
}


;#
;#  checkpoint examples
;#
proc checkpoint::_manCheckpointExamples {} {
    variable _ICL

    set prompt [help::getPrompt]

    append msg "$prompt" "checkpoint -list sample\n"
    append msg "x\n"
    append msg "$prompt" "checkpoint -add \"Save design at time 10 to test...\"\n"
    append msg "$prompt" "Added checkpoint id to database\n"
    append msg "$prompt" "checkpoint -join 10\n"
    append msg "$prompt" "Joined back to checkpoint 10\n"
    append msg "$prompt" "checkpoint -kill 10 \n"
    append msg "$prompt" "Killed checkpoint id\n"

    # check if '-pretty' supported
    if { [synUtils::checkSupported format _ICL] } {
    }

    return $msg
}
