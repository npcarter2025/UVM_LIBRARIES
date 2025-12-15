#
#    Copyright (c) 2004 Synopsys...
#
#
#    File:    restore.tcl
#    Summary: Synopsys restore package
#             Routines associated with restoreing simulation state previously saved in a file
#             For example:
#                 synopsys::restore save.dat
#
#    Author:  Yu Zhang

package require Tcl 8.3

package provide restore 1.0

;#
;#  Extend the 'synopsys' package to support 'restore'
;#
namespace eval synopsys {

    proc restore { args } {
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "restore" ]
        if {$validState != "OK" } {
            return -code error $validState
        }
        ;# make sure env array is up to date.
        synEnv::updateEnvArray

        set ucliGUI::state running
        set code [catch { restore::restore $args } result]
        set ucliGUI::state [synEnv::getValue state]
        return -code $code $result
    }

}

;# -----------------------------------------------------------
;#  Restore namespace
;# -----------------------------------------------------------

namespace eval restore {

    variable _ICL         ;# store ICL with command options
    variable _stackDepthIssue 0 ;# Used for native UCLI mode to figure out whether restore is
    # called from within a function depth

    # Fill ICL supported
    array set _ICL { restore _icl_restore }

    # debug variables
    variable _cTrace 0
}

proc restore::setStackDepthError {} {
    variable _stackDepthIssue
    set _stackDepthIssue 1
}

proc restore::tclFile { saveFilePath } {
    
    # Check if restore from compressed snapshot (P80000979-142953)
    # is requested, decompress state.ucli.gz file to working directory
    # (restore directory) and return its path.

    # Example:
    # Standard restore: If saveFilePath = /path/state -> return /path/state.ucli (previous behavior)
    # Restore from compressed snapshot: If saveFilePath = /path/savedir/state.gz -> return /path_cwd/state.ucli (created by decompression of /path/savedir/state.ucli.gz)

    # Check file extension.
    set extCompr ".gz"
    set ext [file ext $saveFilePath]
    
    if { $ext != $extCompr } {
        # Standard restore.
        return $saveFilePath.ucli
    } else {
        # Restore from compressed snapshot.
        # Build up path in working directory, e.g. /path/to/restoredir/state.ucli
        set filePart [file tail $saveFilePath]
        set dirPart [file dirname $saveFilePath]

        set baseName [file rootname $filePart]
        set tclFileDecompr [pwd]/$baseName.ucli

        # Decompress to that path.
        set tclFileCompr $dirPart/$baseName.ucli$extCompr
        
        if { [file exists $tclFileCompr] && [file readable $tclFileCompr]} {
            catch { exec gunzip < $tclFileCompr > $tclFileDecompr }
        }

        return $tclFileDecompr
    }
}

proc restore::restore { args } {
    variable _stackDepthIssue
    ;# fix for wrapper in DVE/auxx/gui/dve/ucliLoad.tcl
    if { [llength $args] == 1 } {
        set args [lindex $args 0]
    }

    ;# temporary workaround for DVE bug: it should not add "-ucligui"!
    regsub {\-ucligui *} $args {} args

    if { [llength $args] != 1 } {
        ;# one arg expected
        return -code error [synUtils::ucliMsgReport UCLI-062 restore]
    }
    if { [regexp {^-.*} $args] } {
        return [help synopsys::restore]
    }

    set fileName $args
    if { ! [file exists $fileName] } {
        return -code error [synUtils::ucliMsgReport UCLI-085 $fileName "File does not exist" "restore"]
    }
    if { [file isdirectory $fileName] } {
        return -code error [synUtils::ucliMsgReport UCLI-084 $fileName restore]
    }
    if { ![file readable $fileName] } {
        return -code error [synUtils::ucliMsgReport UCLI-083 $fileName restore]
    }

    set tclFile [restore::tclFile $fileName]
    if { ! [file exists $tclFile] } {
        ;#Cannot restore file, not saved in UCLI
        return -code error [synUtils::ucliMsgReport UCLI-086 $tclFile]
    }

    if {[checkpoint::executionInPast]} {
        # FSDB dumper can't close files in RO mode, see Star 9001057162.
        checkpoint::joinActivePoint
    }

    ;# cleanup current dump files
    dump::prerestore

    if { [catch {ucliCore::Verify_Sim_Tool_Is_Attached "'restore'"} ] } {
        puts "Warning: no tool running, restart first"
        synopsys::restart
    }

    set ::ucliCore::tool(path) $fileName   ;# for ucliCore::open_input_fifo

    if { [ucliCore::isNativeUcliMode] } {

        # Restore from compressed snapshot:
        # Retrieve "state" part from /path/savedir/state.gz.
        # This is the file name (in the working directory)
        # which restore ultimately uses.
        # The argument of saveLastRunArgsIntoFileForRestore
        # needs to match the one of resetLastRunArgsFromFileForRestore.
        # The latter is called with the "state" part only.

        set saveFile $fileName

        set extCompr ".gz"
        set ext [file ext $fileName]
    
        if { $ext == $extCompr } {
            set saveFile [file tail [file rootname $tclFile]]
        }

        ucliCore::saveLastRunArgsIntoFileForRestore $saveFile
    }

    register::preExists "synopsys::restore" [list $args]
    synEnv::setValue state "running"
    set _stackDepthIssue 0

    set hasCheckpoints [checkpoint::hasCheckpoints]
    if {$hasCheckpoints} {
        synUtils::ucliMsgReportWarn UCLI-135
    }
    reverse::cleanBeforeRestore

    # Kill all checkpoints, which have been eventually created before restore.
    if { [ucliCore::isNativeUcliMode] == 0 } {
        catch {synUtils::sendTool _icl_checkpoint -kill -1}
    }

    ;# restore is destructive, it may fail for various reasons
    if { [catch {synUtils::sendTool _icl_restore $fileName} rtn]} {
        ;# do some cleanup if restore failed
        if {[dump::queryDumping]} { dump::finishCleanUp }
        synEnv::setValue state "stopped"
        if { [ucliCore::isNativeUcliMode] == 1 && $_stackDepthIssue == 1 } {
            return -code error [synUtils::ucliMsgReport UCLI-122]
        }
        return [ error "restore failed, you may need to re-start simulation" "" error ]
    }

    listing::resetLineCache

    if { ! [catch {synUtils::sendTool _icl_restoreOk}] } { ;# restore succeeded
        # process id might change after restore
        set ::ucliCore::tool(PID) [synUtils::sendTool _icl_restoreGetPid]

        ;# if $fileName.ucli exists, source it to restore TCL status
        if { [file exists $tclFile] && [file readable $tclFile]} {
            catch {source $tclFile}
        }

        ucliCore::simvSetUcliPid
    }

    synEnv::setValue state "stopped"

    # These checkpoints have been created in restored process before save. 
    # All of them are invalid now, need clean checkpoint manager data.
    catch {synUtils::sendTool _icl_checkpoint -kill -2}

    catch {checkpoint::resetCheckpointIdx}
    if {$config::env(reversedebug) == "on"} {
        # Restore consistent state for reverse debug.
        config checkpointgenerate 0
        config reversedebug off
        config reversedebug on
    }

    if {$config::env(keepfuture) == "on"} {
        # Restore consistent state for keep future setting.
        config keepfuture off
        config keepfuture on
    }

    if { [ucliCore::isNativeUcliMode] == 0 && [checkpoint::anyCheckpointCreated] } {
        # Modify the checkpoint db changed flag
        incr checkpoint::_checkpointDbChanged
    }

    if { [ucliGUI::guiActive] == 1 } {
        # DVE restore will cleanup the file pointer of log file and key file
        # set related senv to call cb func to reset them after restore
        if { [senv logFilename] != "" } {
            set synopsys::env(logFilename) [senv logFilename]
        }
        set synopsys::env(keyFilename) [senv keyFilename]
    }

    register::postExists "synopsys::restore" $rtn $args
    return $rtn
}


;# It will only be used by nativeUcliMode
proc restore::_finalRestore { args } {
    set fileName $args
    listing::resetLineCache
    set rtn 0
    set isSsaveInUcli 0

    if { ! [catch {synUtils::sendTool _icl_restoreOk}] } { ;# restore succeeded
        set isRestoreFromCompressedSnapshot [ file exists $fileName.gz ]
        if { $isRestoreFromCompressedSnapshot } {
            # This is restore from a compressed snapshot.
            # Need to unpack STATE.ucli.gz to STATE.ucli.
            set tclFile [restore::tclFile $fileName.gz]
        } else {
            # if $fileName.ucli exists, source it to restore TCL status
            set tclFile $fileName.ucli
        }

        if { [file exists $tclFile] && [file readable $tclFile]} {
            catch {source $tclFile}
        } else {
            set tclFile $fileName.FILES.ucli
            if { [file exists $tclFile] && [file readable $tclFile]} {
                catch {source $tclFile}
                set isSsaveInUcli 1
            }
        }

        # Delete unpacked STATE.ucli again if restore from compressed snapshot.
        if { $isRestoreFromCompressedSnapshot } {
            file delete $tclFile
        }
    }

    if !$isSsaveInUcli {
        synEnv::setValue file $listing::last(file)
        synEnv::setValue line $listing::last(line)
    }

    synEnv::setValue state "stopped"
    register::postExists "synopsys::restore" $rtn $args

    cbug::setSystemCVersionChecked

    # Restore from compressed snapshot:
    # Retrieve the "state" part from /path/savedir/state.
    # Needs to match argument of saveLastRunArgsIntoFileForRestore.
    set saveFile [file tail $fileName]

    ucliCore::resetLastRunArgsFromFileForRestore $saveFile

    return $rtn
}


;# -----------------------------------------------------------
;#  Restore initialization routines
;# -----------------------------------------------------------
proc restore::_init { } {
}

namespace eval restore { _init }   ;# force initial settings

proc restore::restoreHistory { data } {
    history clear ;# clear command history
    foreach cmd $data {
        catch { history add $cmd }  ;# catch needed for CCI bug
    }
}

proc restore::warningForUserdefinedStuff {arg_procs arg_vars} {
    if {![llength $arg_procs] && ![llength $arg_vars]} {
        return
    }
    if { [llength $arg_vars] } {
        foreach i $arg_vars {
            if { [llength $i] == 2 } {
                set k [lindex $i 0]
                set v [lindex $i 1]
                if {![info exists $k]} {
                    global $k
                }
                set $k $v
            } else {
                set k [lindex $i 1]
                set v [lindex $i 2]
                if {![array exists $k]} {
                    global $k
                }
                array set $k $v
            }
        }
    }
    set diff_procs ""
    if {![ucliCore::isNativeUcliMode]} {
        set cur_procs [info procs ::*]
        foreach p $arg_procs {
            if {[lsearch -exact $cur_procs $p] == -1} {
                lappend diff_procs [string trimleft $p ':']
            }
        }
    } elseif {[llength $arg_procs]} {
        foreach p $arg_procs {
            lappend diff_procs [string trimleft $p ':']
        }
    }
    if {[llength $diff_procs]} {
        synUtils::ucliMsgReportWarn UCLI-165 $diff_procs
    }
}

#-----------------------------------------------------------------
#  Man/help for 'restore'
#-----------------------------------------------------------------

helpdoc set {synopsys::restore} {
    brief    [restore::_manRestoreText]
    usage    [restore::_manRestoreUsage]
    examples [restore::_manRestoreExamples]
    options  { subst }
}

;#  Callable from outside
;#  usage: restore::help [text|info|full|example]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
;#       'full' gives long  description
;#       'example' display examples
proc restore::help { {type text} } {
    variable _ICL
    set msg ""

    switch -glob -- $type {
        text { append msg  [_manRestoreText ] }
        info { append msg [_manRestoreInfo ] }
        full { append msg [_manRestoreFull ] }
        example { append msg [_manRestoreExamples ] }
        default { append msg [_manRestoreInfo] }
    }
    return $msg
}

proc restore::_manRestoreText { } {
    return "Restore simulation state saved in a file"
}

;#
;#  Return the valid options for the command '-info'
;#
proc restore::_manRestoreInfo { } {
    set msg "[_manRestoreText]\n"
    append msg "usage: \n"
    append msg "[_manRestoreUsage]\n"
    return [string trim $msg]
}

proc restore::_manRestoreUsage { } {
    append msg "    restore <file>\n"
    return [string trimright $msg]
}


;#
;#  Full help for restore (help -full restore)
;#
proc restore::_manRestoreFull {} {
    set msg "[_manRestoreInfo]\n"
    append msg "\nExamples:\n"
    append msg "[_manRestoreExamples]"
    return $msg
}

;#
;#  Restore examples
;#
proc restore::_manRestoreExamples {} {
    set prompt [help::getPrompt]
    append msg "$prompt" "restore save.dat\n"
    return $msg
}
