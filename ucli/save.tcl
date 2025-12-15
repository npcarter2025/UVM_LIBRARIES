#
#    Copyright (c) 2004 Synopsys...
#
#
#    File:    save.tcl
#    Summary: Synopsys save package
#             Routines associated with saving the current simulation state
#             for later restore
#             For example:
#                 synopsys::save save.dat
#
#             Save command can also save the hardware state in simXL by using the option "-hwstate".
#             For example:
#                 save -hwstate filename
#
#    Author:  Yu Zhang

package require Tcl 8.3

package provide save 1.0

;#
;#  Extend the 'synopsys' package to support 'save'
;#
namespace eval synopsys {

    proc save { args } {
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "save" ]
        if {$validState != "OK" } {
            return -code error $validState
        }
        set isSaveHwState 0

        ;# fix for wrapper in DVE/auxx/gui/dve/ucliLoad.tcl
        if { [llength $args] == 1 } {
            set args [lindex $args 0]
        } elseif { [llength $args] == 2 } {
            if { [info exists synopsys::env(hasZebu)] } {
                set arg0 [lindex $args 0]
                if { [synUtils::matches "-hwstate" $arg0] } {
                    set arg1 [lindex $args 1]
                    if { [regexp {^-.*} $arg1] } {
                        return [help synopsys::save]
                    }
                } else {
                    return -code error [synUtils::ucliMsgReport UCLI-063 $args save]
                }
                set isSaveHwState 1
            } else {
                return -code error [synUtils::ucliMsgReport UCLI-062 save]
            }
        } else { 
            if { [info exists synopsys::env(hasZebu)] } {
                return -code error [synUtils::ucliMsgReport UCLI-063 $args save]
            } else {
                return -code error [synUtils::ucliMsgReport UCLI-062 save]
            }
        }

        if { [regexp {^-.*} $args] && !$isSaveHwState } {
            return [help synopsys::save]
        }
        set retVal [save::safeSavePlace $save::_stopReason]
        if {$retVal != ""} {
            return -code error $retVal;
        }

        if {[checkpoint::executionInPast]} {
            return -code error [synUtils::ucliMsgReport UCLI-SAVE-STATE-IN-PAST]
        }

        #Handling of hwstate save. 
        if {$isSaveHwState} {
            set fileName $arg1
            puts "Started savehwstate block..."
            set rtn [synUtils::sendTool _icl_saveOptions "-hwstate" $fileName] 
            puts "Ended savehwstate block..."
        } else {
            set fileName $args

            set retVal [save::storeSaveUcliFile $fileName]

            synUtils::beginSaveBlock
            ;#puts "Started save block..."
            register::preExists "synopsys::save" [list $args]
            if { [ucliCore::isNativeUcliMode] } {
                set r1 [cbug::save_sc_cb_]
            }
            set rtn [synUtils::sendTool _icl_save $fileName]
            register::postExists "synopsys::save" $rtn $args
            ;#puts "End save block..."

            if {$rtn == "simxlrestoreucli"} {
                #Simxl V2Z mode restore. Force the control to the ucli prompt
                # Cleanup all the open dump files
                dump::prerestore
                synUtils::endSaveBlock
                return -code return;
            }
            if {$rtn == "simxlrestore"} {
                #Simxl V2Z mode restore.
                # Cleanup all the open dump files
                dump::prerestore
            }
            synUtils::endSaveBlock
        }
        return $rtn
    }
}


;# -----------------------------------------------------------
;#  Save namespace
;# -----------------------------------------------------------

namespace eval save {

    variable _ICL         ;# store ICL with command options

    # Fill ICL supported
    array set _ICL { save _icl_save }

    # debug variables
    variable _cTrace 0
    # flag indicate that hit a break point
    variable _stopReason "";
}

;# ----------------------------------------------------------
;# Save check routins
;# ----------------------------------------------------------
proc save::safeSavePlace {stopReason} {
    switch -exact -- $stopReason {
        watch 
        {
            return [synUtils::ucliMsgReport UCLI-123];
        }
    }
    return "";
}

;# -----------------------------------------------------------
;#  Save initialization routines
;# -----------------------------------------------------------
proc save::_init { } {
}

namespace eval save { _init }   ;# force initial settings


# Save user-defined procs and vars' name for restore
# if needed.
proc save::saveUserDefinedProcs {fileId} {
    # We save all TCL-vars together with their values,
    # so that they can be used after restore in the user
    # script if needed.
    set diff_var [save::getUserdefinedVars]

    set diff_proc ""
    if {[watch::hasBreakpointsWithCommand]} {
        # We don't save bodies of TCL-procs, only their names.
        # Then the warning is issued after restore.
        # The warning is only needed when there are
        # breakpoints with '-command', since 
        # the command action can use some of the procs.
        set diff_proc [save::getUserdefinedProcs]
    }

    if { [llength $diff_var] || [llength $diff_proc] } {
        set m ""
        foreach i $diff_var {
            if { [array exists ::$i] } {
                lappend m "1 $i \{[array get ::$i]\}"
            } else {
                upvar #0 $i v
                array unset tmp
                set tmp($i) $v
                lappend m [array get tmp]
            }
        }
        puts $fileId "restore::warningForUserdefinedStuff \{$diff_proc\} \{$m\}"
    }
}


# Save UCLI internal state into the given TCL-file
# (which will be sourced by restore).
proc save::storeSaveUcliFile {fileName {isPreSsave 0}} {
    # Ensure directory exists (to allow saving to non-existing subdirectory).
    # Suppress error since it will already be handled for "open" command.
    catch {file mkdir [exec dirname $fileName]} unused
    if [catch {open $fileName.ucli w} fileId] {
        puts stderr "Cannot open $fileName.ucli: $fileId"
    } else {
        ;# save command history
        set his [history]
        regsub -all -line {^ *[0-9]+ } $his {} his ;# remove command id
        set his [split $his \n] ;# each line being rounded up with {}
        puts $fileId "restore::restoreHistory {$his}"

        ;# save the breakpoint information to $fileName.ucli
        puts $fileId "watch::restore [watch::save]"
        puts $fileId "watch::restore1 [watch::save1]"
        puts $fileId "watch::restoreUvmBreakpoints [watch::saveUvmBreakpoints]"

        ;# save internal BP list for 'run -keep'
        puts $fileId "run::runkeep_restore [run::runkeep_save]"

        ;# save config
        puts $fileId "config::restore [config::save]"

        ;# save dump file
        puts $fileId "dump::restore \{[dump::save]\} \{[dump::saveFidToMsv]\} \{[config dumpdefault]\}"

        ;# save listing position
        if !$isPreSsave {
            puts $fileId "listing::restore [listing::save]"
        }

        ;# save miscellaneous environment
        puts $fileId "synEnv::restore [synEnv::save]"
        puts $fileId "synEnv::restore1 [synEnv::save1]"
        puts $fileId "synEnv::restore2 [synEnv::save2]"

        saveUserDefinedProcs $fileId
        close $fileId
    }
}

proc save::history {} {
    set his [::history]
    regsub -line -all {^\ *[0-9]* } $his {} his
    return $his
}

proc save::listcomp {a b} {
    set diff {}
    foreach i $a {
        if {[lsearch -exact $b $i]==-1} {
            lappend diff $i
        }
    }
    return $diff
}

proc save::getUserdefinedProcs { } {
    set diff_proc {}
    set cur_proc_list [info procs ::*]
    set diff_proc [save::listcomp $cur_proc_list $ucliCore::_procs_list]
    return $diff_proc
}

proc save::getUserdefinedVars {} {
    set diff_var {}
    set cur_var_list [info globals]
    set diff_var [save::listcomp $cur_var_list $ucliCore::_vars_list]
    return $diff_var
}

#-----------------------------------------------------------------
#  Man/help for 'save'
#-----------------------------------------------------------------

helpdoc set {synopsys::save} {
    brief    [save::_manSaveText]
    usage    [save::_manSaveUsage]
    examples [save::_manSaveExamples]
    options  { subst }
}

;#  Callable from outside
;#  usage: save::help [text|info|full|example]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
;#       'full' gives long  description
;#       'example' display examples
proc save::help { {type text} } {
    variable _ICL
    set msg ""
    # return if 'save' not registered
    ;# if { ! [synUtils::checkSupported save _ICL] } { return }

    switch -glob -- $type {
        text { append msg  [_manSaveText ] }
        info { append msg [_manSaveInfo ] }
        full { append msg [_manSaveFull ] }
        example { append msg [_manSaveExamples ] }
        default { append msg [_manSaveInfo] }
    }
    return $msg
}

proc save::_manSaveText { } {
    if { [info exists synopsys::env(hasZebu)] } {
        return "Save simulation state into a file or Save current hardware state into a file, when -hwstate option is specified"
    } else {
        return "Save simulation state into a file"
    }
}

;#
;#  Return the valid options for the command '-info'
;#
proc save::_manSaveInfo { } {
    set msg "[_manSaveText]\n"
    append msg "usage: \n"
    append msg "[_manSaveUsage]\n"
    return [string trim $msg]
}

proc save::_manSaveUsage { } {
    append msg "    save <file>\n"
    if { [info exists synopsys::env(hasZebu)] } {
        append msg "    save -hwstate <file>\n"
    }
    return [string trimright $msg]
}


;#
;#  Full help for save (help -full save)
;#
proc save::_manSaveFull {} {
    set msg "[_manSaveInfo]\n"
    append msg "\nExamples:\n"
    append msg "[_manSaveExamples]"
    return $msg
}

;#
;#  Save examples
;#
proc save::_manSaveExamples {} {

    set prompt [help::getPrompt]
    append msg "$prompt" "save save.dat\n"
    if { [info exists synopsys::env(hasZebu)] } {
        append msg "$prompt" "save -hwstate save.dat\n"
    }
    return $msg
}
