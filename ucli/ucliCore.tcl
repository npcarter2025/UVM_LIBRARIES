#
#    Copyright (c) 2003 Synopsys...
#
#
#    File:    ucliCore.tcl
#    Summary: Synopsys core UCLI Utility package
#             Utility routines used by a variety of packages
#             to perform core UCLI startup and file processing operations
#             For example:
#
#    Author:  Leigh Brady

package require Tcl 8.3

package require cmdReg
package require register
package require help
package require synEnv
package require synUtils

package require fsdb

package provide ucliCore 1.0

namespace eval tool {
    variable response
}
namespace eval ucliCore {

    variable focus ""                ;# to whom do we talk right now? One of "", "tool", "cbug"
    variable subjob                  ;# channel for tool process communication
    variable subjobOut               ;# channel used for fifo out
    variable subjob_cbug             ;# channel for tool process communication with cbug
    variable cbug_active 0           ;# set to 1 if CBug running and responsive
    variable cbug_mode               ;# (array) misc settings of CBug
    variable endOfFile    0          ;# tool process finished processing
    variable endOfFile_cbug  0       ;# cbug process finished processing
    variable expect_cbug_eof 0       ;# if set to 1 ignore EOF(subjob_cbug)
    variable subjobOutput ""
    variable tool                    ;# array containing tool information
    ;# used when processing tool response
    variable state ""                ;# one of running, tool, cbug, toolcbug, cbugtool
    variable in_handover 0           ;# set to 1 while a handover is in process

    variable executedTclPli 0        ;# Counter to store the number of Tcl Calls thru PLI in the current flow. At the
    ;# end of every mhpiTclExec call from PLI this counter will be decremented.
    variable tclInternalCmd 0        ;# Flag to let the world know whether the current command being processed
    ;# by tCl is total internal or not. Total internal commands are those which
    ;# doesnt need ICL to get processed.
    variable focusBeforePli 0        ;# Focus before execution of Tcl call thru PLI.

    variable detach_resume_config_cmd ""

    variable toolTopPid -1

    variable support_restore_through_stask_in_verdi 0 ;# set to 1 by Verdi

    ;#  -- initial array values --
    set tool(marker) 0               ;# set to 1 when processing tool response
    set tool(response) ""            ;# tool's response
    set tool(blocking) 0             ;# 0 ==> not waiting for ICL response
    ;# 1 ==> waiting for ICL response
    variable tdata
    set tool(resp)       0
    set tool(variable)   0
    set tool(variables)  {}
    set tool(message)    0
    set tool(msg)        0
    set tool(info)       0
    set tool(result)     0
    set tool(initseen)   0
    set tool(init)       -
    set tool(init_cbug)  -

    variable ctrlc       0           ;# set by DVE when it get's ctrl-c
    variable ucTrace     0           ;# debug msg printed when set to 1
    variable ucTraceICL  0           ;# show ICL when set to 1
    variable ucICLout    0           ;# write ICL to a file
    variable ICL_chanOut 0           ;# channel to write ICL (for file)
    variable readStdoutNB 0          ;# enables read stdout in non-blocking mode

    variable keyFilenameDefault "ucli.key"
    variable lastRunArgs 0 ;# keep last run arg for restart cmd

    variable diagnostic_flag         ;# self checking turned on?
    variable cur_icl_cmd ""
    variable last_icl_cmd ""
    variable iclState "P"            ;# U=unknown, C=continue (running with run/continue)
    ;# S=step/next or other supposedly shortly running
    ;# B=busy (doing some command), I=idle, P=passiv (no tool)
    variable pending_SIGINT 0        ;# number of SIGINTs send so far, will be set to 0
    ;# once tool stops
    variable check_SIGINT 0          ;# check SIGINT only if this flag is set
    variable _processLine_cb         ;# debug hook for processing ICL output
    variable _handleData_cb          ;# debug hook for tool user output

    variable nativeUcliMode 0        ;# Are we in native ucliMode
    variable resetSeq       0        ;# Are we in the reset seq of VCS

    variable _vas_ucli_pid -1        ;# For Verdi Attach Simv: UCLI pid
    variable _vas_sig_num 40         ;# For Verdi Attach Simv: signal number(default is SIG40)

    # For Verdi Unified TCL support
    variable verdiPrefixCmdTags ""       ;# set by VERDI {<tagHead> <tagTail>}
    variable verdiDoCmdTags ""           ;# set by VERDI {<tag1Head> <tag1Tail>}
    variable verdi_pause_macro_index ""  ;# index list when pause for Verdi (do -pause)
    variable verdi_command_stack_index 0 ;# stack index for 'verdi <cmd>'

    variable fsdbPresentInDesign -1

    variable tempPauseFlag 0         ;# Flag in the temp pause mode
    variable safePauseFlag 0         ;# Flag in the safe pause mode which used in ucliCore::safePause and ucliCore::safeQuit
    variable tempPauseBuffer         ;# Buffer contains the tool response of last command
    variable _procs_list ""          ;# Record all the procs when simv start
    variable _vars_list ""           ;# Record all the vars when simv start
    ;# tool array variable description
    ;# init        -- initially set to 'zero';
    ;#                becomes 'one' when tool ICL sends initial handshake
    ;# blocking    -- set to 'one' when blocking waiting for ICL response
    ;#                becomes 'zero' after response sent & processed
    ;# marker      -- set to 'one' when a pre-marker reached;
    ;#                set to 'zero' when 'post-marker' recognized
    ;# response    -- contains ICL response from tool
    ;# partial     -- set to 'one' when [info complete text] indicates
    ;#                tcl from tool spans multiple lines
    ;# partialResp -- contains appended text of partial tcl from tool

}

;#
;# Define a handler for unexpected background errors.
;#
proc bgerror { msg } {
    ;# display tcl error msg and stack trace
    puts $::errorInfo

    ;# display error message from tool (if any)
    puts [ucliCore::_formatErrorMessage]

    ;# during temp pause mode, if error throws, not close the tool
    if { $ucliCore::tempPauseFlag == 1 } {
        return
    }

    ;# make sure the tool process is shut down
    if { [info exists ucliCore::tool(PID)] } { ucliCore::_closeTool }

    ;# exit if we're in batch mode
    if { [ucliGUI::guiActive] == 0 } {
        quit
    }

    ;# GUI mode ... try to resync so user can re-exec the tool
    set ucliCore::tool(init) 1
    after 500 set ucliCore::tool(init) 0 ;# give init=1 time to register
    set ucliCore::tool(blocking) 0
}

proc ucliCore::_regr_mode {} {
    if { [info exists ::env(VCS_RUNNING_REGRESSION)] } { return 1 }
    if { [info exists ::env(SCSIM_RUNNING_REGRESSION)] } { return 1 }
    if { [info exists ::env(VCS_RUNNING_BENCHMARK)] } { return 1 }
    return 0
}

proc ucliCore::setNativeUcliMode {} {
    variable nativeUcliMode
    set nativeUcliMode 1
    set ::env(SPECMAN_OUTPUT_TO_TTY) 1
}

proc ucliCore::isNativeUcliMode {} {
    variable nativeUcliMode
    return $nativeUcliMode
}

proc ucliCore::simvSetUcliPid { args } {
    variable nativeUcliMode
    variable _vas_ucli_pid
    variable _vas_sig_num
    if {$nativeUcliMode == 1} { return }

    if {[llength $args] == 2} {
        set _vas_ucli_pid [lindex $args 0]
        set _vas_sig_num [lindex $args 1]
    }
    catch {synUtils::sendTool2 _icl_setUcliPid $_vas_ucli_pid $_vas_sig_num}
}

proc ucliCore::setFsdbPresentInDesign {} {
    variable fsdbPresentInDesign
    set fsdbPresentInDesign 1
}

proc ucliCore::isFsdbPresentInDesign {} {
    variable fsdbPresentInDesign
    if {$fsdbPresentInDesign == -1} {
        set retVal [synUtils::sendTool _icl_checkpoint -isfsdbpresent]
        set fsdbPresentInDesign $retVal
    }
    return $fsdbPresentInDesign
}

proc ucliCore::reset_tdata {} {
    variable tdata
    set tdata(resp) ""
    set tdata(msg) ""
    set tdata(message) ""
    set tdata(info) ""
    set tdata(result) ""
}

;# Is ICL tracing enabled?
proc ucliCore::traceICL {} {
    variable ucTraceICL
    return $ucTraceICL
}

proc ucliCore::getToolTopPID {} {
    variable toolTopPid

    if { $toolTopPid == -1 } {
        return [set toolTopPid [getToolPID]]
    }
    return $toolTopPid
}

;#
;# return the tool PID
;#
proc ucliCore::getToolPID {} {
    variable tool

    if {[ info exists tool(PID) ]} {
        return $tool(PID)
    } else {
        return -1
    }
}

;#
;# return the tool PID_CBUG
;#
proc ucliCore::getToolPID_CBUG {} {
    variable tool

    if {[ info exists tool(PID_CBUG) ]} {
        return $tool(PID_CBUG)
    } else {
        return -1
    }
}

;#
;# following method is used by ucliGUI to
;# figure out if we are in interactive mode
;# or not.
;#
proc ucliCore::isSimRunning {} {
    variable subjob
    variable nativeUcliMode

    if { [info exists subjob] }  { return 1 }
    if { $nativeUcliMode == 1 }  { return 1 }

    return 0
}

;#
;# If the simulation is running,one ucli command is called in one fileevent
;# Need firstly call tempPause to temp pause process run()
;# After execuation, call tempPauseResume to make run() continue
;#
proc ucliCore::tempPause {} {
    variable tempPauseFlag
    variable tempPauseBuffer
    variable tool

    ;# reset the flag and buffer
    if { [info exist tempPauseBuffer] } {
        unset tempPauseBuffer
    }
    set tempPauseFlag 0

    ;# if the current ucli command has not finished
    ;# and the command is not "_icl_continue"
    ;# wait for the execution of the command
    if { [info exist ucliCore::cur_icl_cmd] } {
        if { $ucliCore::cur_icl_cmd != "_icl_continue" } {
            if { [info exist tool(blocking)] } {
                if { $tool(blocking) == 1 } {
                    ucliCore::vwait ucliCore::tool(blocking)
                    if { [info exist tool(response)] } {
                        set tempPauseBuffer $tool(response)
                    }
                    set ucliCore::cur_icl_cmd ""
                }
            }
        }
    }

    ;# if the current ucli command is run, stop it
    set s $ucliCore::iclState
    if {[ucliCore::getToolPID] > 0 && ($s=="C"||$s=="S"||$s=="R")} {
        set tempPauseFlag 1

        ucliCore::stopTool
        ucliCore::vwait ucliCore::tool(blocking)

        ;# set focus to tool
        set ucliCore::tool(blocking) 0
        set ucliCore::focus tool
        set ucliCore::state tool
        set ucliCore::iclState "I"
        set ucliCore::cur_icl_cmd ""
    }
    return 0
}

proc ucliCore::tempPauseResume {} {
    variable tempPauseFlag
    variable tool
    variable safePauseFlag
    variable tempPauseBuffer

    if { $tempPauseFlag == 1} {
        ;# fake one tool(response) to let run::run to continue sending _icl_continue to simulator to make running resume
        set tool(response) "{{} {{} {{} {} {VCS} {}} {} {}}}"

        if { $safePauseFlag == 0 } {
            synEnv::setValue state "running"
        }
        flush stdout
    }

    ;# if buffer is not empty, set the tool(response) to the buffer
    if { [info exist tempPauseBuffer] } {
        set tool(response) $tempPauseBuffer
    }
    return 0
}

proc ucliCore::isTempPause {} {
    variable tempPauseFlag
    if { $tempPauseFlag == 1} {
        return 1
    }
    return 0
}

;#
;# The following two processes are specific for quit and pause simulator
;# during one fileevent
;#
proc ucliCore::safePauseForNokia {} {
    variable safePauseFlag
    synEnv::setValue state "stopped"
    set safePauseFlag 1
}

proc ucliCore::safeQuitForNokia {} {
    ucliCore::safePauseForNokia
    quit
}

;#  Verify that the 'tool' is still present
proc ucliCore::toolPresent {} {
    if { [ucliCore::isSimRunning] } { return }

    ;#Tool not running
    return -code error [synUtils::ucliMsgReport4SimStopped "'this'"]
}


;#  Cause the tool to finish properly (if running)
proc ucliCore::exit {} {
    variable subjob
    variable nativeUcliMode

    if { $nativeUcliMode == 1 } {
        return [synopsys::finish]
    }


    if { [info exists subjob] } {
        ucliCore::fifo_cleanup
        return [synopsys::finish]
    }

    return       ;# tool is NOT running
}

proc ucliCore::getFull64Flag {} {
    if { ![ catch { synUtils::getArch } archstring ] && \
                [string last "64" $archstring] != -1 } {
        return "-full64"
    }
    return ""
}

proc ucliCore::getVCSVersion {} {
    if {[info exists ::argv0] && \
                [file exists $::argv0.daidir/debug_dump/.version] && \
                ![catch {exec head -n 1 $::argv0.daidir/debug_dump/.version} exec_rst]} {
        return [lindex $exec_rst 0]
    } elseif {![catch {exec vcs -id [ucliCore::getFull64Flag] | grep "Compiler version = "} exec_rst]} {
        return [lindex $exec_rst 4]
    }
    return ""
}

proc ucliCore::getToolFullPath {} {
    set simvFullPath ""
    if {[info exists ::argv0]} {
        set simvFullPath $::argv0
        if { [file pathtype $simvFullPath] != "absolute" } {
            if {[info exists ::env(PWD)]} {
                set simvFullPath [file join $::env(PWD) $simvFullPath]
            } else {
                set simvFullPath ""
            }
        }
        if { ![file exists $simvFullPath] } {
            set simvFullPath ""
        }
    }
    return $simvFullPath
}

proc ucliCore::getLastRunArgsFromConnect { args } {
    variable lastRunArgs
    set leftIndex [string first "-toolexe " $args]
    set len [string length "-toolexe "]
    set leftIndex [ expr $leftIndex+$len ]
    set rightIndex [string first " -pid " $args]
    set lastRunArgs [string range $args $leftIndex $rightIndex]
    set ::argv0 [lindex $lastRunArgs 0]
    set ::argv  [lrange $lastRunArgs 1 end]
}

;# If restore in native UCLI, both simv and UCLI will be restarted.
;# lastRunArgs before "restore" will lose.
;# "restore" in pure VL design will call $restart with args "-r <filename>",
;# and reset lastRunArgs with these new args which are wrong.
;# So lastRunArgs needs to be saved in a tmp file before restore,
;# and reset back after restore.
;# The same reason as above, we need to save the global procedures and vars.
;# These two variables are important to save command.
proc ucliCore::saveLastRunArgsIntoFileForRestore { filename } {
    variable lastRunArgs
    variable _procs_list
    variable _vars_list
    if { ![ catch { open ._native_ucli_restore_$filename.tmp w } fileId] } {
        puts $fileId $lastRunArgs
        puts $fileId [run::runkeep_pre_restore]
        puts $fileId $_procs_list
        puts $fileId $_vars_list
        close $fileId
    }
}

proc ucliCore::resetLastRunArgsFromFileForRestore { filename } {
    variable lastRunArgs
    variable _procs_list
    variable _vars_list
    if { [file exists ._native_ucli_restore_$filename.tmp] } {
        if { ![ catch { open ._native_ucli_restore_$filename.tmp r } fileId] } {
            set lastRunArgs [gets $fileId]
            run::runkeep_post_restore [gets $fileId]
            set _procs_list [gets $fileId]
            set _vars_list [gets $fileId]
            close $fileId
        }
        file delete ._native_ucli_restore_$filename.tmp
    }
}

;#
;#  Connect to a running tool
;#
proc ucliCore::connect { args } {
    variable tool
    variable ucTrace
    variable keyFilenameDefault
    variable nativeUcliMode
    variable resetSeq

    set needChange [ string match "* -l *" $args ]
    set resetSeq [ string match "* +vcs+reset_*" $args]

    if { $needChange } {
        regsub -nocase {\-output [ \t]*[^ \t]+} $args "" newArgs
        set args $newArgs
    }

    if { $ucTrace>=1 } { puts " uc::connect - args are '$args'" }
    synEnv::setValue state "running"

    getLastRunArgsFromConnect $args

    # is there a tool already/still running?
    if { [ info exists tool(PID) ] } { _closeTool }

    # ensure 'watch' list is cleared (from a previous run)
    watch::clearWatchList

    ;#
    ;# unpack the arglist
    ;# note: the latest 2.0.dev version of dve puts the -toolargs value
    ;# into a sublist.  the foreach loop creates one linear list, so
    ;# that the scan routines will work with either version of dve.
    ;#
    set toolArgs {}
    if { [llength $args] == 1 } {
        set targs [lindex $args 0]
    } else {
        set targs $args
    }
    foreach e1 $targs {
        foreach e2 $e1 {
            set toolArgs [concat $toolArgs $e2]
        }
    }

    ;# scan for '-toolin <file>'
    set toolArgs [_scanForToolFile in "\-toolin" $toolArgs ]

    ;# scan for '-toolout <file>'
    set toolArgs [_scanForToolFile out "\-toolout" $toolArgs ]

    ;# scan for '-toolexe <file>'
    set toolArgs [_scanForToolExe $toolArgs ]

    ;# remove "-systmecrun <systemc_args>" from toolArgs 
    set systemcArgs [_scanForSystmeCRun toolArgs]

    ;# scan for '-uclidebug'
    set toolArgs [_scanForUcliDebug $toolArgs ]

    ;# scan for '-rawICLout <filename>'
    set toolArgs [_scanForRawICLOut "\-rawICLout" 1 $toolArgs ]

    ;# scan for '-debugPeriodicTime
    set toolArgs [ _scanFor "\-debugPeriodicTime" 1 ptu $toolArgs ]

    ;# scan for '-pid
    set pid ""
    regexp -- { -pid ([0-9]+)} $toolArgs match pid
    set tool(PID) $pid
    synEnv::setValue pid $pid

    ;# VCS/SCS uses '-l logfile' '-k keyfile' '-i inputfile' '-a logfile'
    if { [lsearch $toolArgs "\-a"] == -1 } {
        set toolArgs [ _scanFor "\-l" 1 logFilename $toolArgs 1]
    } else {
        set toolArgs [ _scanFor "\-a" 1 logFilename $toolArgs 1]
    }
    set toolArgs [ _scanFor "\-k" 1 keyFilename $toolArgs ]
    set toolArgs [ _scanFor "\-i" 1 inputFilename $toolArgs ]
    set toolArgs [ _scanFor "\-include" 1 inputFilename $toolArgs ]
    set toolArgs [ _scanFor "\-do" 1 doFilename $toolArgs ]

    if { [synEnv::getValue keyFilename] == "" } {
        synEnv::setValue keyFilename $keyFilenameDefault
    }

    set ucliCore::cur_icl_cmd ""

    if { [ucliCore::_connectFifo ] } {
    }

    listing::resetLineCache

    ;# clear history as connect() is internal
    history clear
    if { $nativeUcliMode == 0 } { ucliCore::tool_has_started }
    set resetSeq 0

    if { [synEnv::getValue restoreFilename] != "" } {
        set tclFile [synEnv::getValue restoreFilename].FILES.ucli
        synEnv::unsetValue restoreFilename
        if { ! [catch {synUtils::sendTool _icl_restoreOk}] } { ;# restore succeeded
            if { [file exists $tclFile] && [file readable $tclFile]} {
                synEnv::unsetValue scope
                catch {source $tclFile}
            }
        }
    }

    ;# add "-systmecrun <systemc_args>" back to toolArgs
    if {$systemcArgs != ""} {
        set toolArgs [concat $toolArgs $systemcArgs "\-verilogrun"]
    }
    _setupSimArgs $toolArgs
    return
}


;#  set up the necessary file events for stdin and stdout
proc ucliCore::_connectFifo { } {
    variable tool
    variable subjob
    variable subjobOut
    variable ucTrace
    variable focus
    variable state

    variable nativeUcliMode

    if { $nativeUcliMode == 1 } {
        ;# Print a suitable error message and return from the function.
        return 1
    }

    if { $ucTrace>=2 } { puts "  uc::_connectFifo" }
    if { ! ( [info exists tool(_in)] && [info exists tool(_out)] ) } {
        ;#"Internal error with tool initialization"
        return -code error [synUtils::ucliMsgReport UCLI-020 ""]
    }

    if { $ucTrace>=3 } { puts "   about to 'open' tool(_in) on '$tool(_in)'" }
    if { [ catch { open $tool(_in) WRONLY } subjob ] } {
        _handleData "Error connecting to '$tool(_in)' \n"
    }

    if { $ucTrace>=3 } { puts "   about to 'open' tool(_out) on '$tool(_out)'" }
    if { [ catch { open $tool(_out) RDONLY } subjobOut ] } {
        _handleData "Error connecting to '$tool(_out)' \n"
    }

    if { $ucTrace>=3 } {
        if { [info exists subjob] } { puts "   subjob is '$subjob'" }
        if { [info exists subjobOut] } { puts "   subjobOut is '$subjobOut'" }
    }

    set focus "tool"
    set state "tool"

    #  Only need -blocking because using [read], and
    #  only because we are looking for a prompt...
    fconfigure $subjobOut -buffering line -blocking 0
    fconfigure $subjob -buffering none
    if { [info exists ::env(VCS_UCLI_STDIN_BLOCKING)] || [info exists ::env(VCS_UCLI_VERA_LSF)] } {
        fconfigure stdin -buffering line -blocking 1
    } else {
        fconfigure stdin -buffering line -blocking 0
    }

    #  Only need *readable* fileevents, but must have on all data sources
    fileevent $subjobOut readable "ucliCore::_getsub $subjobOut"

    set tool(init) 0
    if { $ucTrace>=3 } { puts "   about to vwait on ucliCore::tool(init)" }
    ucliCore::vwait ucliCore::tool(init)
    if { $ucTrace>=3 } { puts "   after vwait on ucliCore::tool(init)" }
    set tool(blocking) 0

    # delete the fifo's once connected
    if { [ catch { file delete -force $tool(_out) } prob ] } {
        if { $ucTrace } { puts "Unable to delete file '$tool(_out)'" }
    }
    if { [ catch { file delete -force $tool(_in) } prob ] } {
        if { $ucTrace } { puts "Unable to delete file '$tool(_in)'" }
    }

    if { $ucTrace>=2 } { puts "  about to return from '_connect'" }
    return 1
}


proc ucliCore::restart {} {

    variable lastRunArgs
    variable nativeUcliMode

    if { $lastRunArgs == 0 } {
        ;#Not tool running
        return -code error [ synUtils::ucliMsgReport4SimStopped "'restart'"]
    }

    ;# remove the following flags and args:
    set toolArgs $lastRunArgs
    ;# remove "-systmecrun <systemc_args>" from toolArgs 
    set systemcArgs [_scanForSystmeCRun toolArgs]

    if { $nativeUcliMode == 1 } {
        set toolArgs [ _scanFor "\-k" 1 XjunkFilename $toolArgs -1]
        set toolArgs [ _scanFor "\-i" 1 XjunkFilename $toolArgs -1]
        set toolArgs [ _scanFor "\-do" 1 XjunkFilename $toolArgs -1]
        ;# use -a instead of -l/-output
        set index_l [lsearch $toolArgs {-l}]
        if { $index_l > -1 } {
            set toolArgs [lreplace $toolArgs $index_l $index_l {-a}]
            set index_o [lsearch $toolArgs {-output}]
            if { $index_o > -1 } {
                set toolArgs [lreplace $toolArgs $index_o [incr index_o]]
            }
        } else {
            set index_o [lsearch $toolArgs {-output}]
            if { $index_o > -1 } {
                set toolArgs [lreplace $toolArgs $index_o $index_o {-a}]
            }
        }
        if { [synUtils::isSVInitDebugEnabled] } {
            lappend toolArgs {-ucli=init}
        }
        ;# add "-systmecrun <systemc_args>" back to toolArgs
        if {$systemcArgs != ""} {
            set toolArgs [concat $toolArgs $systemcArgs "\-verilogrun"]
        }
        ;#puts "Args given to restart = $toolArgs"
        set retVal [restartInNativeUcli $toolArgs]
        return -code error [synUtils::ucliMsgReport UCLI-119]
    }
    set toolArgs [ _scanFor "\-l" 1 XjunkFilename $toolArgs -1]
    set toolArgs [ _scanFor "\-output" 1 XjunkFilename $toolArgs -1]
    set toolArgs [ _scanFor "\-k" 1 XjunkFilename $toolArgs -1]
    set toolArgs [ _scanFor "\-i" 1 XjunkFilename $toolArgs -1]
    set toolArgs [ _scanFor "\-a" 1 XjunkFilename $toolArgs -1]
    set toolArgs [ _scanFor "\-do" 1 XjunkFilename $toolArgs -1]

    if { $ucliCore::nativeUcliMode == 0 } {
        catch {synUtils::sendTool _icl_checkpoint -kill -1}
    }

    synEnv::unsetValue XjunkFilename
    ;# add "-systmecrun <systemc_args>" back to toolArgs
    if {$systemcArgs != ""} {
        set toolArgs [concat $toolArgs $systemcArgs "\-verilogrun"]
    }
    ucliCore::start $toolArgs 1
}

;#  Invoke a tool
proc ucliCore::start { args isRestart } {
    variable focus
    variable state
    variable subjob
    variable subjobOut
    variable tool
    variable ucTrace
    variable lastRunArgs
    variable keyFilenameDefault
    variable nativeUcliMode
    variable toolTopPid
    variable isPLILearn

    if { $nativeUcliMode == 1 } { return -code error [synUtils::ucliMsgReport UCLI-119] }

    set killCheckpoints 0
    set chkptCreated [checkpoint::anyCheckpointCreated]
    if { $state != "" && $chkptCreated != 0 } {
        set killCheckpoints 1
        # Modify the checkpoint db changed flag
        incr checkpoint::_checkpointDbChanged
    }

    set needChange [ string match "* -l *" $args ]
    if { $needChange } {
        regsub -nocase {\-output [ \t]*[^ \t]+} $args "" newArgs
        set args $newArgs
    }

    if { $ucTrace>=1 } { puts " uc::start - args are '$args'" }

    #
    #  This gets around the DVE/CCI bug which causes
    #  'args' to become a single argument instead of 'n'
    #  arguments (e.g. args == '{./simv -s -uclimode}')
    #
    if { [llength $args] == 1 } {
        set args [lindex $args 0]
    }

    if { $args == "" } {
        ;# start command args missing
        return -code error [synUtils::ucliMsgReport UCLI-021 start start]
    }

    set lastRunArgs $args
    set tool(path) [lindex $args 0]              ;# full path to exe
    if { [string match {[-+]*} $tool(path)] } {
        ;# start command args missing
        return -code error [synUtils::ucliMsgReport UCLI-021 start start]
    }

    # sanity check on tool path: it exists and is executable etc.
    if { ![file exists $tool(path)] } {
        set found_name [_findFileWithPath $tool(path)]
        if { ![string equal $found_name ""] } {
            set tool(path) $found_name
        } else {
            ;#Tool executable error
            return -code error [synUtils::ucliMsgReport UCLI-022 "$tool(path) doesn't exist"]
        }
    }
    if { [file isdirectory $tool(path)] } {
        return -code error [synUtils::ucliMsgReport UCLI-022 "$tool(path) is a directory"]
    }
    if { ![file executable $tool(path)] } {
        return -code error [synUtils::ucliMsgReport UCLI-022 "$tool(path) is not executable"]
    }

    if { ![ info exists tool(PID) ] && [dump::queryDumping] } { unset dump::openFiles }
    # check if there are open 'dump' files; if yes flush and close them
    if {[dump::queryDumping] && [ info exists tool(PID) ] } { dump::finishCleanUp }

    # is there a tool already/still running?
    if {[synEnv::hasFataled] && [cbugActive]} { catch stop_cbug async}
    if { [ info exists tool(PID) ] } {
        if { $isRestart && $focus == "tool"} {
            synUtils::sendTool2 _icl_prof_finish
        }
        _closeTool
    }

    # ensure 'watch' list is cleared (from a previous run) and config env are reset
    if { $isRestart == 0 } { ;# only reset them for start but not restart
        watch::clearWatchList
        config::_initArray 0
    }

    set tool(dirPath) [file dirname $tool(path)] ;# dir name to tool exe
    set tool(exeName) [file tail $tool(path)]    ;# name of tool exe
    set toolArgs [lrange $args 1 end]

    ;# add runtime options passed in by the ts.verify -a flag (if any)
    if { [info exists ::env(REGRESS_SIM_ARGS)] &&
        ( $::env(REGRESS_SIM_ARGS) != "" ) &&
        ( [string first $::env(REGRESS_SIM_ARGS) $toolArgs] == -1 ) } {

        set toolArgs [concat $toolArgs $::env(REGRESS_SIM_ARGS)]
    }

    if {$ucTrace>=2} {
        puts "  uc::start - tool(path) is '$tool(path)'"
        puts "  uc::start - toolArgs is '$toolArgs'"
    }

    ;# remove "-systmecrun <systemc_args>" from toolArgs 
    set systemcArgs [_scanForSystmeCRun toolArgs]

    ;# convert '-ucli' to '-uclimode'
    set toolArgs [_scanForUCLI $toolArgs]

    ;# scan for '-uclidebug'
    set toolArgs [_scanForUcliDebug $toolArgs]

    ;# scan for '-rawICLout <filename>'
    set toolArgs [_scanForRawICLOut "\-rawICLout" 1 $toolArgs]

    ;# scan for '-debugPeriodicTime
    set toolArgs [_scanFor "\-debugPeriodicTime" 1 ptu $toolArgs]

    ;# Add these flags to distinguish between ucli and dve starting the tool
    ;#if { [ucliGUI::guiActive] } {
    ;#    set toolArgs "-ucligui $toolArgs"
    ;#} else {
    ;#    set toolArgs "-nogui $toolArgs"
    ;#}

    if {$ucliCore::nativeUcliMode == 0 && ![synUtils::isSVInitDebugEnabled] } {
        if { [lsearch $args -ucli2Proc] == -1 } {
            lappend toolArgs -ucli2Proc
        }
    }

    ;# VCS/SCS uses '-l logfile' '-k keyfile' '-i inputfile' '-a logfile'
    ;#
    ;# Note: setting the env(*Filename) values causes DVE to open
    ;# or reopen the files in write mode which wipes out the current
    ;# contents.  If the customer specifies new filenames, then we
    ;# want to open the file again, but if they specify the old file
    ;# names, we want to just keep writing to the same files.
    ;#
    if { [lsearch $toolArgs "\-a"] == -1 } {
        set toolArgs [ _scanFor "\-l" 1 XlogFilename $toolArgs 1]
    } else {
        set toolArgs [ _scanFor "\-a" 1 XapndFilename $toolArgs 1]
    }
    set toolArgs [ _scanFor "\-k" 1 XkeyFilename $toolArgs ]
    set toolArgs [ _scanFor "\-i" 1 XinputFilename $toolArgs ]
    set toolArgs [ _scanFor "\-include" 1 XinputFilename $toolArgs ]
    set toolArgs [ _scanFor "\-do" 1 XdoFilename $toolArgs ]

    if { $isRestart != 0 } {
        if { [synUtils::isSVInitDebugEnabled] } {
            ;# add -ucli=init before -uclimode
            set toolArgs [linsert $toolArgs [lsearch $toolArgs {-uclimode}] {-ucli=init}]
        }
    }

    ;# make local copies of the env entries
    set cmdFiles { log key input apnd do }
    foreach fn $cmdFiles {
        set X${fn}Filename [synEnv::getValue X${fn}Filename]
        synEnv::unsetValue X${fn}Filename
    }

    synEnv::setValue inputFilename $XinputFilename

    if { [ucliGUI::guiActive] } {
        ;# clear old value (this may be a restart), star 90000310409
        synEnv::setValue doFilename ""
    }
    if { "$XdoFilename" != "" } {
        synEnv::setValue doFilename $XdoFilename
    }

    if { "$XlogFilename" != "" && "$XapndFilename" != "" } {
        ;# illegal flag combination
        return -code error [synUtils::ucliMsgReport UCLI-004 "-a" "-l" start]

    } elseif { $XlogFilename != "" } {
        synEnv::setValue logFilename $XlogFilename

    } elseif { "$XapndFilename" != "" } {
        ;#
        ;# We don't have a protocol to tell DVE to append.  If the new name
        ;# is the same as the old we're ok, we'll just continue writing to
        ;# the old file.  If the new name is different and the file already
        ;# exists, we have to ignore the flag (or we'll be trashing the file.)
        ;#
        if { "$XapndFilename" != "[synEnv::getValue logFilename]" } {
            if [file exists $XapndFilename] {
                ;#start doesn't support append (-a) to an existing file
                return -code error [synUtils::ucliMsgReport UCLI-023]
            } else {
                synEnv::setValue logFilename $XapndFilename
            }
        }
    }
    if { $XkeyFilename != "" } {
        if { "$XkeyFilename" != "[synEnv::getValue keyFilename]" } {
            synEnv::setValue keyFilename $XkeyFilename
        }
    }
    if { "[synEnv::getValue keyFilename]" == "" } {      ;# use default
        synEnv::setValue keyFilename $keyFilenameDefault
    }

    ;# add "-systmecrun <systemc_args>" back to toolArgs
    if {$systemcArgs != ""} {
        set toolArgs [concat $toolArgs $systemcArgs "\-verilogrun"]
    }
    if {$ucTrace>=2} { puts "  uc::start - toolArgs is '$toolArgs'" }

    _setupSimArgs $toolArgs

    set ucliCore::cur_icl_cmd ""
    set ucliCore::iclState "B"

    if { $ucliCore::nativeUcliMode == 0 } {
        ;# tell icl_master to open a fifo for the ICL cmds
        set ::env(ICL_FIFO_INPUT) 1

        ;# start tool (tool will open it's end of the ICL fifo)
        if { [catch { open "| $tool(path) $toolArgs 2>@stdout" r } subjobOut] } {
            _handleData "Error starting '$tool(path)' correctly ($subjobOut)"
        }

        ;# remove fifo request
        array unset ::env ICL_FIFO_INPUT

        #  Only need -blocking because using [read], and
        #  only because we are looking for a prompt...
        fconfigure $subjobOut -buffering line -blocking 0

        #  Only need *readable* fileevents, but must have on all data sources
        fileevent $subjobOut readable "ucliCore::_getsub $subjobOut"

        if { [info exists ::env(VCS_UCLI_STDIN_BLOCKING)] || [info exists ::env(VCS_UCLI_VERA_LSF)] } {
            fconfigure stdin -buffering line -blocking 1
        } else {
            fconfigure stdin -buffering line -blocking 0
        }
    }

    listing::resetLineCache

    set focus "tool"
    set state "tool"
    synEnv::setValue state "running"

    set tool(init) 0
    if { $ucliCore::nativeUcliMode == 0 } {
        ucliCore::vwait ucliCore::tool(init)
    }
    set tool(blocking) 0
    set ucliCore::iclState "I"

    ;#
    ;# $subjob is set by proc open_input_fifo
    ;#
    if { ! [info exists subjob] } {
        ;# tool failed to create the ICL input pipe
        _closeTool
        ;#Tool init problem
        return -code error [synUtils::ucliMsgReport UCLI-020  "File \"$tool(path)\" failed to startup properly"]
    }

    if { $ucliCore::nativeUcliMode == 0 } {
        fconfigure $subjob -buffering none
    }

    ucliCore::tool_has_started

    set toolTopPid [getToolPID]

    ;# re-create File vcs_attachable.<simv_pid>
    if { [info commands initAttachableFile] != "" && \
                [info exists synopsys::env(pid)] } {
        set pid $synopsys::env(pid)
        if { $pid != "" } { initAttachableFile $pid }
    }

    ;# for restart cmd
    if { $isRestart != 0 } {
        ;# reset all of the break points (one by one so options
        ;# like -condition are sent to the tool)
        array unset watch::Var
        set listAll [watch::displayRaw -restart]
        watch::clearWatchList
        foreach item $listAll {
            set index [string first ":" $item ]
            ;# adjust the BP counter in watch(index):
            set id [string range $item 0 [expr $index-1]]
            watch::setWatchIndex $id
            ;# discard the stop id
            set stopOptions [string range $item [expr $index+1] end]
            ;# pass the rest of the line to the stop cmd
            catch {eval synopsys::watch $stopOptions}
        }
        run::runkeep_restore ;# cleanup runkeep stack
    } else {
        config::resetTimebase
    }

    synEnv::followActiveScopeStart

    if { $ucTrace>=1 } { puts " uc::start returning" }

    if { $killCheckpoints } {
        checkpoint::resetCheckpointIdx
    }
    set eofs [config::getEntry endofsim]
    set retVal [config endofsim $eofs]

    if { $isRestart } {
        # sync simv with UCLI config:
        # (use lindex for the 'dontcare (on)' case)
        config syscaddplainmembers [lindex [config syscaddplainmembers] 0]
        config syscaddsourcenames [lindex [config syscaddsourcenames] 0]
        config syscaddstructtypes [lindex [config syscaddstructtypes] 0]
    }

    if { !$isRestart && [info exists isPLILearn] } { unset isPLILearn }

    return
}

proc ucliCore::handleSimXLCommands {} {
    set dump::simxlAlwaysDumpOn -1
    set cmdlist {sniffer uip sample hwtrace}
    if [info exists synopsys::env(hasZebu)] {
        foreach cmd $cmdlist {
            if {[info commands $cmd] == ""} {
                # load command only for simXL
                package require $cmd
                synopsys::alias $cmd synopsys::$cmd
            }
        }
        return
    }
    foreach cmd $cmdlist {
        if {[info commands $cmd] != ""} {
            # unload command
            synopsys::unalias $cmd
            package forget $cmd
        }
    }
}

proc ucliCore::handleSdcCommands {} {
    set cmdlist {sdc_check}
    if [info exists synopsys::env(hasSdc)] {
        foreach cmd $cmdlist {
            if {[info commands $cmd] == ""} {
                # load command only for sdc
                package require $cmd
                synopsys::alias $cmd synopsys::$cmd
            }
        }
        return
    }
    foreach cmd $cmdlist {
        if {[info commands $cmd] != ""} {
            # unload command
            synopsys::unalias $cmd
            package forget $cmd
        }
    }
}

# Called once after tool is started
proc ucliCore::tool_has_started {} {
    synUtils::getArch
    ucli::_loadResourceFile 0
    handleSimXLCommands
    handleSdcCommands
    if { [info proc ::fsdbDumpfile] == "" } {
        fsdb::_init
    }
    ucliCore::reset_std_disable_icl
    # enable once DVE is using stopTool
    # ucliCore::enable_SIGINT_check [ucliGUI::guiActive]
    ucliCore::enable_SIGINT_check 0
    if {!$ucliCore::nativeUcliMode || ![catch {synUtils::validateCmdToRun "call"}]} {
        catch { cbug::tool_has_started }
    }

    # Following is just for internal regression testing
    # This will enable dumping by default to catch issues in regression
    if { [info exists ::env(ENABLE_DUMPING)] } {
        if { ( $::env(ENABLE_DUMPING) != "") } {
            if { [info exists ::env(ENABLE_DUMPING_VERBOSITY)] } {
                puts "Dumping with level = $::env(ENABLE_DUMPING)"
            }
            catch { synopsys::dump -add / -depth $::env(ENABLE_DUMPING) }
        } else {
            # Always only dump two levels by default
            if { [info exists ::env(ENABLE_DUMPING_VERBOSITY)] } {
                puts "Dumping with level = 2"
            }
            catch { synopsys::dump -add / -depth 2 }
        }
    }

    if { [info exists ::env(FIND_ALL_UCLI_TESTS)] } {
        if { [info exists ::env(VCS_REGR_TESTNAME)] } {
            set fname $::env(VCS_REGR_TESTNAME)
            exec mkdir -p $::env(HOME)/ucli.tests/$fname
            exec echo t > $::env(HOME)/ucli.tests/$fname/tag
        }
    }
    if { [info exists ::env(TEST_UCLI_SLAVE_MODE_VERBOSE)] } {
        if { $synUtils::ucliSlaveMode } {
            puts "Running in slave mode"
        }
    }
    ;#  ONLY for regression testing. Enables profiling in any regression (test)  run
    ;#      catch { if {! $stat::on } {
    ;#                stat::set_callbacks add
    ;#              }
    ;#            set stat::on 1
    ;#            stat::filelog_enable ""
    ;#      }

    if { $ucliCore::nativeUcliMode == 0 } {
        set ucliCore::_procs_list [info procs ::*]
    }
    set ucliCore::_vars_list [info globals]

    reverse::afterSimulationStart
}


proc ucliCore::open_input_fifo { fifo } {
    variable tool
    variable subjob

    if { $ucliCore::nativeUcliMode } {
        ;# Print a suitable error message and return
        return
    }

    ;# note: this routine is called by a fileevent callback,
    ;# don't return an error here or "bgerror" will be invoked.

    set tool(_in) $fifo

    if { ! [file exists $tool(_in)] } {
        synUtils::ucliMsgReportWarn UCLI-037 $tool(path) $tool(_in)
        set ucliCore::tool(init) 1  ;# so we don't hang
        return
    }

    ;# open our end of the fifo
    if { [ catch { open $tool(_in) w } subjob ] } {
        synUtils::ucliMsgReportWarn UCLI-038 $tool(_in) $subjob
        unset subjob
        return
    }

    fconfigure $subjob -buffering none

    # delete the fifo once connected
    catch { file delete $tool(_in) }
}

;#
;# remove any leftover fifo's created by this user
;#
proc ucliCore::fifo_cleanup {} {
    global env

    if { $ucliCore::nativeUcliMode } {
        ;# Print a suitable error message and return from the function
        return
    }

    if { [info exists env(TMPDIR)] } {
        set tmpdir $env(TMPDIR)
        regsub -- {/$} $tmpdir {} tmpdir  ;# remove trailing slash
    } else {
        set tmpdir "/tmp"
    }

    ;# When tool startup is successful, fifo's are deleted as soon
    ;# as ucli and the tool have established communication.  If a
    ;# fifo is older than a minute it's probably a stray, but to
    ;# be safe we'll only delete fifo's older than an hour.

    set one_hour_ago [expr [clock seconds] - 60 * 60]

    set filelist [glob -nocomplain ${tmpdir}/\[0-9\]*.std{in,out}]

    ;# new format adds user's login name to reduce collisions
    if { [info exists ::env(LOGNAME)] } {
        lappend filelist \
                [glob -nocomplain ${tmpdir}/${::env(LOGNAME)}.\[0-9\]*.std{in,out}]
    }

    foreach fn $filelist {
        if { [file owned $fn] && ( [file atime $fn] < $one_hour_ago ) } {
            catch { file delete $fn }
        }
    }
}

#
# ucliCore::start_cbug <path-to-cbug> <path-to-tool> <pid>
#
proc ucliCore::start_cbug { cbugPath toolPath pid { extra_args {} } } {
    variable focus
    variable state
    variable subjob_cbug
    variable tool
    variable cbug_mode
    variable ucTrace
    variable cbug_active

    if { $ucTrace>=1 } { puts " uc::start_cbug - $cbugPath $toolPath $pid $extra_args" }

    set tool(dirPath_cbug) [file dirname $cbugPath] ;# dir name to tool exe
    set tool(exeName_cbug) [file tail $cbugPath]    ;# name of tool exe
    set old_iclState $ucliCore::iclState
    set ucliCore::iclState "B"

    if { [catch { open "| $cbugPath $toolPath $pid $extra_args 2>@stdout" r+ }  subjob_cbug] } {
        _handleData "Error starting '$cbugPath' correctly ($subjob_cbug)"
    }

    # focus and state don't because CBug will initially continue
    # running the tool. But change focus temporarily until init is done
    set cbug::attaching 1
    set tool(PID_CBUG) [ pid $subjob_cbug ]
    set tool(init_cbug) 0
    set tool(blocking) 1
    array unset cbug_mode

    #  Only need -blocking because using [read], and
    #  olny because we are looking for a prompt...
    fconfigure $subjob_cbug -buffering line -blocking 0

    #  Only need *readable* fileevents, but must have on all data sources
    fileevent $subjob_cbug readable [list ucliCore::_getsub $subjob_cbug]
    if { [info exists ::env(VCS_UCLI_STDIN_BLOCKING)] || [info exists ::env(VCS_UCLI_VERA_LSF)] } {
        fconfigure stdin -buffering line -blocking 1
    } else {
        fconfigure stdin -buffering line -blocking 0
    }

    ucliCore::vwait ucliCore::tool(init_cbug)
    set ucliCore::expect_cbug_eof 0
    set tool(blocking) 0
    set ucliCore::iclState $old_iclState
    set cbug::attaching 0

    if {[info exists ::env(CBUG_DISABLE_HDL_IN_C)] && ! [cbug::is_puresc]} {
        cbug::enable_hdl_in_c 0
    }

    # init_cbug: -=cbug not running  0=during init
    #            1=running           2=failed during init
    if { $tool(init_cbug)==1} {
        if { [info commands setVerdiAttachable] != "" } {
            setVerdiAttachable 0
        }

        cbug::registerCmds
        set cbug_active 1
        # Notify the ICL processing code that cbug is running and to allow
        # commands such as step/next.
        catch {synUtils::sendTool _icl_cbugActive 1}
        if { [cbug::hdl_in_c_enabled] } {
            synUtils::sendTool -cbug _icl_valueGet cbug_icl_set_interactive_async() "" "" "" "" "0" "0"
        }
        cbug::add_PLI_info
    } else {
        puts "CBug could not be started"
        set cbug_active 0
    }
    cbug::cbug_has_started
    if {$ucTrace >= 2} { puts "  ucli::start_cbug done" }
    return
}

;#
;# Stop CBug - disconnect CBug from simulation
;#
;# mode = detach : detach just CBug but keep simv, transfer
;#        control to tool, use proper ICL communication
;# mode = async :  get rid of CBug and simv at all cost,
;#        no more ICL communication, just terminate right now
;# mode = finish : shut-down simulation in proper fashion
;#        such that files can be closed, coverage data
;#        is saved etc: use _icl_finish
;#
proc ucliCore::stop_cbug { mode } {
    variable cbug_active
    variable tool

    switch -glob -- $mode {
        detach {}
        async {}
        finish {}
        ;# unknown cbug mode
        default { return -code error [synUtils::ucliMsgReport UCLI-024 $mode] }
    }

    if { ! [ ucliCore::cbugActive ] } {
        # nothing to be done, CBug is not attached
        return {}
    }

    set old_state [synEnv::getValue state]

    if { $mode=="async" } {
        set pid [ucliCore::getToolPID_CBUG]
        set ucliCore::cbug_active 0
        set ucliCore::expect_cbug_eof 1
        exec kill $pid
        cbug::hasFinished
        if { $old_state=="stopped" } {
            synEnv::setValue state "stopped"
        } else {
            synEnv::setValue state "tool"
        }
        return {}
    }
    if { [synEnv::hasFataled] 
        && ! [reverse::executingReverseCommand] 
        && ! [checkpoint::executingRewind] } {
        # shutdown after simv has crashed: CBug will answer,
        # expect nothing from tool. To avoid race condition, first
        # cut channels to tool, then shut-down CBug.
        set ucliCore::expect_cbug_eof 1
        synUtils::sendTool -cbug _icl_finish
        cbug::hasFinished
        catch { _closeTool }
        synEnv::setValue state "terminated"
        set ucliCore::state ""
        set ucliCore::focus ""
        return {}
    }

    if { $mode=="finish" } {
        if {! [ucliCore::cbugActivePoint]} {
            return [ucliCore::stop_cbug_ detach]
        }
        set ucliCore::expect_cbug_eof 1
        synUtils::sendTool -tool _icl_finish
        set pid [ucliCore::getToolPID_CBUG]
        set ucliCore::cbug_active 0
        exec kill $pid
        cbug::hasFinished
        synEnv::setValue state "terminated"
        return {}
    }


    ;# mode==detach :
    ;# Goal is to transfer control from CBug back to the tool.
    ;# These mechanismns are used:
    ;# * Activate HDL line callback:
    ;#   CBug1 will trigger this with a call from gdb.
    ;#   Note that this apporach will not work if pureSC or if HDL
    ;#   has no line call back (e.g. vcs -debug).
    ;# * set time breakpoint on next possible time
    ;#   (current time+time resolution). This is triggered from
    ;#   here. The time BP may not be reached if the line callback
    ;#   fired first, therefore it is removed here after the detach.

    ucliCore::setFocus cbug;

    if { [cbugActivePoint] } {
        if {[catch watch::createTimeBPatNextPossibleTime err]} {
            return -code error [synUtils::ucliMsgReport UCLI-CBUG-DETACH-2 $err]
        } else {
            set time_bp $err
            if {[cbug::is_puresc]} {
                if {[synopsys::call +cbug dlsym_read_int=sc_snps_request_to_use_pthreads]} {
                    return -code error [synUtils::ucliMsgReport UCLI-CBUG-DETACH-3]
                } else {
                    puts [synUtils::ucliMsgReport UCLI-CBUG-DETACH-1]
                }
            }
        }
        # "cbug" state = tool is running and we are stopped
        # in C code. We send _icl_finish to CBug but the response
        # will come from the tool because gdb does a detach and
        # the tool continues to run. However, we will get an eof from
        # CBug which (in _stopService) tends to have the same effect
        # as a response. The order of both responses is not
        # deterministic due to independant processes. Solve this
        # by setting the CBug status to off even before the
        # _icl_finish is sent out. Also make sure that processing
        # of eof does not interfere with any other running command
        # or the next CBug attach
        synEnv::setValue state "running"
        set ucliCore::expect_cbug_eof 1

        # CBug may force a stop in the simulation with a SIGINT,
        # this confused the SIGINT check routine, so better disable
        # it
        enable_SIGINT_check 0
    }

    if { [reverse::executingReverseCommand] || [checkpoint::executingRewind] } {
        ucliCore::cbugMode reversible on
        catch { synEnv::unsetValue hasFataled }
    }

    synUtils::sendTool -cbug _icl_finish

    cbug::hasFinished

    if { [info commands setVerdiAttachable] != "" } {
        setVerdiAttachable 1
    }

    if { $old_state=="stopped" } {
        synEnv::setValue state "stopped"
    } else {
        synEnv::setValue state "tool"
    }
    if {[cbug::is_puresc]} {
        cbug::_puresc_stopped_outside_cbug_domain
    }
    if {[info exists time_bp]} {
        catch { stop -delete $time_bp }
    }

    return {}
}

#
# Same as ucliCore::stop_cbug but can be called with extra argument (they are ignored, though)
# This function is reached by call-backs of finish and restart
#
proc ucliCore::stop_cbug_ { args } {

    return [ucliCore::stop_cbug [lindex $args 0]]
}

package require help

;# -----------------------------------------------------------
;#  synopsys::restart initialization routines
;# -----------------------------------------------------------
namespace eval restart {
    proc _init { } {
    }
}

namespace eval restart { _init }   ;# force initial settings

;# -----------------------------------------------------------
;#  Start initialization routines
;# -----------------------------------------------------------
namespace eval start {
    proc _init { } {
    }
}


namespace eval start { _init }   ;# force initial settings

#-----------------------------------------------------------------
#  Man/help for 'start' and 'restart'
#-----------------------------------------------------------------

helpdoc set {synopsys::start} {
    brief { Start tool execution }
    usage {
        start <toolname> [cmd line options]   ;# start tool execution
    }
    description {
        Normally the start command will reset config values
        to their default state.  Use "config reset off" to
        prevent start from resetting your configuration.
    }
    examples {
        start simv
        start simv -l sim.log      ;# create log file 'sim.log'
        start simv -a sim.log      ;# append to log file 'sim.log'
        start simv -k sim.key      ;# create command file 'sim.key'
    }
}

helpdoc set {synopsys::restart} {
    brief { Restart tool execution; UCLI will return to time zero with previous settings }
    usage {
        restart  ;# restart tool execution, and keep the config setting and breakpoints
    }
    examples {
        restart
    }
}

helpdoc set {synopsys::start_verdi} {
    brief { Start Verdi from UCLI prompt }
    usage {
        start_verdi [-verdi_opts <verdi_opts_str>] [-sx|-ultra]
                    <verdi_opts_str> contains the Verdi used options 
    }
    examples {
        start_verdi -verdi_opts "-sv test.sv" -sx
    }
}

helpdoc set {synopsys::detach_sim} {
    brief { Detach simv from Verdi and go back to UCLI }
    usage {
        detach_sim [-run] [-abort_script]
                   [-run] executes 'run' command after detaching simv from Verdi and back to UCLI prompt
                   [-abort_script] aborts the rest commands in the script file which is running when Verdi attaches simv
    }
    examples {
        detach_sim -run -abort_script
    }
}

helpdoc set {synopsys::dtl_load} {
    brief { Load dynamic test (DTL) object; UCLI function to replace direct Verilog function call "call \$dtl_load" }
    usage {
        dtl_load ;# Loads the -dynamic_tb test object and registers included UVM classes in the factory.
    }
    examples {
        dtl_load
    }
}

proc ucliCore::pre_work_before_verdi_init {} {
    variable detach_resume_config_cmd
    ;# create command to resume config after detaching Verdi
    set detach_resume_config_cmd ""
    append detach_resume_config_cmd "config ckptfsdbcheck [config ckptfsdbcheck]\n"
    append detach_resume_config_cmd "config endofsim [config endofsim]\n"
    append detach_resume_config_cmd "config onfail [config onfail]\n"
    append detach_resume_config_cmd "config stepintotblib [config stepintotblib]\n"
    ;# add a LogFile for Verdi if simv starts without -l
    if { [senv logFilename] == "" } {
        append detach_resume_config_cmd "set synopsys::env(logFilename) \"\""
        set synopsys::env(logFilename) "sim.log"
    }
}

;#  Close any tools that were start under this UCLI session
proc ucliCore::_closeTool {} {
    variable tool
    variable subjob
    variable subjobOut
    variable ucTrace
    global errorInfo

    ;# hide any spurious errors generated by this routine
    set ei $errorInfo

    # close the existing channels connected to the tool
    if { [info exists subjob] && [catch { close $subjob } res] } {
        if {$ucTrace>=2} { puts "  Failed to close 'subjob'; res == '$res'" }
    }
    if { [info exists subjobOut] && [catch { close $subjobOut } res] } {
        if {$ucTrace>=2} { puts "  Failed to close 'subjobOut'; res == '$res'" }
    }

    #  clean up variables
    if { [info exists subjob] } { unset subjob }
    if { [info exists subjobOut] } { unset subjobOut }

    ;# delete named fifo's
    if { [info exists tool(_in)] } {
        catch { file delete $tool(_in) }
    }
    if { [info exists tool(_out)] } {
        catch { file delete $tool(_out) }
    }

    ;# disable the child killing in a purify/purecov run
    set pure 0
    if { [info exists ::env(SYSC_USE_PURIFY)] } {
        set pure $::env(SYSC_USE_PURIFY)
    }
    if { $pure == 0 && [info exists ::env(SYSC_USE_PURECOV)] } {
        set pure $::env(SYSC_USE_PURECOV)
    }
    if { $pure == 0 && [info exists ::env(SYSC_USE_GCOV)] } {
        set pure $::env(SYSC_USE_GCOV)
    }

    if { [info exists tool(PID)] && $pure == 0 } {
        set count 0
        set countLimt 1
        if { [info exists ::env(SNPS_VCS_INTERNAL_READ_ONLY_DAIDIR_CSRC)] } {
            set countLimt 5
        }
        set file [file join /proc $tool(PID) status]
        while { [file exists $file ] } {
            after 100
            incr count
            if { $count > $countLimt } {
                catch { exec kill -9 $tool(PID) } prob
                break
            }
        }
    }

    set ucliCore::iclState "P"
    array unset tool PID
    array unset tool response
    array unset tool _in
    array unset tool _out
    after 500 set tool(init) 0 ;# give init=1 time to register

    set errorInfo $ei

    return
}


;#
;#  Scan for '-ucli' and convert it to '-uclimode'
;#   (should never see '-ucli' at this level.)
;#
proc ucliCore::_scanForUCLI { argList } {

    set index [ lsearch $argList "\-ucli" ]
    if { $index >= 0 } {
        set tArgs $argList
        set argList [lrange $tArgs 0 [ expr $index - 1 ]]
        append argList " \-uclimode " [lrange $tArgs [ expr $index + 1 ] end]
    } else {   ;# scan for '-uclimode' ; append if not there
        set index [ lsearch $argList "\-uclimode" ]

        ;# if '-uclimode' doesn't exist add it
        if { $index < 0 } {
            append argList " \-uclimode"
        }
    }
    return $argList
}


;#
;#  Scan for '-toolIn' or '-toolOut' on the command line
;#  If it exists add entry in 'tool' array
;#
proc ucliCore::_scanForToolFile { type searchStr argList } {
    variable tool
    variable ucTrace

    ;# a single argument was passed in; strip off the extra braces
    if { [llength $argList] == 1 } { set argList [lindex $argList 0] }
    set index [ lsearch $argList $searchStr ]
    if { $index >= 0 } {
        set tArgs $argList
        set argList [lrange $tArgs 0 [ expr $index - 1 ]]
        set fname [ lindex $tArgs [ expr $index + 1 ] ]
        append argList " " [lrange $tArgs [ expr $index + 2 ] end]

        # check if valid filename (not another cmd line option)
        set char [string index $fname 0]
        if { [string equal $char "-" ] } {
            ;#no file found warning for start cmd.
            synUtils::ucliMsgReportWarn UCLI-025 $searchStr $searchStr

            # re-set command line options
            set argList [ linsert $argList $index $fname ]
            return 0
        }

        # ensure file exists (and is not a directory)
        if { ! [ _fileExists $fname ] } {
            return -code error [synUtils::ucliMsgReport UCLI-026 "-tool$type" $fname]
        }

        # store important info
        set tool(_$type) $fname
        if { $ucTrace } { puts "_connect array get tool '[array get tool]'" }
    }
    return $argList
}

proc ucliCore::_findFileWithPath { fname } {
    if { ![info exists ::env(PATH)] } { return "" }
    if { [string equal [string index $fname 0] "/"] } { return "" }

    ;# try the find the file with dirname in env(PATH) and env(PWD)
    set alist [split $::env(PATH) :]
    if { [info exists ::env(PWD)] } {
        lappend alist $::env(PWD)
    }

    foreach dir $alist {
        set fullname [file join $dir $fname]
        if { [file exists $fullname] && ![file isdirectory $fullname] } {
            return $fullname
        }
    }
    return ""
}

proc ucliCore::_scanForToolExe { argList } {
    variable tool

    ;# a single argument was passed in; strip off the extra braces
    if { [llength $argList] == 1 } { set argList [lindex $argList 0] }
    set index [ lsearch $argList "-toolexe" ]
    if { $index >= 0 } {
        set tArgs $argList
        set argList [lrange $tArgs 0 [ expr $index - 1 ]]
        set fname [ lindex $tArgs [ expr $index + 1 ] ]
        append argList " " [lrange $tArgs [ expr $index + 2 ] end]

        # check if valid filename (not another cmd line option)
        set char [string index $fname 0]
        if { [string equal $char "-" ] } {
            ;# no file warning
            synUtils::ucliMsgReportWarn UCLI-039 "-toolexe" "-toolexe"

            # re-set command line options
            set argList [ linsert $argList $index $fname ]
            return $argList
        }

        # ensure file exists (and is not a directory)
        if { ! [ _fileExists $fname ] } {
            set found_name [_findFileWithPath $fname]
            if { ![string equal $found_name ""] } {
                set fname $found_name
            } else {
                return -code error [synUtils::ucliMsgReport UCLI-026 "-toolexe" $fname]
            }
        }

        # store path to the tool
        set tool(path)    $fname
        set tool(dirPath) [file dirname $fname]
        set tool(exeName) [file tail $fname]
    }
    return $argList
}

;#  Does the file exist?
;# 'type' is one of 'in' or 'out'
proc ucliCore::_fileExists { name } {

    # is the name a file/directory?
    if { [ file isdirectory $name] } {
        synUtils::ucliMsgReportWarn UCLI-040 $name
        return 0
    }
    if { ! [ file exists $name] } { return 0 }

    # found a valid file
    return 1
}

proc ucliCore::_scanForSystmeCRun { ta } {
    upvar 1 $ta toolArgs
    set scArgs {}
    set index 0
    set idx [ lsearch $toolArgs "\-systemcrun" ]
    while { $idx >= 0 } {
        incr index $idx
        set restArgs [ lrange $toolArgs [expr $index+1] end ]
        set tail [ lsearch $restArgs "\-verilogrun" ]
        set vhrun [ lsearch $restArgs "\-vhdlrun" ]
        if { $tail == -1 || ($vhrun >= 0 && $vhrun < $tail) } {
            set tail $vhrun
        }
        if { $tail == -1 } {
            set tail end
        } else {
            incr tail $index
        }
        set scArgs [ concat $scArgs [lrange $toolArgs $index $tail] ]
        set toolArgs [ lreplace $toolArgs $index $tail ]
        set idx [ lsearch [lrange $toolArgs $index end] "\-systemcrun" ]
    }
    return $scArgs
}

;#
;#  Scan for '-uciidebug' on the command line
;#  If it exists turn on ICL tracing
;#
proc ucliCore::_scanForUcliDebug { toolArgs } {

    set index [ lsearch $toolArgs "\-uclidebug" ]

    if { $index >= 0 } {
        set nexti [expr $index + 1]
        set nextarg [lindex $toolArgs $nexti]
        if [regexp -- {^[0-9]+$} $nextarg] {
            ;# have "-uclidebug <level>"
            _traceICL $nextarg
            set tArgs $toolArgs
            set toolArgs [lrange $tArgs 0 [ expr $nexti - 1 ] ]
            append toolArgs " " [lrange $tArgs [ expr $nexti + 1 ] end]
        } else {
            ;# have just "-uclidebug", default level is the max level
            _traceICL 4 ;# assuming 4 is the max level... for now
        }
        set tArgs $toolArgs
        set toolArgs [lrange $tArgs 0 [ expr $index - 1 ] ]
        append toolArgs " " [lrange $tArgs [ expr $index + 1 ] end]
    } else {
        _traceICL 0
    }
    return $toolArgs
}


;#
;#  Scan for '-rawICLout' on the command line
;#  If it exists open a file to write out raw ICL commands
;#
proc ucliCore::_scanForRawICLOut { searchStr twoArgs argList } {

    ;#set index [ lsearch $argList "\-rawICLout" ]
    set index [ lsearch $argList $searchStr ]
    if { $index >= 0 } {
        set tArgs $argList
        set argList [lrange $tArgs 0 [ expr $index - 1 ]]
        if { $twoArgs } { set fname [ lindex $tArgs [ expr $index + 1 ] ] }
        append argList " " [lrange $tArgs [ expr $index + 2 ] end]

        if { $twoArgs } {
            # check if valid filename (not another cmd line option)
            set char [string index $fname 0]
            if { [string equal $char "-" ] } {
                synUtils::ucliMsgReportWarn UCLI-039 "-rawICLout" "-rawICLout"

                # re-set command line options
                set argList [ linsert $argList $index $fname ]
                return 0
            }

            # unable to open and write to file
            if { ! [ _verifyFileOk $fname ] } {
                puts "Ignoring '-rawICLout' command line option"
            }
        }
    }
    return $argList
}

;#
;# Remove searchStr from argList.
;# num specifies the number of args to remove.
;#
proc ucliCore::_scanForFlag { searchStr num argList { mode -exact } } {
    set index [lsearch $mode $argList $searchStr]
    if { $index >= 0 } {
        set head [lrange $argList 0 [expr $index - 1]]
        set index [expr $index + $num]
        set tail [lrange $argList $index end]
        set argList [concat $head $tail]
    }
    return $argList
}

;#
;# Set some additional synopsys::env values
;#
proc ucliCore::_setupSimArgs { toolArgs } {
    variable tool

    ;# verify these vars have been set already
    if { ![info exists tool(dirPath)] || ![info exists tool(exeName)] } {
        return -code error \
                [synUtils::ucliMsgReport UCLI-006 "ucliCore::_setupSimArgs $toolArgs"]
    }

    ;# remove internal flags
    set toolArgs [ _scanForFlag "\-pid" 2 $toolArgs ]
    set toolArgs [ _scanForFlag "\-toolargs" 1 $toolArgs ]
    set toolArgs [ _scanForFlag "\-uclimode" 1 $toolArgs ]

    set tool(args) $toolArgs
}

;#
;# expose internal values ... put into synopsys::env array
;#
proc ucliCore::setSimArgs {} {
    variable tool

    synEnv::setValue simArgs $tool(args)
    synEnv::setValue simName $tool(exeName)
    synEnv::setValue simPath $tool(dirPath)
}

;#
;#  verify if a file name:
;#    is not a directory
;#    doesn't already exist
;#
proc ucliCore::_verifyFileOk { name } {
    variable ucICLout
    variable ICL_chanOut
    variable ucTrace

    # is the name a file/directory?
    if { [ file isdirectory $name] } {
        synUtils::ucliMsgReportWarn UCLI-039 "-rawICLout" "-rawICLout"
        return 0
    }

    # does the file exist already?
    if { [ file exists $name] } {
        synUtils::ucliMsgReportWarn UCLI-041 $name

        ;#set fullext [ file extension $name]
        ;#set ext [string trimleft $fullext "."]
        ;## is the extention a number?
        ;#if { [ string is integer -strict $ext] } {
        ;#    # yes; increment and try to open
        ;#    incr ext
        ;#}
        return 0
    }

    # attempt to open file
    set errorCode ""
    if { [ catch { open $name w } result ] } {
        set myStr [lindex $errorCode 2]
        set errStr [ join $myStr " "]
        synUtils::ucliMsgReportWarn UCLI-042 $name $errStr
        puts $msg
        return 0
    } else {
        if { $ucTrace>=2 } { puts "  Opened file '$name' on channel '$result'"}
        set ICL_chanOut $result
        set ucICLout 1
    }

    # file is opened for writing ICL
    return 1
}

;#
;#  Scan for a particular string (contained in 'searchStr')
;#  Test the number of arguments associated with the command
;#  indicated by 'twoArgs'.
;#  Store the argument specified in the envArray under the
;#  'envElement'.
;#  Lastly, return the modified argList removing the command
;#  line argument and any associating arguments.
;#  Example: simv -s -l design.log ==> simv -s
;#
;# 'twoArgs' is either 0 or 1
;# 'scanMode' is 0: scan first matched
;#               1: scan last matched
;#              -1: scan all matched to remove
;#  Example: simv -l 1.log -l 2.log ==> generate 2.log only
proc ucliCore::_scanFor { searchStr twoArgs envElement argList {scanMode 0}} {
    variable resetSeq

    set index [ lsearch $argList $searchStr ]
    if { $index >= 0 } {
        if { $scanMode != 0 } {
            while {[set id [ lsearch -start [expr $index + 1] $argList $searchStr ]] >= 0} {
                if { $scanMode == -1 } {
                    set tArgs $argList
                    set argList [lrange $tArgs 0 [ expr $index - 1 ]]
                    if { $twoArgs == 0 ||
                        [string index [lindex $tArgs [expr $index + 1]] 0] == "-" } {
                        append argList " " [lrange $tArgs [ expr $index + 1 ] end]
                        set index [expr $id - 1]
                    } else {
                        append argList " " [lrange $tArgs [ expr $index + 2 ] end]
                        set index [expr $id - 2]
                    }
                } else {
                    set index $id
                }
            }
        }

        set tArgs $argList
        set argList [lrange $tArgs 0 [ expr $index - 1 ]]
        if { $twoArgs } {
            set option [ lindex $tArgs [ expr $index + 1 ] ]
            ;# args of 'simv -do ""': -do -pid <pid>
            ;# args of 'simv -do "" -l a.log': -do -l a.log -pid <pid>
            ;# "-pid" or "-l" should not be considered as the doFilename of "-do"
            ;# set it to ""
            if {[string index $option 0] == "-" } {
                synEnv::setValue $envElement ""
                append argList " " [lrange $tArgs [ expr $index + 1 ] end]
                return $argList
            }
            append argList " " [lrange $tArgs [ expr $index + 2 ] end]
        } else {
            append argList " " [lrange $tArgs [ expr $index + 1 ] end]
        }

        # store the element in the designated synEnv element; assuming 2 args
        if { $twoArgs } {
            if { $resetSeq == 1 && [string match $envElement "inputFilename"] } {
                return $argList
            }
            synEnv::setValue $envElement $option
        }
    }
    return $argList
}

;#
;# Display readline cmd help
;#
proc ucliCore::readline_help {} {
    set help ""
    foreach line {
        "The readline command loads the \"tclreadline\" package and then goes"
        "into a readline command loop.  Use Ctrl-d to exit the read loop."
        ""
        "If a proc named \"readline_prompt\" exists, readline will use that"
        "for the prompt. The proc should return a prompt string, for example,"
        ""
        "   proc ::readline_prompt {} { return \"\[senv time\]> \" }"
        ""
        "Readline history is kept in \$HOME/.synopsys_ucli_history."
        ""
        "The tclreadline package is not provided by Synopsys, but versions"
        "are freely available on the web.  Add the tclreadline installation"
        "directory to the the tcl \"auto_path\" variable before using the"
        "readline command."
    } {
        append help "    $line\n"
    }
    return $help
}

;#
;# Load tclreadline package and go into readloop where we
;# read and eval commands.
;# Readline should only be called interactively, not from scripts,
;# since it blocks until ctrl-d is entered.
;#
proc readline { args } {
    variable ucliCore::use_readline
    variable ucli::loadingResourceFile

    if { [llength $args] } {
        return [ucliCore::readline_help]
    }

    if { [info exists use_readline] && $use_readline } {
        return              ;# already in readline loop
    }

    ;# Don't allow resource file or tool will never finish the init sequence
    if { $loadingResourceFile != "" } {
        ;# Ignore readline
        synUtils::ucliMsgReportWarn UCLI-028 $loadingResourceFile
        return
    }

    if { [ucliGUI::guiActive] } {
        ;#readline not supported
        return -code error [synUtils::ucliMsgReport UCLI-027]
    }

    set history_file $::env(HOME)/.synopsys_ucli_history

    if { ! [info exists use_readline] } {
        ;# first time through
        if { [catch { package require tclreadline } result] } {
            ;#Tcl package not found
            return -code error [synUtils::ucliMsgReport UCLI-029 $result $::autopath]
        }

        ;# load previous history file.  readline history is accessable
        ;# using the up-arrow key, but it doesn't appear in the tcl
        ;# 'history' listing.
        catch { ::tclreadline::readline initialize $history_file } result

        ;# use eofchar (ctrl-d) to exit readline loop
        ::tclreadline::readline eofchar {
            set use_readline 0
            puts ""
        }
    }
    set use_readline 1

    ;# if user hasn't defined a prompt, do that now
    if { [info command ::readline_prompt] == "" } {
        proc ::readline_prompt {} { return "(ucli) " }
    }
    set prompt1 ::readline_prompt
    proc ucliCore::readline_prompt2 {} { return "> " }
    set prompt2 ucliCore::readline_prompt2

    set cmd ""
    set p $prompt1

    while { $use_readline } {
        ;# read a line from the terminal
        append cmd [::tclreadline::readline read [eval $p]]
        if { ! [::tclreadline::readline complete $cmd] } {
            append cmd \n
            set p $prompt2
            continue
        }
        if { $cmd != "" } {
            if { $cmd == "quit" || $cmd == "exit" } {
                ;# save history file before we exit
                catch { ::tclreadline::readline write $history_file }
            }
            history add $cmd
            catch { namespace eval :: $cmd } result
            if { $result != "" } {
                puts $result
            }
            set cmd ""
        }
        set p $prompt1
    }

    catch { ::tclreadline::readline write $history_file } result
    return
}

;#
;#  Return the channel id that the tool is open on.
;#
proc ucliCore::getToolChannel {} {
    variable subjob

    return $subjob
}

proc ucliCore::dve_ctrlc {} {
    variable ctrlc
    set ctrlc 1
    synEnv::setValue state "stopped"
}

proc ucliCore::_exeName {} {
    variable tool
    if { [info exists tool(exeName)] } {
        set name "\"$tool(exeName)\""
    } else {
        set name "tool"
    }
    return $name
}

;#
;#  Process output from the tool
;#   (proc called when fileevent on tool or cbug channel fires)
;#
proc ucliCore::_getsub { channel } {
    variable readStdoutNB
    variable focus
    variable state
    variable subjob
    variable subjobOut
    variable subjob_cbug
    variable subjobOutput
    variable ucTrace
    variable tool
    variable subjob_cbug

    if { $ucliCore::nativeUcliMode } {
        ;#Print a suitable error message and retuyrn from the func
        return
    }

    if { $ucTrace>=2 } {
        puts "  ucliCore::_getsub($channel) - state=$state focus=$focus starting..."
    }
    if {$stat::on} {stat::begin {<icl response parser>}}

    #  end of file detected
    if { [eof $channel] } {
        if { $ucTrace>=3 } { puts "   ucliCore::_getsub($channel) - found eof" }

        # finish outputing remaining text
        if { $subjobOutput != "" } {
            _handleData $subjobOutput
        }

        if { [synUtils::hasError] } {
            set msg "[_exeName] failed to start or died unexpectedly"
            synUtils::parseUniqueResponse [synUtils::buildErrorResponse $msg]
        }
        if {$stat::on} {stat::end {<icl response parser>} $channel}
        return [_stopService $channel]
    }


    # FIXME: move crosstalk detection to _processLine after header+prefix are deteced
    # doing it here has the risk of outputting the warning only because some
    # text (non ICL message) is being processed from cbug
    # watch out for unexpected focus change
    set cross 0
    if {$focus=="cbug"} {
        if {! ([info exists subjob_cbug] && $channel==$subjob_cbug) } {
            set cross 1
        }
    }
    if {$focus=="tool"} {
        set cross 1
        if { [info exists subjob   ] && $channel==$subjob   } { set cross 0 }
        if { [info exists subjobOut] && $channel==$subjobOut} { set cross 0 }
    }
    if { $cross && [cbugActive] } {
        # FIXME enable again once moved the entire section
        #           puts "WARNING: Crosstalk (internal error): received input from $channel although focus is $focus in state $state";
    }

    if { $ucTrace>=3 } { puts "   ucliCore::_getsub($channel) - post eof check..." }

    #  finish outputting any remaining text (if any)
    if { $subjobOutput != "" } {
        _handleData $subjobOutput
        set subjobOutput ""
    }

    if { $ucTrace>=3 } { puts "   ucliCore::_getsub($channel) - post finish output..." }

    #  read the incoming data
    set result 0
    while { $result != -1 } {
        set result [gets $channel partial]
        if { $result >= 0 } {
            _processLine $channel $partial
        } elseif { ($readStdoutNB == 1) && ([fblocked $channel] == 1) } {
            set subjobOutput [read $channel]
            if { $subjobOutput != "" } {
                set result -1
            }
        }
    }

    _handleData $subjobOutput
    set subjobOutput ""
    flush stdout

    #STL (shawn): here is where we detect a "go" code.type from the simulator.
    #The "go" code.type notifies Ucli that an external tool, i.e. a
    #tool not integrated with ICL, has continued the simulation.
    #Normally, Ucli only expects the simulation to continue in response
    #to a blocking Ucli command like "continue" or "step".
    #
    if {$synUtils::go==1} {
        synEnv::setValue state "running"
        synUtils::setGo 2
    }

    if {$synUtils::ran!=0} {
        synEnv::setValue state "stopped"
        synUtils::setRan 0
        synUtils::setGo 0
        synUtils::caughtStopStatus
    }
    if {$stat::on} {stat::end {<icl response parser>} $channel}

    return [eof $channel]
}

proc ucliCore::_debugICL { line msg } {
    set ln "'$line'"
    puts [format "==>>ICL     : %-30s // %s" $ln $msg]
}

proc ucliCore::setToolReadyMsg {} {
    variable ucTrace
    variable tool
    if { [info exists tool(ready)] } {
        array unset tool ready
    }
    if { $ucTrace>=2 } { puts "Last msg was \"[synEnv::getValue status]\"" }
    synEnv::setValue status "Ready"
}

proc ucliCore::execTclProc { args } {
    set thirdPartyCmd "[synUtils::getResult]"

    ;# create/delete command foo1
    namespace eval :: $thirdPartyCmd

    ;#add/remove command foo1 from help
    help::_thirdPartyHelp $thirdPartyCmd

    synUtils::clearResult
}

proc ucliCore::setTclPliExec {} {
    variable executedTclPli
    incr executedTclPli 1
}

proc ucliCore::resetTclPliExec {} {
    variable executedTclPli
    incr executedTclPli -1
}

proc ucliCore::getCTypeForStopWithEmptyCType {} {
    variable ucTrace
    set c_type ""
    # room for other icl cmds
    if { $ucliCore::cur_icl_cmd!=""} {
        switch -exact -- $ucliCore::cur_icl_cmd {
            _icl_next       { set c_type "next" }
            _icl_nextLimit  { set c_type "next" }
            _icl_step       { set c_type "step" }
            _icl_stepLimit  { set c_type "step" }
            _icl_stepSolver { set c_type "step" }
            _icl_continue   { set c_type "watch" }
            default         { set c_type "" }
        }
    }

    if { $ucTrace>=2 } {
        puts "   found stop with no code type, set to '$c_type' (last icl_cmd: '$ucliCore::cur_icl_cmd')"
    }
    return $c_type
}

;#
;#  Process a line of text from the tool
;#    find pre/post marker
;#    process text between markers
;#    allow general tool output to flow through
;#
proc ucliCore::_processLine { channel line } {
    variable tool
    variable ucTrace
    variable ucTraceICL
    variable state
    variable subjob
    variable subjob_cbug
    variable focus
    variable ctrlc
    variable tdata

    if {$ucTrace>=3} { puts "   uc::_processLine called with '$line'"}

    set is_cbug 0
    if {[info exists subjob_cbug] && $channel==$subjob_cbug } { set is_cbug 1 }

    # debug hook, not used in normal operation
    if {[info exists ucliCore::_processLine_cb]} {
        if {[$ucliCore::_processLine_cb $is_cbug]} { return }
    }

    ;# check for PRE marker
    ;# (the marker may be clubbed to the end of a line of simulation output)
    if { [regexp -- {^(.*)<b!@\#%&>$} $line matchvar simdata] } {
        if { $simdata != "" } {
            _handleData $simdata\n
        }
        if {$ucTraceICL>=4} { ucliCore::_debugICL $line "ICL begin-marker" }
        if {$tool(marker)} {
            puts "WARNING: out-of-sync PRE marker"
            if {$synUtils::comlog_on} { synUtils::comlog -print "<-- W: out-of-sync PRE marker" }
        }
        set tool(marker) 1
        set tool(response) ""
        set tool(partial) 0
        set tool(partialResp) ""
        set tool(text) ""
        set tool(nostop) 0

        update idle

        flush stdout

        ;# check for POST marker
    } elseif { [string equal "<e!@#%&>" $line] } {
        if {$ucTraceICL>=4} { ucliCore::_debugICL $line "ICL end-marker" }
        if {!$tool(marker)} {
            puts "WARNING: out-of-sync POST marker"
            if {$synUtils::comlog_on} { synUtils::comlog -print "<-- W: out-of-sync POST marker" }
        }
        set tool(marker) 0

        # check if 'tool(init)' sequence is complete from masterICL
        if { $tool(initseen) == 1 } {
            if {[info exists subjob_cbug] && $channel==$subjob_cbug } {
                set init_var init_cbug
            } else {
                set init_var init
            }
            set tool($init_var) 1
            ucliCore::setCurrentPoint
            set tool(initseen) 0
        }

        ucliCore::check_SIGINT_response

        update idle

        if { ! $tool(nostop) } {
            ;# Break the vwait set earlier, if we are here thru mhpi_ucliTclExec flow, get to the
            ;# proper tool(<integervar>) before resetting it, as we would have incremented executedTclPli
            ;# to support "sourc file.tcl" scenario.
            #ucliCore::breakWait
            set waitingVar $ucliCore::executedTclPli
            incr waitingVar -1
            if {![info exists tool($waitingVar)]} {
                set tool(blocking) 0
            } else {
                set tool($waitingVar) 0
            }
        }
        # gain focus, state in case we gave it up during a continue/handover/...
        # ignore nostop and similar responses since they do not leave out of 'running' state
        set icl_no_stop $tool(nostop)
        set stoppedRunning [_stopAfterRunning]
        if { !$icl_no_stop && ($focus=="" || $stoppedRunning) } {
            if { $is_cbug } { set focus cbug } else { set focus tool }
            if { $ucTrace>=3 } { puts "   regained focus to $focus" }
        }
        if { !$icl_no_stop && ($state=="running" || $stoppedRunning) } {
            if { $is_cbug } { set state cbug } else { set state tool }
            if { $ucTrace>=3 } { puts "   regained state to $state" }
        }

        # the last channel that send a complete message grabs the focus
        set tool(lastRespondingChannel) $channel

        # if channel is empty, set lastReposndingChannel to DVEPP
        # this var is used for logging purpose only
        if {[string length $channel]} {
            if { $ucTrace>=2 } { puts "   setting tool(lastRespondingChannel) to DVEPP" }
            set tool(lastRespondingChannel) "DVEPP"
        }

        ;#
        ;# In gui mode we need to clear the init/elaboration messages.
        ;# The clearing is delayed for a few seconds so DVE has time
        ;# run all of it's init commands before we clear the messages.
        ;#
        if { $tool(nostop) == 0 && [ucliGUI::guiActive] } {

            ;# delete any previously sheduled update
            if { [info exists tool(ready)] } {
                after cancel $tool(ready)
            }
            ;# schedule the proc to run later, ie, don't clear elab msgs too quickly
            set value [synEnv::getValue status]
            if { $value != "" && $value != "Ready" } {
                set tool(ready) [after 2000 ucliCore::setToolReadyMsg]
            }
        }

        ;# check for RESPONSE begin-marker
    } elseif { [string equal "<r!@#%&>" $line] } {
        if {$ucTraceICL>=4} { ucliCore::_debugICL $line "response begin-marker" }
        set tool(resp) 1
        reset_tdata

        ;# check for RESPONSE end-marker
    } elseif { [string equal "<!r@#%&>" $line] } {
        if {$ucTraceICL>=4} { ucliCore::_debugICL $line "response end-marker" }
        set tool(resp) 0

        ;# check c_type of a stop, and in case of "none", change to "next"
        if {  [lindex $tdata(resp) 0]=="stop" &&  [lindex $tdata(resp) 1]=="" } {
            set c_type [eval ucliCore::getCTypeForStopWithEmptyCType]
            lset tdata(resp)  1  $c_type
        }

        # Fix DID#9000342637: to avoid argument with ">" being treated as redirection
        # operator when calling procedure synUtils::do_response, replace it with
        # "\\062". In synUtils::do_response, revert it back.

        set tdata(result) [ string map {">" "\\062"} $tdata(result) ]

        set tool(response) \
                [synUtils::do_response $tdata(resp) $tdata(info) $tdata(msg) \
                $tdata(result) $tdata(message)]

        if { [string equal "init" [synUtils::getCodeType]] &&
            ![string equal "stop" [synUtils::getStateStatus]] } {

            if { $synUtils::Code(tool) != "" } {
                set toolName $synUtils::Code(tool)
                synUtils::storeICL $toolName [synUtils::getResult]
            }

            ;# don't toggle tool(init) flag yet, wait for POST marker
            set tool(initseen) 1

            if { [synEnv::getValue state] != "terminated" && !$is_cbug } {
                synEnv::setValue state "stopped" ;# change env(state) -> stopped
            }
        } elseif { [string equal "tcl_proc" [synUtils::getCodeType]] &&
            ![string equal "stop" [synUtils::getStateStatus]] } {

            ;# A user defined tcl command created by in pli or scsim lib.
            ;# See mhpi_ucliCreateCommand() in mhpi_user.h and vhdl-src/sim/mixedhdl/ucli/mhpi_ucli_cmds
            ;#
            ;# mhpi_ucliCreateCmd thirdPartyCmd = "proc foo1 {args} {uplevel 1 synopsys::call foo1 $args}"
            ;# mhpi_ucliDeleteCmd thirdPartyCmd = "rename foo1"

            ucliCore::execTclProc
        }  elseif { [string equal "tcl_command" [synUtils::getCodeType]] &&
            ![string equal "stop" [synUtils::getStateStatus]] } {

            ;# Once a tcl_command object is passed to tcl thru ICL response. The following steps are
            ;# performed here :
            ;# 1. Backup the currentfocus, iff we have reached here for the first time and not through nesting
            ;# 2. Set the focus to the tool.
            ;# 3. Incremented the function nexting counter, executedTclPli
            ;# 4. Create a new map entry too($executedTclPli), on this variable we will do vwaut later
            ;# 5. Reset tclInternalCmd falg to 1(meaning the cmd given to execute is tcl internal), if
            ;#    the cmd will need ICL to get executed, _sendTool proc will set it to 0
            ;# 6. Flag cmdfailed will be set to 0, assuming cmd will pass.
            ;# 7. Process the cmd thru eval function of tcl, if eval fails, a warning will be flashed
            ;#    and the cmdFailed will be set to true, also a dummy cmd will be given to ICL thru _sendtool
            ;#    to execute.
            ;# 8. In case the cmd is tclInternal, then also a dummy cmd will be given to tool to execute.
            ;# 9. Send the final handshake cmd PLI_TCL_CMD_DONE to tool, to close the loop of mhpi_ucliTclExec
            ;#    thru PLI.
            ;# 10. Finally decrement the function nexting counter executedTclPLI indicating the closure of
            ;#     mhpi_ucliTclExec.

            if { $ucliCore::executedTclPli == 0 } {
                set ucliCore::focusBeforePli $focus
            }
            set focus tool
            set xxx $synUtils::Code(msg)

            incr ucliCore::executedTclPli
            set tool($ucliCore::executedTclPli) 2
            set ucliCore::tclInternalCmd 1

            set cmdFailed 0

            set dummyTclCmd "DUMMY_TCL_CMD" ;#This command is intended to fail.

            set result "DummyResult"

            if [catch {eval $xxx} result] {
                if { $synUtils::Code(label) != "NOPRINT" } {
                    puts $result
                }
                set rtn [ ucliCore::_sendTool $dummyTclCmd ]
                set cmdFailed 1
            } elseif { $synUtils::Code(label) != "NOPRINT" } {
                puts $result
            }


            if { $ucliCore::tclInternalCmd == 1 && $cmdFailed == 0} { ;# As ICL is still waiting for a command
                set rtn [ ucliCore::_sendTool $dummyTclCmd ]
            }

            ;# limit the length of result to 512
            if {[string length $result] > 512} {
                set result [string range $result 0 511]
                ;# append right brace in case of unmatched open brace in $result
                set braceL [string first "\{" $result]
                if {$braceL != -1} {
                    set braceAcount 1 ;# number of unmatched left brace
                    for {incr braceL} {$braceL<512} {incr braceL} {
                        if {[string index $result $braceL]=="\{"} {
                            incr braceAcount
                        } elseif {[string index $result $braceL]=="\}"} {
                            incr braceAcount -1
                        }
                    }
                    while {$braceAcount > 0} {
                        append result "\}"
                        incr braceAcount -1
                    }
                }
            }
            set pliTclCmdDone "PLI_TCL_CMD_DONE {$result\nPLI_TCL_CMD_DONE_FINISH}"
            set rtn [ ucliCore::_sendTool $pliTclCmdDone ]

            flush stdout ;# Flush any message generated yet.

            incr ucliCore::executedTclPli -1

            if {$ucliCore::executedTclPli == 0 } {
                set focus $ucliCore::focusBeforePli
            }
        }
        ;# check for ENVIRONMENT VARIABLE begin-marker
    } elseif { [string equal "<n!@#%&>" $line] } {
        if {$ucTraceICL>=4} { ucliCore::_debugICL $line "senv begin-marker" }
        set tool(variable) 1

        ;# check for ENVIRONMENT VARIABLE end-marker
    } elseif { [string equal "<!n@#%&>" $line] } {
        if {$ucTraceICL>=4} { ucliCore::_debugICL $line "senv end-marker" }
        set tool(variable) 0
        if { [info exists tool(variables)] } {
            foreach {name value} $tool(variables) {
                synEnv::setValue $name $value
            }
            set tool(variables) {}
        }

        ;# trigger callbacks waiting for simulation to stop
        ucliCore::icl_response_cb

        ;# may have new scope info ... update if necessary
        if { $config::FollowActiveScope == 1 } {
            synEnv::activeIsCurrent
        }

    } elseif { [string equal "<k!@#%&>" $line] } {
        if {$ucTraceICL>=4} { ucliCore::_debugICL $line "message begin-marker" }
        set tool(message) 1

    } elseif { [string equal "<!k@#%&>" $line] } {
        if {$ucTraceICL>=4} { ucliCore::_debugICL $line "message end-marker" }
        set tool(message) 0

    } elseif { [string equal "<m!@#%&>" $line] } {
        if {$ucTraceICL>=4} { ucliCore::_debugICL $line "code.msg begin-marker" }
        set tool(msg) 1

    } elseif { [string equal "<!m@#%&>" $line] } {

        if {$ucTraceICL>=4} { ucliCore::_debugICL $line "code.msg end-marker" }
        set tool(msg) 0

    } elseif { [string equal "<i!@#%&>" $line] } {
        if {$ucTraceICL>=4} { ucliCore::_debugICL $line "info begin-marker" }
        set tool(info) 1

    } elseif { [string equal "<!i@#%&>" $line] } {
        if {$ucTraceICL>=4} { ucliCore::_debugICL $line "info end-marker" }
        set tool(info) 0

    } elseif { $tool(info) } {
        if {$ucTraceICL>=4} { ucliCore::_debugICL $line "info text" }
        append tdata(info) $line\n

    } elseif { $tool(msg) } {
        if {$ucTraceICL>=4} { ucliCore::_debugICL $line "code.msg text" }
        append tdata(msg) $line\n

    } elseif { $tool(message) } {
        if {$ucTraceICL>=4} { ucliCore::_debugICL $line "message text" }
        append tdata(message) $line\n

    } elseif { $tool(resp) } {
        if {$ucTraceICL>=4} {
            switch $tool(resp) {
                1 { ucliCore::_debugICL $line "status" }
                2 { ucliCore::_debugICL $line "code.type" }
                3 { ucliCore::_debugICL $line "code.label" }
                4 { ucliCore::_debugICL $line "code.tool" }
                default { ucliCore::_debugICL $line "result text" }
            }
        }
        if { $tool(resp) < 5 } {
            lappend tdata(resp) $line
        } else {
            if { $tool(resp) > 5 } {
                append tdata(result) \n
            }
            append tdata(result) $line
        }
        incr tool(resp)

    } elseif { $tool(variable) } {
        ;# Ignore active* within cbugtool state or change into cbugtool
        if { $state=="cbugtool" || ( $state=="cbug" && [info exists subjob_cbug] && $channel!=$subjob_cbug) } {
            if {$ucTraceICL>=4} { ucliCore::_debugICL $line "name-value pair ignored for cbugtool state" }
        } else {
            if {$ucTraceICL>=4} { ucliCore::_debugICL $line "name-value pair" }
            if { [regexp {^([^\s]+) (.*)$} $line match name value] } {
                if { $name == "pid" } {
                    set tool(PID) $value
                    synEnv::setValue pid $value
                } elseif { $name == "fifo" } {
                    open_input_fifo $value
                } elseif { $name == "ucliSVInitPrompt" } {
                    ucli::setUcliPrompt $value
                } elseif { $name == "activeLine" } {
                    ;# DVE Source window update keys off activeLine, put at end
                    set tool(variables) [concat $tool(variables) [list $name $value]]
                } else {
                    set tool(variables) [concat [list $name $value] $tool(variables)]
                }
            } else {
                puts "BAD env line: $line"
            }
        }
    } elseif { $tool(marker) } {
        ;# 'tool(marker) == 1' means met a premarker but not postmarker

        if {$ucTraceICL>=4} { puts "==>>ICL     : '$line'" }

        if { $line == "" } { return }

        puts "INTERNAL-ERROR: shouldn't be here: $line"
        return

        ;# regular tool output  -- pass thru
    } elseif { $ctrlc == 0 || $is_cbug } {
        if { $tool(init) || $line != "" } {
            _handleData $line\n
        } else {
            ;#puts "blank line - don't output anything!"
        }
    }

    ;#if {$ucTrace} { puts "uc::_processLine - about to RETURN" }
    return
}


;#  Time zero currentPoint to be the activePoint reported
;#  by the tool.
proc ucliCore::setCurrentPoint {} {
    synEnv::activeIsCurrent
    return
}


;#
;#  Single routine for tool output
;#
proc ucliCore::_handleData { data } {
    if {[reverse::reexecute]} {
        # Skip simulation output when executing reverse command or undo/redo.
        # Still print crash call stack or internal error messages, which
        # might happen during reverse execution (except the case when
        # simulation is already crashed by forward execution).
        if {!$reverse::startFromCrash_} {
            set crash [expr [string first "An unexpected termination has occurred" $data] >= 0]
            set assertionFailed [expr [string first "Assertion failed" $data] >= 0]
            set ucliInternal [expr [string first "UCLI-INTERNAL" $data] >= 0]
            if {$crash || $assertionFailed || $ucliInternal} {
                # To see the complete error message or call stack, we
                # need print all messages until the current reverse command is completed.
                set reverse::outputUntilCommandEnd_ 1 
            }
        }

        if {$data != "" && ($reverse::outputUntilCommandEnd_ \
                    || $reverse::traceOutput_)} {
            # Still print when tracing is enabled, so 
            # that tracing/logging from simv is possible.
            puts -nonewline $data
        }
        return
    }

    # debug hook, not used in normal operation
    if {[info exists ucliCore::_handleData_cb]} {
        if {[$ucliCore::_handleData_cb $data]} { return }
    }

    puts -nonewline $data
    return
}

proc ucliCore::Verify_Sim_Tool_Is_Attached { args } {
    variable subjob
    variable nativeUcliMode

    if { ![cbugActive] && ! [ info exists subjob ] && $nativeUcliMode == 0} {
        ;#No tool running
        return -code error [ synUtils::ucliMsgReport4SimStopped $args ]
    }
}

;#
;#  Send the converted text (e.g. ICL_command)
;#    to the Master ICL in the tool
;#  A response is expected in a finite amount of time
;#
proc ucliCore::_sendTool { args } {
    variable state                         ;# FX
    variable focus                         ;# FX
    variable subjob
    variable subjobOut
    variable subjob_cbug                   ;# FX
    variable tool
    variable ucTrace
    variable ucTraceICL
    variable ucICLout
    variable ICL_chanOut
    variable ctrlc
    variable iclState

    if { $ucliCore::nativeUcliMode ==1 } {
        ;#puts "Executing from synUtils sendTool"
        set rm_arg1 1

        if { [regexp {^(\:[^:]+\:)(_.*)} [lindex $args 0] a0 a1 a2] } {
            if {$a1==":CBug:"} { set tg -cbug } else {set tg -tool}
            set args [concat $tg $a2 [lrange $args 1 end]]
        }

        if { $args!="" } {
            # when extending this list, also check synUtils::_format_args
            switch -exact  -- [ lindex $args 0 ] {
                -active    { ; }
                -cbug      { ; }
                -tool      { ; }
                -active_first { ; }
                -tool_first_cbug_auto { ; }
                -tool_first { ; }
                -cbug_first { ; }
                default     { set rm_arg1 0 }
            }
        }
        if { $rm_arg1 } { set args [lrange $args 1 end ] }


        set iclCmd ""
        set iclArgs {}
        set options {}

        ;# a single argument was passed in; strip off braces surrounding braces
        if { [llength $args] == 1 } { set args [lindex $args 0] }

        if {[llength $args] == 1} {
            set iclCmd [lindex $args 0]
            set iclArgs {}
        } elseif { [string match "readn *" [lindex $args 0]] } {
            set iclCmd [lindex $args 1]
            set iclArgs [lrange $args 2 end]
        } else {
            set iclCmd [lindex $args 0]
            set options [lrange $args 1 end]
            set iclArgs $options

            # {take braces off around arguments}
            if {[llength $options] == 1} { set options [lindex $options 0] }

        }

        set iclArgs "$iclCmd $options"

        ;#if { $ucliCore::ucTraceICL } { synUtils::dumpIclDebug $iclArgs }
        if { $ucliCore::ucTraceICL } { synUtils::dumpIclDebug $iclArgs }
        set response [ myExecCurIclCmd $iclArgs ]
        if { $ucliCore::ucICLout } {
            puts $ucliCore::ICL_chanOut "$iclArgs"
            flush $ucliCore::ICL_chanOut
        }
        return $response
    }

    set ctrlc 0

    set iclCmd ""
    set iclArgs {}
    set options {}

    ;# a single argument was passed in; strip off braces surrounding braces
    if { [llength $args] == 1 } { set args [lindex $args 0] }

    if {[llength $args] == 1} {
        set iclCmd [lindex $args 0]
        set iclArgs {}
    } elseif { [string match "readn *" [lindex $args 0]] } {
        set iclCmd [lindex $args 1]
        set iclArgs [lrange $args 2 end]
    } else {
        set iclCmd [lindex $args 0]
        set options [lrange $args 1 end]
        set iclArgs $options

        # {take braces off around arguments}
        if {[llength $options] == 1} { set options [lindex $options 0] }

    }
    if  {$stat::on} {
        if { [ _commandCanChangeFocus $iclCmd $focus] } {stat::begin $iclCmd} else {stat::begin  [list $iclCmd $focus]}
    }

    ;#
    ;# check if this command is being called in DVE Post Process mode
    ;# now we handle few commands (e.g, drivers, loads) in PP mode with
    ;# help of mdb inteface to DVE
    ;#
    set ppmode [ucliGUI::canHandlePPModeCmd $iclCmd $options]
    if { ! $ppmode } {
        # produce clear error message for typical case: no cbug, no tool running
        ucliCore::Verify_Sim_Tool_Is_Attached "This"
        if { $ucTrace >=3 } { puts "   sending '$args' to the $focus" }
    }

    ;# The value of pli_tcl will finally determine whether we need to wait on
    ;# tool($executedTclPli) or normal tool(blocking), in case we have come here
    ;# thru mhpi_ucliTclExec flow, we would wait on tool($executedTclPli)
    set pli_tcl -1
    if { $ucliCore::executedTclPli > 0 && [info exists tool($ucliCore::executedTclPli)] } {
        if { $tool($ucliCore::executedTclPli) == 0 } {
            set tool($ucliCore::executedTclPli) 2
        }
        set pli_tcl $tool($ucliCore::executedTclPli)
    }

    set ucliCore::tclInternalCmd 0 ;# Flag is set to zero as the cmd is getting executed thru
    ;#tool and not completely by Tcl.

    if { [ucliCore::diagnostic_on] > 0 && $pli_tcl < 0 && $iclCmd != "PLI_TCL_CMD_DONE" } {
        if { $ucliCore::cur_icl_cmd != "" } {
            set emsg "ucliCore::sendTool : cmd '$args' starts while previous command "
            append emsg "'$ucliCore::cur_icl_cmd' has not yet finished"
            puts "INTERNAL ERROR: $emsg"
            if {$synUtils::comlog_on} { synUtils::comlog -print "E: $emsg" }
        }
        set ucliCore::cur_icl_cmd $args
    }
    if { $args != "EXEC_REASON_INTERACTIVE" } {
        set ucliCore::last_icl_cmd $args
    }

    # verify that not already blocking
    if { $tool(blocking) } {
        if { $ucTrace>=3 } {puts "   ==>already waiting for response -- PROBLEM!"}
        ;# puts "=====>>>> already waiting for response -- PROBLEM!"
    }

    # do not rely on value of previous response in case
    # command is aborted due to, for example, EOF/tool dies/...
    if { [info exists tool(response)] } {
        unset tool(response)
    }

    # prepare to block
    if { $ucliCore::executedTclPli <= 0 } {
        set tool(blocking) 1
    }
    if { $ucTrace >= 3 } {
        puts "   << BEFORE >> uc::sendTool - blocking set to '$tool(blocking)'"
    }

    if { ! $ppmode } {

        set channel       [ getFocus channel ]
        set channel_vname [ getFocus channel_vname ]
        set toolname      [ getFocus toolname ]

        if { $ucTrace >= 2 } {
            puts "  ucliCore::_sendTool($toolname:$channel_vname=$channel): $args"
        }

        # handle other internal error types
        if { !($focus=="tool" || $focus=="cbug") } {
            return -code error [synUtils::ucliMsgReport UCLI-030 $focus]
        }
        if { ! [ info exists $channel_vname ] } {
            return -code error [synUtils::ucliMsgReport UCLI-030 $focus]
        }

        # send ICL command down to tool
        # only the icl_command -- no arguments (e.g. _icl_step)
        if {[llength $args] == 1} {
            if { $ucTraceICL } { puts "<<==ICL sent: '$args'" }
            ;# flush it since this is meant for internal debugging, no performance concern
            ;# and we do not want miss any ICL commands, especially not the last one!
            if { $ucICLout } { puts $ICL_chanOut "$args"; flush $ICL_chanOut }
            if { [catch { puts $channel $args } result] } {
                return [ toolChannelVanished $channel $result ]
            }
        } elseif { [string match "readn *" [lindex $args 0]] } {
            if { $ucTraceICL>=2 } {            ;# verbose debug
                set ln "'[lindex $args 0]'"
                puts [format "<<==ICL sent: %-30s // num lines to read" $ln]
                for { set i 1 } { $i < [llength $args] } { incr i } {
                    set ln "'[lindex $args $i]'"
                    if { $i == 1 } {
                        puts [format "<<==ICL sent: %-30s // command" $ln]
                    } else {
                        puts [format "<<==ICL sent: %-30s // arg [expr $i - 1]" $ln]
                    }
                }
            } elseif { $ucTraceICL } {    ;# simple debug
                puts "<<==ICL sent: '$args'"
            }
            set cmd [join $args \n]
            if { $ucICLout } { puts $ICL_chanOut $cmd; flush $ICL_chanOut }
            if { [catch { puts $channel $cmd } result] } {
                return [ toolChannelVanished $channel $result ]
            }
        } else {
            # icl_command and arguments
            if {$ucTrace>=3} { puts "TEXT = '$options'" }
            if { $ucTraceICL } {puts "<<==ICL sent: '$iclCmd $options'" }
            if { $ucICLout } { puts $ICL_chanOut "$iclCmd $options"; flush $ICL_chanOut }

            if { [catch { puts $channel "$iclCmd $options" } result] } {
                return [ toolChannelVanished $channel $result ]
            }
        }

        # give up focus by commands that may change the channel: continue, handover, ...
        # we take the focus again by the first channel to respond.
        # Also switch into running state if necessary.
        if { [ _commandCanChangeFocus $iclCmd $iclArgs] } { set focus "" }
        if { [ _commandMakeSimRunning $iclCmd $iclArgs] } {
            if {![_nonActiveState]} { synEnv::clearActive }
            set state "running"
            if {$iclCmd=="_icl_continue"} {set iclState "C"} else {set iclState "R"}
        } else {
            set iclState "B"
        }

        if {$synUtils::comlog_on} { synUtils::comlog -print }
        ;# If the cmd given to execute is PLI_TCL_CMD_DONE, then start unrolling by :
        ;# 1. Unsetting the vwait variable tool($executedTclPli) as its job is done.
        ;# 2. Also if this was the first command in the function chain of mhpi_ucliTclExec, reset focus
        ;#    back to the old focus.
        ;# 3. Abandon the process and return, no new waiting on any variable, as we dont want this command
        ;#    to really execute.
        if { $iclCmd == "PLI_TCL_CMD_DONE" } {
            if { [ info exists tool($ucliCore::executedTclPli)]} {
                unset tool($ucliCore::executedTclPli)
            }
            if  {$stat::on} {
                if { [ _commandCanChangeFocus $iclCmd $focus] } {stat::end $iclCmd $iclArgs} else {stat::end  [list $iclCmd $focus] "$iclArgs"}
            }
            set iclCmd ""
            return
        }

        ;# If the pli_tcl is less than 0 (the condition variable which indicates whether the flow is
        ;# through mhpi_ucliTclExec or not) then wait on the normal blocking variable
        ;# Else wait on tool($executedTclPli), also increment the $excutedTclPli just before waiting, as
        ;# we can reach to this function while sourcing a tcl script and not necessarily through _processLine
        ;# and hence wont get a chance to increment the counter, also just after wait we decrement the
        ;# condition variable to nullify the pseudo increment if done. Also if a response has come from
        ;# tool pass it on so as to let the tcl work with it if neededm as in case of config commands.
        if {$pli_tcl < 0} {
            ucliCore::vwait ucliCore::tool(blocking)
        } else {
            if {$pli_tcl == 2} {
                set curVarToWait $ucliCore::executedTclPli
                incr ucliCore::executedTclPli
                ucliCore::vwait ucliCore::tool($curVarToWait)
                incr ucliCore::executedTclPli -1
            }
            if  {$stat::on} {
                if { [ _commandCanChangeFocus $iclCmd $focus] } {stat::end $iclCmd $iclArgs} else {stat::end  [list $iclCmd $focus] "$iclArgs"}
            }
            if { [info exists tool(response)] } {
                return $tool(response)
            }
            return ""
        }
    } else {
        ;# PP mode command handling
        if { $ucTrace>=3 } {
            puts "ucliCore::_sendTool - calling ucliGUI::processPPCmd $iclCmd $iclArgs"
        }
        ;#
        ;# following command will be overridden by DVE such that its passed down
        ;# to mdb-interface
        ;#
        set result [ucliGUI::processPPCmd $iclCmd $iclArgs]
        if { $ucTrace>=3 } {
            puts "ucliCore::_sendTool - done calling ucliGUI::processPPCmd $iclCmd"
            puts "ucliCore::_sendTool - result: $result"
            puts "ucliCore::_sendTool - calling ucliCore::_processLine ..."
        }
        ;#
        ;# _processLine will set tool(response)
        ;#  pass one line at a time. if try to pass whole result in one shot, DVE
        ;# eats up this result -- some sort of performance tuning for console, which
        ;# backfires.
        ;#
        if {[string length $result]} {
            foreach line [ split $result "\n" ] { ucliCore::_processLine {} $line }
            if { $ucTrace>=2 } {
                puts "ucliCore::_sendTool - done calling ucliCore::_processLine ..."
            }
        } else {
            ;# if result is empty string set response
            if { $ucTrace>=1 } {
                puts "ucliCore::_sendTool - got empty result from DVE"
                puts "     setting tool(response) to error"
                puts "     setting tool(lastRespondingChannel) to DVEPP"
            }
            set tool(lastRespondingChannel) "DVEPP"
            set tool(response) [synUtils::buildErrorResponse ""]
        }
        if { $ucTrace>=3 } {
            puts "ucliCore::_sendTool - no real vwait in PP mode"
            puts "ucliCore::_sendTool - setting tool(blocking) to 0"
        }
        ;#
        ;# set tool(blocking) to zero since there is no real vwait here
        ;# we already got result
        ;#
        set tool(blocking) 0
    }

    set iclState "I"
    set ucliCore::cur_icl_cmd ""
    if {$synUtils::comlog_on} { synUtils::comlog -print }

    if { $ucTrace>=3 } {
        puts "   << AFTER >> uc::sendTool($focus) - blocking='$tool(blocking)'"
        puts "   ::sendTool - after vwait tool(blocking) is '$tool(blocking)'"
    }

    ;#if { $ucTrace } {puts "uc::sendTool-tool(response)='$tool(response)'"}
    # catch an error of no ICL return response from tool
    if { ! [info exists tool(response)] } {
        if { [info exists tool(PID)] } {
            return -code error [synUtils::ucliMsgReport UCLI-031]
        } else {
            set msg "[_exeName] failed to start or died unexpectedly"
            set tool(response) [synUtils::buildErrorResponse $msg]
            if { ! [synUtils::hasError] } {
                synUtils::parseUniqueResponse $tool(response)
            }
            ucliCore::exit_at_endofsim  ;# maybe exit
        }
    }
    set toolResponse $tool(response)
    set tool(blocking) 0

    if { $ucTrace >= 3 } { puts "   uc::_sendTool($focus) -returning with '$toolResponse'" }
    unset tool(response)
    if  {$stat::on} {
        if { [ _commandCanChangeFocus $iclCmd $focus] } {stat::end $iclCmd $iclArgs} else {stat::end  [list $iclCmd $focus]  "$iclArgs"}
    }
    return $toolResponse
}


;#
;#  Send the converted text (e.g. ICL_command)
;#  to the Master ICL in the tool and/or CBug.
;#  A response is expected in a finite amount of time.
;#
;# You can define whether to send the text to the tool or CBug. Set
;# the first argument accordingly:
;#    -tool         send command to tool only
;#    -cbug         send command to cbug only
;#    -active       send command only to the side that corresponds to the
;#                  active point, e.g. the tool if we hit an HDL breakpoint
;#    -active_first send command to active side first. Only if it fails,
;#                  send also to other side as well. Response is given by
;#                  first side which succeeds. If both fail, compose error
;#                  message from both.
;#    -tool_first   like -active_first but try tool first
;#    -cbug_first   like -active_first but try cbug first
;#    -tool_first_cbug_auto
;#                  try tool first; only if that fails then do a cbug -auto
;#                  and (if cbug is now attached) try cbug
;# Default is -active_first
;#
proc ucliCore::sendTool { args } {
    variable ucTrace

    # figure out with whom to talk
    # check whether first arg is special
    set focus1 "-"
    set focus2 "-"
    set rm_arg1 1
    set do_cbug_auto 0

    ;#puts "Came to sendTool... with args = $args"

    # There is an obscure format of ':VCS:_icl_command args'
    # which is used for disabling/deleting breakpoints ad potentially
    # also some other places. Change this into '-tool _icl_command args'
    # (default) or '-tool _icl_command args' (is really CBug)
    # so we can expect just this format for all further Tcl procs.
    if { [regexp {^(\:[^:]+\:)(_.*)} [lindex $args 0] a0 a1 a2] } {
        if {$a1==":CBug:"} { set tg -cbug } else {set tg -tool}
        set args [concat $tg $a2 [lrange $args 1 end]]
    }

    if { $args!="" } {
        # when extending this list, also check synUtils::_format_args
        switch -exact  -- [ lindex $args 0 ] {
            -active    { set focus1 [ ucliCore::getActive ] }
            -cbug      { set focus1 cbug }
            -tool      { set focus1 tool }
            -active_first {
                set focus1 [ ucliCore::getActive ]
                if { $focus1=="tool" } { set focus2 cbug } else { set focus2 tool }
            }
            -tool_first_cbug_auto {
                set focus1 tool
                set do_cbug_auto 1
            }
            -tool_first {
                set focus1 tool
                set focus2 cbug
            }
            -cbug_first {
                set focus1 cbug
                set focus2 tool
            }
            default    {
                set focus1 [ ucliCore::getActive ]
                if { $focus1=="tool" } { set focus2 cbug } else { set focus2 tool }
                set rm_arg1 0
            }
        }
    }
    if { $rm_arg1 } { set args [lrange $args 1 end ] }

    # CBug may not be loaded or doesn't support this command
    # If so (and approriate), ask tool directly, this speeds up response
    if { $focus1=="cbug" && ![ucliCore::cbugActive] } {
        set focus1 tool
        set focus2 "-"
    }
    if { $focus2=="cbug" && ![ucliCore::cbugActive] } { set focus2 "-" }

    if { [regexp {^readn} [lindex $args 0]] } {
        set icl [lindex $args 1]
    } else {
        set icl [lindex $args 0]
    }
    if { $focus1=="cbug" && ![synUtils::isICLSupportedByCBug $icl]} {
        # ICL unknown to CBug --> ask tool rightaway
        set focus1 tool
        set focus2 "-"
    }
    if { $focus2=="cbug" && ![synUtils::isICLSupportedByCBug $icl]} {
        set focus2 "-"
    }

    # try first side
    set response1 [ eval _sendToolTarget $focus1 $args ]
    if { $ucTrace>=2 } { puts "  sendTool response from $focus1: $response1" }

    # we are done if the first side succeeded; skip the second
    if { ![synUtils::hasError] } {
        if { $ucTrace >= 3 } { puts "   ucliCore::sendTool finishes after $focus1 succeeded" }
        return $response1
    }

    if { $do_cbug_auto } {
        catch { cbug -auto }
        set focus2 cbug
    }

    # we are also done if there is no second side
    if { $focus2=="-" || ($focus2=="cbug" && ![ucliCore::cbugActive]) } {
        if { $ucTrace >= 3 } { puts "   ucliCore::sendTool finishes after $focus1 because no second focus" }
        return $response1
    }

    # Format error message
    catch { synUtils::createUniqueRtn $response1 } error1

    # try second side
    set response2 [ eval _sendToolTarget $focus2 $args ]
    if { $ucTrace>=2 } { puts "  sendTool response from $focus2: $response2" }

    # if second succeeded: take response from there
    if { ![synUtils::hasError] } {
        if { $ucTrace >= 3 } { puts "   ucliCore::sendTool finishes after $focus2 succeeded" }
        return $response2
    }

    # if both failed, compose error message from both

    # CBug: FIXME consider to change functionality
    #  usually error message come directly from the tool embedded into
    #  a 'set response {...}' command. Executing the command and calling
    #  synUtils::parseUniqueResponse is invoked from inside _processLine. Composing
    #  and processing the combined error message from here is somewhat strange. It
    #  might be better to make synUtil store error messages is separate place for
    #  tool and CBug and add a function to give a smart combined error message.
    #  For example: skip 2nd answer if it is "unknown command".

    # Format error message
    catch { synUtils::createUniqueRtn $response2 } error2

    #
    # Information - Command failed for both CBug and UCLI
    #   The individual error messages from CBug and UCLI are:
    # Error-[...] caption
    #   text
    # Error-[...] caption
    #   text
    #
    set err "\n"
    if {$focus1=="cbug"} {
        append err "Information - Command failed for both CBug and UCLI\n"
        append err "  The individual error messages from CBug and UCLI are:\n"
    } else {
        append err "Information - Command failed for both UCLI and CBug\n"
        append err "  The individual error messages from UCLI and CBug are:\n"
    }
    append err "$error1\n"
    append err "$error2\n"

    if { $ucTrace >= 3 } {
        puts "   ucliCore::sendTool both failed, combined error meesage: $err"
    }
    set response [synUtils::composeErrorMessage "all" {} $err]
    if { $ucTrace >= 4 } { puts "    sendTool combined response: $response" }
    catch {synUtils::parseUniqueResponse $response}

    return $response
}


#
# Helper of sendTool: send command to focus and parse response.
# 'focus' must be either 'tool' or 'cbug'
#
proc ucliCore::_sendToolTarget { focus args } {
    variable ucTrace
    variable state

    if { $ucTrace >= 2 } { puts "  _sendToolTarget tries $focus for $args" }
    if {[catch {ucliCore::setFocus $focus} msg]} {

        if {$focus=="cbug"} {
            # this should never occur: abort CBug so we can continue to use DVE
            cbug::abort
            cbug::hasFinished 1
            return -code error [synUtils::ucliMsgReport UCLI-032 "cbug"]
        }

        if {[ucliCore::cbugActive]} {
            if {[synEnv::hasFataled]} {
                set msg "Commands outside of the CBug domain are not possible because the simulation has fataled."
                set response [ synUtils::composeErrorMessage $focus {} $msg ]
            } else {
                set msg "Can not execute HDL commands while stuck in a C function."
                append msg " Continue out of the C function with \"next -hdl\""
                append msg " and \"continue\" and try again."
                set response [ synUtils::composeErrorMessage $focus {} $msg ]
            }
        } else {
            return -code error [synUtils::ucliMsgReport UCLI-032 "tool"]
        }

    } else {
        if { [ catch { eval check_icl_permitted $args } msg] } {
            set response [ synUtils::composeErrorMessage $focus {} $msg ]
        } else {
            set response [ eval ucliCore::_sendTool $args ]
        }
    }
    if { $ucTrace>=2 } { puts "  _sendToolTarget response from $focus: $response" }

    set status [ synUtils::parseUniqueResponse $response ]
    return $response
}


#
#  Report a problem to the user
#  The channel to the tool closed unexpectedly
#
proc ucliCore::toolChannelVanished { channel result } {
    variable ucTrace
    variable subjob_cbug

    if { [info exists subjob_cbug] && $channel==$subjob_cbug } {
        set msg "The communication with CBug has stopped unexpectedly"
    } else {
        set msg "[_exeName] failed to start or died unexpectedly"
    }
    if {$ucTrace} { puts stderr "toolChannelVanished: $msg;\n$result" }

    if { ! [synUtils::hasError] } {
        synUtils::parseUniqueResponse [synUtils::buildErrorResponse $msg]
    }
    ucliCore::_stopService $channel
    if { [info exists subjob_cbug] && $channel==$subjob_cbug } {
        ;#The communication with CBug has stopped unexpectedly
        return -code error [synUtils::ucliMsgReport UCLI-033 ]
    } else {
        ;#[_exeName] failed to start or died unexpectedly
        return -code error [synUtils::ucliMsgReport UCLI-034 [_exeName]]
    }

}


;#  Pass control back to the tool
;#    When it comes back it will have a
;#    return of '{ {} { stop { 'type' 'tool' } }
;#      status of 'stop'
;#      type of [ next watch finish externIntr internIntr cosimIntr ]
;#
proc ucliCore::passControlTool { args } {
    variable subjob
    variable tool

    set tool(state) "running"
    ;# let tool resume processing
    puts $subjob $args

    return
}


;#  An end-of-file came from the tool process
;#    Close the channel on the tool process
;#    and set ucliCore::endOfFile to true/1
proc ucliCore::_stopService { { channel "" } } {
    variable subjob
    variable subjobOut
    variable subjob_cbug
    variable focus
    variable state
    variable state
    variable endOfFile
    variable tool
    variable ucTrace
    variable ucICLout
    variable ICL_chanOut
    variable lastRunArgs

    if { $channel=="" } {
        if { $focus=="cbug" } { set target cbug } else { set target tool }
    } else {
        set is_tool 0
        if { [info exists subjob] && $channel==$subjob} { set is_tool 1 }
        if { [info exists subjobOut] && $channel==$subjobOut} { set is_tool 1 }
        if { $is_tool } { set target tool } else { set target cbug }
    }

    if { $ucTrace>=2 } {
        puts "  === >>> uc::_stopService of $channel, focus=$focus -> target=$target"
    }

    # verify if last response was an error
    if { [synUtils::wasErrorResponse] } {
        if {$ucTrace>=3} {puts "   uc::_stopService($target) - last respone was an error"}
    }

    if { $ucTrace>=2 } { puts "  ucliCore::_stopService($target) called." }

    #
    # wait for [/usr]/bin/time command to report it's results
    #
    if { [string match "*/time" [lindex $lastRunArgs 0]] } {
        if { [info exists subjob] && $subjob != "" } {
            set chan $subjob
        }
        if { [info exists subjobOut] && $subjobOut != "" } {
            set chan $subjobOut
        }
        if { [info exists chan] && ![eof $chan] } {
            while { ![eof $chan] } {
                gets $chan line
                if { $line != "" } {
                    puts $line
                }
            }
        }
    }

    # close channel and turn off file handler no matter what
    # otherwise handler may be called again and again
    if {[info exists channel] && $channel!=""} {
        catch {close $channel}
    } else {
        if { $target == "tool" } {
            if {[info exists subjob]} { catch {close $subjob} }
        }
    }
    if { $ucTrace>=2 } { puts "  ucliCore::_stopService($target) closed channel." }

    if { $target=="cbug" && $ucliCore::expect_cbug_eof } {
        if { $ucTrace>=2 } { puts "  EOF CBug was expected and is ignored" }
        set ucliCore::expect_cbug_eof 0
        return
    }

    if { [info exists subjobOut] && $target!="cbug" } {
        catch {close $subjobOut}
        unset subjobOut
    }
    set endOfFile 1

    # perform cleanup
    if { $target == "tool" } {
        set tool(init) 1    ;# release the blocking vwait
        _closeTool
        synEnv::setValue state "terminated"
        set tool(blocking) 0             ;# 0 ==> not waiting for ICL response
        set ucliCore::iclState "P"
        if { [ucliCore::cbugActive] } {
            set cbug::auto_start_on_restart 1
            cbug::hasFinished 1
        }
    } else {
        puts "CBug is detached"
        set cbug::auto_start_on_restart 1
        cbug::hasFinished 1
        if { ! [info exists tool(PID)] } {
            set tool(blocking) 0
            set ucliCore::iclState "I"  ;# best guess
        }
    }

    # set focus to remaining tool/cbug - whatever is still alive
    set focus ""
    if { [info exists subjob     ] } { set focus tool; set state tool }
    if { [info exists subjob_cbug] } { set focus cbug; set state cbug }

    if { $target != "cbug" } {
        if { $ucTrace>=2 } {
            puts "  stopService - env(state) goes terminated"
            puts "  The tool communication stopped (leaving '_stopService)'"
        }
        if { $ucICLout } {
            ucliCore::flushAndCloseChannel $ICL_chanOut
        }

        ucliCore::exit_at_endofsim  ;# maybe exit
    }
    return
}


;#
;# see if we should exit the debugger now.
;# this should be done at the end of simulation (finish),
;# or if the tool aborts unexpectedly.
;#
proc ucliCore::exit_at_endofsim {} {
    if { $ucliCore::ucTrace } {
        variable tool
        synUtils::display_call_stack
        puts "State=[synEnv::getValue state] init=$tool(init) blocking=$tool(blocking)"
    }
    if { [synopsys::config endofsim] == "exit" } {
        ;# only auto-exit if we're in batch mode
        if { [ucliGUI::guiActive] == 0 } {
            if { [synUtils::hasError] } {
                puts [_formatErrorMessage]
            }
            ucliCore::_closeTool
            quit
        }
    }
}

;#
;# returns filename and linenumber the current -i/-do file, or
;# "do" command.  returns 0 if no script running.
;#
proc ucliCore::getScriptInfo { pfile pline } {
    upvar 1 $pfile file     ;# modify callers variable
    upvar 1 $pline line     ;# modify callers variable

    set file ""
    set line 0

    ;# A -i file can run a "do" macro, but not the other way
    ;# around, so first check to see if a macro is running.

    if { [synopsys::macro_is_running] } {
        set file [synopsys::do::macro_fname]
        set line [synopsys::do::macro_lineno]
        return $line
    }

    ;# check to see if we're currently running a -i file.
    ;# line number will be non-zero while the script is
    ;# running and zero after the script finishes.

    set line [ucliGUI::inputFileLineNo]
    set file [synEnv::getValue inputFilename]
    if { $line == 0 || $file == "" } {
        set line 0
        set file ""
    }

    return $line
}


proc ucliCore::_formatErrorMessage {} {

    set msg ""

    ;#
    ;# add tool's error message (if any)
    ;#
    if { [synUtils::hasError] } {
        append msg "Error: [synUtils::getErrorMsg]\n"
    }

    ;#
    ;# if we're running a macro file, add the macro stack display
    ;#
    append msg [synopsys::status]

    ;#
    ;# if dve is reading a -i file, add the file/line/command
    ;#
    set file [synEnv::getValue inputFilename]
    set line [ucliGUI::inputFileLineNo]
    if { $file != "" && $line > 0 } {

        ;# display location
        append msg "File $file, line $line"

        if { [catch { open $file "r" } channel] } {
            return $msg         ;# ok, don't sweat it
        }

        ;# file exists ... find the command dve was running
        set cmd ""
        for { set n 0 } { $n < $line } { incr n } {
            if { [gets $channel cmd] == -1 } {
                catch { close $channel }
                return $msg
            }
        }
        catch { close $channel }

        ;# add the command
        if { $n == $line && $cmd != "" } {
            append msg ", command \"$cmd\""
        }
    }

    return [string trim $msg]
}


#  flush the channel and then close  the channel
proc ucliCore::flushAndCloseChannel  { chan } {
    if { $chan > 0 } {
        flush $chan
        close $chan
    }
    return
}


;#  Turn debug trace messages ON/OFF
proc ucliCore::_setTraceDebug { debug } {
    variable ucTrace

    set ucTrace $debug
    return
}

;#
proc ucliCore::_traceICL { debug } {
    variable ucTraceICL
    set ucTraceICL $debug
    return
}

;#
proc ucliCore::vwait { arg } {
    ::vwait $arg
}

;#
;#  Obtain the value of a 'tool' array element
;#
proc ucliCore::getToolInfo { element } {
    variable tool
    variable ucTrace

    if [ info exists tool($element) ] {
        return $tool($element)
    } else {
        if {$ucTrace} {
        puts "uc::getToolInfo - 'tool($element) doesn't exist"}
        return
    }
    return $tool($dirPath)
}


# FA: extra functions

#
# What is the current focus?
#   $what==channel       --> channel (file) id to be used for puts
#   $what==channel_vname --> variable name of channel: "subjob" or "subjob_cbug"
#   $what==toolname      --> "tool" or "cbug"
# Return "" if we can't determine the focus
#
proc ucliCore::getFocus { what } {
    variable state
    variable subjob
    variable subjob_cbug
    variable tool
    variable focus

    switch $what {
        channel {
            if { $focus=="tool" } { return $subjob }
            if { $focus=="cbug" } { return $subjob_cbug }
        }
        channel_vname {
            if { $focus=="tool" } { return subjob }
            if { $focus=="cbug" } { return subjob_cbug }
        }
        toolname {
            if { $focus=="tool" } { return tool }
            if { $focus=="cbug" } { return cbug }
        }
        default {
            return -code error [synUtils::ucliMsgReport UCLI-035 "getFocus(what=$what)" ]
        }
    }
    return ""  ;# no focus
}




#
# Which is the current active, tool or cbug ?
#
proc ucliCore::getActive {} {
    variable state

    if { ! [cbugActive] } { return tool }
    if { $state=="toolcbug" || $state=="tool" } { return tool }
    if { $state=="cbugtool" || $state=="cbug" } { return cbug }
    return -code error [synUtils::ucliMsgReport UCLI-035 "ucliCore::getActive in state $state" ]
}


#
# Set focus to "tool", "cbug" or "cloc" whereby "cloc" is the
# current location where the simulation got stopped. It is
# "tool" for Verilog breakpoints and "cbug" for C breakpoints.
#
proc ucliCore::setFocus { target } {
    variable focus
    variable state
    variable ucTrace

    if {$ucTrace >= 3} {
        puts "   ucli::setFocus to $target. Current state=$state focus=$focus"
    }

    # error checks
    if { $state=="running" && $ucliCore::executedTclPli <= 0 } {
        return -code error [synUtils::ucliMsgReport UCLI-035 "setFocus in state==running"]
    }
    switch $target {
        tool -
        cbug -
        cloc {}
        default {
            return -code error [synUtils::ucliMsgReport UCLI-035 "argument '$target'"]
        }
    }
    if { ![cbugActive] } {
        if { $target=="cbug" } {
            return -code error [synUtils::ucliMsgReport UCLI-035 "setting focus to cbug when cbug not loaded"]
        } else {
            return
        }
    }

    # do cloc by recursive call
    if { $target=="cloc" } {
        if { $state=="toolcbug" || $state=="tool" } { return [setFocus tool] }
        if { $state=="cbugtool" || $state=="cbug" } { return [setFocus cbug] }
    }

    switch $state {
        running {
            if { $ucliCore::executedTclPli <= 0 } {
                return -code error [synUtils::ucliMsgReport UCLI-035 "setFocus in state = running"]
            }
        }

        tool {
            if { $target=="tool" } { return }
            set rtn [ ucliCore::_sendTool _iclm_handover ] ;# tool -> toolcbug
            set new_state "toolcbug"
            set expected_focus cbug
        }

        cbugtool {
            if { $target=="tool" } { return }
            set rtn [ ucliCore::_sendTool _iclm_handover ] ;# cbugtool -> cbug
            set new_state "cbug"
            set expected_focus cbug
        }

        cbug {
            if { $target=="cbug" } { return }
            set ucliCore::in_handover 1
            set rtn [ ucliCore::_sendTool _iclm_handover ] ;# cbug -> cbugtool
            set ucliCore::in_handover 0
            set new_state "cbugtool"
            set expected_focus tool
        }

        toolcbug {
            if { $target=="cbug" } { return }
            set rtn [ ucliCore::_sendTool _iclm_handover ] ;# toolcbug -> tool
            set new_state "tool"
            set expected_focus tool
        }

        default {
            return -code error [synUtils::ucliMsgReport UCLI-035 "state = $state"]
        }
    }

    # Change focus, state only if successful
    if { $expected_focus==$focus && [ info exists new_state]} {
        set state $new_state
    } else {
        # if handover fails in state ...
        #   * tool: CBug has probably got the wrong PID (wrapper shell of
        #       simv?) and cannot work. Shutdown CBug.
        #   * cbugtool: this is really strange and there is no way to
        #       recover.
        #   * cbug | toolcbug: the simulation does not support
        #       async interactive loop at all or not at the current.
        set msg "failed to change focus, response came from $focus instead of $expected_focus"
        if {$focus=="tool" && $expected_focus=="cbug"} {
            # we probably lost CBug: kill any existing rest, so simv+UCLI stays alive
            catch {cbug::abort}
            catch {cbug::hasFinished}
            append msg ", cannot switch to CBug"
        } elseif { $state=="cbug" || $state=="toolcbug" } {
            append msg ", cannot start async interactive loop, "
            append msg "cannot execute HDL commands at the moment"
        } else {
            append msg ", current state is $state"
        }
        return -code error [synUtils::ucliMsgReport UCLI-035 $msg]

    }

    return $rtn
}


#
# Give a short string that tells us the state and focus
#
proc ucliCore::getStatus {} {
    variable state
    variable focus

    set x "state="
    if {[info exists state]} { append x $state}
    append x " focus="
    if {[info exists focus]} { append x $focus}
    return $x
}


#
# Return 1 if command make the simulation running,
# e.g. continue, step, next
#
proc ucliCore::_commandMakeSimRunning { cmd opts } {
    switch $cmd {
        _icl_finish   {
            if {[lindex [lindex $opts 0] 0]=="endofsim"} {
                return 0
            } else { return 1 }
        }
        _icl_continue -
        _icl_nextLimit -
        _icl_stepLimit -
        _icl_stepSolver -
        _icl_next     -
        _icl_step     { return 1 }
        default       { return 0 }
    }
}


#
# Return 1 if command might change the focus
#
proc ucliCore::_commandCanChangeFocus { cmd opts } {
    switch $cmd {
        _icl_handover  -
        _iclm_handover { return 1 }
        default        { return [ _commandMakeSimRunning $cmd $opts] }
    }
}

#
# Return 1 if current the state is either cbugtool or toolcbug
#
proc ucliCore::_nonActiveState {} {
    switch $ucliCore::state {
        cbugtool  -
        toolcbug  { return 1 }
        default   { return 0 }
    }
}

#
# Return 1 if ICL reason type was to stop after running
#
proc ucliCore::_stopAfterRunning { } {
    set ret 0 ;# if in doubt, return 0
    catch {
        if { [synUtils::getStateStatus]!="stop" } {
            set ret 0
        } else {
            switch [synUtils::getCodeType] {
                step -
                next -
                watch -
                finish -
                external_intr -
                internal_intr -
                cosim_intr -
                go             { set ret 1 }

                init -
                init_tmp -
                nostop -
                focus -
                default        { set ret 0 }
            }
        }
    }
    return $ret
}

#
# Is CBug active?
#
proc ucliCore::cbugActive {} {
    variable subjob_cbug
    variable cbug_active

    if { [info exists cbug_active] } {
        if { $cbug_active!=0 } {
            return 1
        }
    }
    return 0
}

#
# Is CBug at the active point?
#
proc ucliCore::cbugActivePoint {} {
    variable state
    switch $state {
        cbug     -
        cbugtool { return 1 }
        default  { return 0 }
    }
}


#
# Set a mode of CBug, for example
# ucliCore::cbugMode catch_cross_step 1
#
proc ucliCore::cbugMode { mode value } {

    variable cbug_mode

    # keep track of settings and avoid surplus commands
    if { [info exists cbug_mode($mode)] } {
        if { $cbug_mode($mode) == $value} { return }
    }

    set cbug_mode($mode) $value

    ucliCore::sendTool -cbug _icl_mode $mode $value
}

#
# Ditto, but can be called via pre/post command
# (extra empty last argument will be stripped off)
#
proc ucliCore::cbugMode_ { args } {

    if { [llength $args]<2 } { return -code error [synUtils::ucliMsgReport UCLI-036 $args ] }
    return [ucliCore::cbugMode [lindex $args 0] [lindex $args 1] ]
}

proc ucliCore::_argIsEmpty { arg } {
    if { $arg=="" || $arg=="{}" || $arg=="{{}}" } {
        return 1
    }
    return 0
}

#
# This function is called from the stack command to enable DVE to update
# the active source code location.
#
proc ucliCore::refreshSourceLocation { {useActive 1} } {
    set text [listing::showCurrentLocation $useActive]
    if {[string length $text]} { puts "$text" }
}

#
# Handler to read output of file and essentially
# do nothing with it. This may be needed to avoid
# blocking of the sneder of the file
#
proc ucliCore::_devNull { channel } {
    variable ucTrace

    if {[eof $channel]} {
        close $channel
        unset $channel
        if { $ucTrace >= 3 } { puts "   ignore eof from channel $channel" }
        return
    }
    set result [gets $channel partial]
    if { $ucTrace >= 3 } { puts "   ignore input from channel $channel: '$result'" }
}



#
# Certain ICL commands can be disabled in specific UCLI states
# for example icl_call in cbugtool state
#
# Control which commands are allowed in cbugtool state:
#   ucliCore::disable_icl { state iclCmd explain_why } --> disable icl command
#   ucliCore::reset_std_disable_icl {}                 --> re-set to standard
#                                                          setting
#   ucliCore::check_icl_permitted { args }             --> is this command
#                                                          enabled?
#
# Keep track which ICL commands were executed in cbutool state
#   ucliCore::log_icl_stats_cbugtool{iclCmd}  --> remember that this icl cmd
#                                                 is executed
#   ucliCore::report_icl_stats_cbugtool       --> dump which commands were
#                                                 executed and which not
#   ucliCore::clear_icl_stats_cbugtool        --> clear list
#
# Variable:
#   ucliCore::disabled_icl  keep track what is disabled.
#                           Format <state>:<icl> --> <why>
#                           example: disabled_icl(cbugtool:_icl_call) --> tcl
#                                    routine
#   ucliCore::icl_stats_cbugtool_db  keep track which icl commands are
#                                    executed in cbugtool state
#                           organized as array <icm> --> number of executions
#                           example: icl_stats_cbugtool_db(_icl_call) --> 1
#
namespace eval ucliCore {
    variable disabled_icl
    variable icl_stats_cbugtool_db
}

#
# Disable this iclCmd in UCLI state (tool, cbug, cbugtool, toolcbug).
# 'explain_why' is a Tcl
# routine that is supposed to give an error message why this is
# disabled. It will be called with $iclCmd when the simulation tries
# to execute the iclCmd.
#
proc ucliCore::disable_icl { uclistate iclCmd explain_why } {
    variable disabled_icl

    set x "$uclistate:$iclCmd"
    set disabled_icl($x) $explain_why
}

# Convenience helper for cbugtool
proc ucliCore::disable_icl_cbugtool { iclCmd { explain_why ucliCore::_icl_denied_cbugtool_std } } {
    ucliCore::disable_icl cbugtool $iclCmd $explain_why
}

# Re-set disabled commands to standard configuration
proc ucliCore::reset_std_disable_icl {} {
    if { [info exists disabled_icl] } {
        unset ucliCore::disabled_icl
    }
}

#
# Check whether the command is allowed in the current UCLI state
# Return an error with a clear description if not.
#
proc ucliCore::check_icl_permitted { args } {
    variable state
    variable disabled_icl_cbugtool
    variable disabled_icl

    if { [string match "readn *" [lindex $args 0]] } {
        set iclCmd [lindex $args 1]
    } else {
        set iclCmd [lindex $args 0]
    }

    # enable again when needed for debugging
    # if { $state=="cbugtool" } { ucliCore::log_icl_stats_cbugtool $iclCmd }

    #
    # check if denied: certain dangerous commands are not
    # allowed in cbugtool state
    #
    set reason_denial {}
    set x "$state:$iclCmd"
    if { [info exists disabled_icl($x)] } {
        set cmd $disabled_icl($x)
        set reason_denial [$cmd $iclCmd]
    }
    if { $reason_denial != {} } {
        return -code error [synUtils::ucliMsgReport UCLI-035 "$reason_denial"]
    }

    return
}

#
# Standard explanation why $cmd is not allowed in cbugtool state
#
proc ucliCore::_icl_denied_cbugtool_std { iclCmd } {
    set cmd [synUtils::icl2ucli $iclCmd]
    set msg "Command \"$cmd\" is not permitted while stuck in a C function."
    append msg " Continue out of the C function with \"next -hdl\""
    append msg " and \"continue\" and try again."
    return $msg
}


proc ucliCore::clear_icl_stats_cbugtool {} {
    catch { unset ucliCore::icl_stats_cbugtool_db }
}

proc ucliCore::log_icl_stats_cbugtool { iclCmd } {
    variable icl_stats_cbugtool_db
    if { [info exists icl_stats_cbugtool_db($iclCmd) ] } {
        set icl_stats_cbugtool_db($iclCmd) [expr 1 + $icl_stats_cbugtool_db($iclCmd)]
    } else {
        set icl_stats_cbugtool_db($iclCmd) 1
    }
}

proc ucliCore::report_icl_stats_cbugtool { {tool VCS} } {
    variable icl_stats_cbugtool_db

    # loop over all ICL commands
    # ignore commands which advance simulation because they are unreachable
    # in cbugtool state (we would switch back to cbug before executing them)
    set known_cmds "$synUtils::ICLSupported($tool)"
    foreach cmd $known_cmds {
        if { ![ucliCore::_commandMakeSimRunning $cmd {}] } {
            if { ! [info exists icl_stats_cbugtool_db($cmd)] } {
                puts "NOT covered: $cmd"
            }
        }
    }
    foreach cmd $known_cmds {
        if { ![ucliCore::_commandMakeSimRunning $cmd {}] } {
            if { [info exists icl_stats_cbugtool_db($cmd)] } {
                set count $icl_stats_cbugtool_db($cmd)
                puts "is covered $count time(s): $cmd"
            }
        }
    }

}

#
# Trigger callback after an ICL response from either tool or CBug
# was received
#
proc ucliCore::icl_response_cb {} {
    # FIXME use existing callback facility
    cbug::icl_response_cb
}


#
# Return >0 if internal diagnostics should be checked,
# return 0 if not turned on at all
#
# To enable, set environment variable
#
proc ucliCore::diagnostic_on {} {
    if { ![info exists ucliCore::diagnostic_flag] } {
        if { [info exists ::env(UCLI_ENABLE_DIAGNOSTIC)] } {
            set ucliCore::diagnostic_flag $::env(UCLI_ENABLE_DIAGNOSTIC)
        } else {
            set ucliCore::diagnostic_flag 1
        }
    }
    return $ucliCore::diagnostic_flag
}


#
# ucliCore::stopTool  [-temp]
#
# Stop the tool with a SIGINT but only if this possible and
# necessary (tool is running). Return an error is all other
# cases. This procedure is not blocking.
#
# Use option -temp if you want a temporary stop which is
# typically used by the GUI, for example when you set a BP while
# the tool is running. Temporary stop should be transparent to the
# user, therefore onbreak commands specified for a 'do' script are
# not executed.
#
# If option -no_signal is specified, then no SIGINT is sent to the simulation.
# This is used by DVE when it sets interrupt flag into shared memory.
#
proc ucliCore::stopTool { args } {
    variable tempPauseFlag
    # defaults
    synUtils::clearTempStop
    set sendSignal 1

    # process args (if any)
    set arglen [llength $args]
    for {set i 0} {$i < $arglen} {incr i} {
        set arg [lindex $args $i]

        if { [synUtils::matches "-help" $arg] } {
            return [help ucliCore::help_stopTool]

        } elseif { [synUtils::matches "-temp" $arg] } {
            synUtils::setTempStop

        } elseif { [synUtils::matches "-no_signal" $arg] } {
            ;# set the flag to make that stop one do script will not throw out one error
            set tempPauseFlag 1
            set sendSignal 0

        } else {
            return -code error [synUtils::ucliMsgReport UCLI-035 "Unknown argument: \"$arg\""]
        }
    }

    set pid [ucliCore::getToolPID]
    set s $ucliCore::iclState

    if { $pid <= 0 } {
        return -code error [synUtils::ucliMsgReport UCLI-035 "No SIGINT possible, tool not connected."]
    }
    if { ! ($s=="C"||$s=="S"||$s=="R") } {
        return -code error [synUtils::ucliMsgReport UCLI-035 "No SIGINT possible, tool not running, iclState=$ucliCore::iclState"]
    }

    if {$sendSignal} {
        if {[catch {exec kill -INT $pid} err]} {
            return -code error [synUtils::ucliMsgReport UCLI-035 "SIGINT failed: $err"]
        }
    }

    set msg "send SIGINT $args"
    append msg ", $ucliCore::pending_SIGINT SIGINT(s) already pending"
    if {$synUtils::comlog_on} {
    synUtils::comlog -print $msg}
    if {$ucliCore::pending_SIGINT > 0 && $ucliCore::check_SIGINT} {
        puts "Information: $msg"
    }
    set ucliCore::pending_SIGINT [expr 1+$ucliCore::pending_SIGINT]
}

proc ucliCore::enable_SIGINT_check { enable } {
    set ucliCore::check_SIGINT $enable
}

proc ucliCore::check_SIGINT_response {} {

    set pending $ucliCore::pending_SIGINT
    set ucliCore::pending_SIGINT 0

    if {! $ucliCore::check_SIGINT} {return}

    set is_intr 0
    if {[synUtils::getStateStatus]=="stop" &&
    [synUtils::getCodeType]=="external_intr"} { set is_intr 1 }

    if {$is_intr} {
        if {$pending <= 0} {
            if {[ucliGUI::guiActive]} {
                puts "WARNING: tool stopped with [synUtils::getStateStatus]/[synUtils::getCodeType] although no SIGINT was send from UCLI"
            } else {
                # non-GUI mode: SIGINT comes directly from shell, no one will have called stopTool
            }
        } elseif {$pending > 1} {
            puts "Information: tool stopped only after $pending SIGINTs"
        }
    } else {
        if {$pending > 0} {
            puts "WARNING: tool stopped with [synUtils::getStateStatus]/[synUtils::getCodeType] although there are $pending pending SIGINT(S)"
        }

    }
}

helpdoc set {ucliCore::help_stopTool} {
    usage {
        Stop the tool with a SIGINT but only if this possible and
        necessary (tool is running). Return an error is all other
        cases. This procedure is not blocking.

        Use option -temp if you want a temporary stop which is
        typically used by the GUI, for example when you set a BP while
        the tool is running. Temporary stop should be transparent to the
        user, therefore onbreak commands specified for a 'do' script are
        not executed.
    }
    options { hidden }
}

#
# Return 1 if we are currently in cbugtool state. Also return 1
# if we are in the process of changing the focus and expect that
# the tool will pick up the focus soon.
#
# Return in all other cases
#
proc ucliCore::is_or_expect_state_cbugtool {} {
    if {$ucliCore::state=="cbugtool"} { return 1 }
    if {$ucliCore::state=="cbug" && $ucliCore::in_handover} { return 1 }
    return 0
}

#
# Return 1 if the tool is active
#
proc ucliCore::toolActive {} {
    if {[ucliCore::getToolPID] > -1} {
        return 1
    } else {
        return 0
    }
}

proc ucliCore::getVerdiPauseFilename {} {
    if ![info exists ::ucliCore::verdi_pause_filename] {
        set ::ucliCore::verdi_pause_filename ".verdi_internal_pause_dummy."
        if [info exists ::env(LOGNAME)] {
            append ::ucliCore::verdi_pause_filename "${::env(LOGNAME)}."
        }
        append ::ucliCore::verdi_pause_filename "tcl"
    }
    return $::ucliCore::verdi_pause_filename
}

proc ucliCore::initVerdiNewUnifiedTCL {args} {
    variable verdiPrefixCmdTags
    variable verdiDoCmdTags

    if [llength $args]!=2 { return }
    set verdiPrefixCmdTags [lindex $args 0]
    set verdiDoCmdTags [lindex $args 1]
    catch {set watch::resultTagsForVerdiBP ""}
    catch {set watch::verdiHasOnbreak 0}
    if {[info commands verdi] != ""} { return }

    # create 'verdi' command
    proc ::synopsys::verdi { args } {
        if {[llength $args]==1 && [synUtils::matches "-help" $args]} {
            return [help ::synopsys::verdi]
        }
        if [llength $ucliCore::verdiPrefixCmdTags]!=2 {
            return -code error "Invalid usage of 'verdi' command: UCLI is not the default interpreter."
        }
        incr ucliCore::verdi_command_stack_index
        puts "[lindex $ucliCore::verdiPrefixCmdTags 0]$ucliCore::verdi_command_stack_index,$args[lindex $ucliCore::verdiPrefixCmdTags 1]"
        set do_rcode [catch {uplevel 1 synopsys::do -pause} do_rst]
        if [info exist ucliCore::verdiPrefixCommandResult($ucliCore::verdi_command_stack_index)] {
            set rst $ucliCore::verdiPrefixCommandResult($ucliCore::verdi_command_stack_index)
            unset ucliCore::verdiPrefixCommandResult($ucliCore::verdi_command_stack_index)
        } else {
            set rst ""
        }
        if [info exist ucliCore::verdiPrefixCommandRcode($ucliCore::verdi_command_stack_index)] {
            set rcode $ucliCore::verdiPrefixCommandRcode($ucliCore::verdi_command_stack_index)
            unset ucliCore::verdiPrefixCommandRcode($ucliCore::verdi_command_stack_index)
        } else {
            set rcode error
            set rst "Invalid usage of 'verdi' command: no rcode from Verdi."
        }
        if $do_rcode==1 {
            set rcode error
            set rst $do_rst
        }
        incr ucliCore::verdi_command_stack_index -1
        return -code $rcode $rst
    }
    ::synopsys::alias verdi ::synopsys::verdi

    ::helpdoc set {::synopsys::verdi} {
        brief { Evaluate Verdi command }
        usage {
            verdi <verdi-cmdName> [options]
        }
        examples {
            verdi srcSetOptions -win $::_nTrace1 -annotate on
        }
    }

    # re-write proc unknown: if <cmd> is 'unknown' in UCLI TCL,
    # try 'verdi <cmd>' to execute <cmd> in Verdi TCL
    if [catch {rename ::unknown ::ucliCore::_original_unknown}] { return }
    proc ::unknown args {
        if {[catch {uplevel 1 ::ucliCore::_original_unknown $args} result options] == 1 && \
                    [string equal $result "invalid command name \"[lindex $args 0]\""]} {
            set rcode [catch {uplevel 1 verdi $args} rst]
            return -code $rcode $rst
        }
        return -options $options $result
    }
}

proc ucliCore::abortDoScriptsCheck {} {
    variable verdiDoCmdTags
    if { [synopsys::macro_is_running] && [llength $verdiDoCmdTags]==2 } {
        set synopsys::do::stop_and_abort_scripts 1
    }
}

proc ucliCore::VerdiSupportRestoreThroughtStask {} {
    variable support_restore_through_stask_in_verdi
    if { [info commands setUcliVerdiStatus] == "" } { return 0 }
    set uvs [setUcliVerdiStatus]
    if $uvs==1 { return $support_restore_through_stask_in_verdi } ;# ucliVerdiFirst
    if $uvs==3 { return $support_restore_through_stask_in_verdi } ;# ucliVerdiAttached
    if $uvs==5 { return $support_restore_through_stask_in_verdi } ;# ucliLaunchedVerdi
    return 0
}

proc ucliCore::isRestoreThroughStask {} {
    if ![info exists synopsys::env(restoreFilename)] { return 0 }
    set tclFile $synopsys::env(restoreFilename).ucli
    array unset synopsys::env restoreFilename

    set ucliCore::tool(blocking) 1 ;# waiting for next ICL result
    vwait ucliCore::tool(blocking)

    if { ! [catch {synUtils::sendTool _icl_restoreOk}] } { ;# restore succeeded
        if {[file exists $tclFile] && [file readable $tclFile]} {
            catch {source $tclFile}
        } else {
            ;# TODO: in case of fail to retore the 'saved' UCLI
            config::_initArray 1
            watch::clearWatchList ;# cleanup BP info in current UCLI
            synUtils::sendTool _icl_RestoreDone
            dump::clear_info
        }
        ucliCore::simvSetUcliPid

        if [ucliCore::VerdiSupportRestoreThroughtStask] {
            # Verdi flow
            puts "\n<VERDI_RESTORE>\n"
            synopsys::do -pause
        }
    }
    return 1
}

proc ucliCore::ucliPreSsave {dirName} {
    catch {save::storeSaveUcliFile $dirName 1}
    return
}

proc ucliCore::ucli2ProcPreSrestart {} {
    if [ucliCore::VerdiSupportRestoreThroughtStask] {
        # Verdi flow
        puts "\n<VERDI_PRE_SRESTART>\n"
        synopsys::do -pause
    }
    return
}

proc ucliCore::PLILearnCheck {cap} {
    variable isPLILearn
    if { [info exists isPLILearn] && !$isPLILearn } { return }
    set isPLILearn [ synUtils::sendTool _icl_plilearn $cap ] ;# add $cap in pli tab file
}

