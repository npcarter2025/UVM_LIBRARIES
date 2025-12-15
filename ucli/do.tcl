package require Tcl 8.3

package provide do 1.0

namespace eval synopsys::do {
    ;#
    ;# The 'do' command reads "macro" files.  Macro files are identical
    ;# to 'source' command files except for additional procs that are
    ;# enabled when running them as macros: onbreak, onerror, onfail, pause, resume,
    ;# abort and status.  See the help procs for details on each command.
    ;#

    variable macro_stack       ;# array of open macro files
    variable macro_index 0     ;# top of the stack (0 = empty stack)
    variable stack_trace ""    ;# stack trace of nested macros (if error)

    ;# to save macro_index if start_verdi or Verdi Attaching Simv in pause mode
    ;# resume/abort for this 'pause' will be ignored in Verdi
    variable pause_macro_index_in_vas -1

    variable stop_and_abort_scripts 0

    ;# In Verdi new Unified TCL flow, Verdi sent "do" command to UCLI
    ;# UCLI should give control back to Verdi when "do" command is done
    ;# This is the array of macro_index in which Verdi has control
    variable macro_index_interactive 0

    ;# To distinguish different type of 'pause' internally used
    ;# 0(default) : not internal 'pause', from input or script
    ;# 1          : do -dofile -pause <file>
    ;# 2          : do -pause    (TODO: => do -nofilepause 2)
    ;# 3          : do -nofilepause 3 <idx>     (Ctrl_C during 'run -keep *')
    ;# <nofile>   : do -nofilepause <nofile> [<args>]
    ;# -1         : Verdi temp pausing 'do <file>' in UCLI
    ;# -2         : after 'restore' in nativeUCLI flow in 'run -keep' pause,
                  # make internal pause when executing 'do -dofile ...'
    variable internal_pause_type 0

    ;#
    ;# TCL_OK               Command completed normally; the interpreter's
    ;#                      result contains the command's result.
    ;# TCL_ERROR            The command couldn't be completed successfully;
    ;#                      the interpreter's result describes what went wrong.
    ;# TCL_RETURN           The command requests that the current procedure
    ;#                      return; the interpreter's result contains the
    ;#                      procedure's return value.
    ;# TCL_BREAK            The command requests that the innermost loop
    ;#                      be exited; the interpreter's result is meaningless.
    ;# TCL_CONTINUE         Go on to the next iteration of the current loop;
    ;#                      the interpreter's result is meaningless.
    ;#
    variable TCL_OK          0
    variable TCL_ERROR       1
    variable TCL_RETURN      2
    variable TCL_BREAK       3
    variable TCL_CONTINUE    4
    variable doFileOption    0

    ;#
    ;# Used for assembling a more complete command 
    ;#
    variable nBrackets  0
    variable nBraces    0

    ;#
    ;# Each entry in the stack has the fields listed below.  The 1st
    ;# value is the field name, the 2nd is the field's default value.
    ;#
    array set macro_fields { filename {}     }  ;# file name
    array set macro_fields { lineidx  0      }  ;# current line number, OR
                                                ;# index number if 'do -nofilepause * [<idx>]'
    array set macro_fields { chan     0      }  ;# file ptr (from open cmd)
    array set macro_fields { state    read   }  ;# one of 'read', 'abort' or 'onbreak'
    array set macro_fields { args     {}     }  ;# macro args => $1, $2, ...

    if {[info exists ::env(VCS_RUNNING_REGRESSION)] || [info exists ::env(VCS_UCLI_DO_PAUSE)] || [info exists ::env(VCS_USE_OLD_IOPTION)] || [info exists ::env(VCS_UCLI_VERA_LSF)]} {
        array set macro_fields { bscript  {}     }  ;# the onbreak script (if any)
    } else {
        array set macro_fields { bscript  {resume} }
    }
    array set macro_fields { bline    0      }  ;# line number of onbreak script
    array set macro_fields { escript  {}     }  ;# the onerror script (if any)
    array set macro_fields { fscript  {}     }  ;# the onfail script (if any)
    array set macro_fields { eline    0      }  ;# line number of onerror script
    array set macro_fields { fline    0      }  ;# line number of onfail script
    array set macro_fields { command  {}     }  ;# command being executed
    array set macro_fields { trace    0      }  ;# display command line
    array set macro_fields { echo     0      }  ;# display response
    array set macro_fields { nofile   0      }  ;# for cmd "do -nofilepause <nofile>"

    ;#
    ;# Auto-magically create get/set procs for each macro field.
    ;#
    foreach { name defval } [array get macro_fields] {
        ;#
        ;# proc to access the record at the top of the stack (current macro)
        ;#
        proc macro_$name { args } [format {
            variable macro_stack
            variable macro_index
            if { [llength $args] } {
                set macro_stack($macro_index,%s) [lindex $args 0]
            }
            return $macro_stack($macro_index,%s)
        } $name $name]

        ;#
        ;# proc to access the record N levels down the stack (less efficient)
        ;#
        proc macro_n_$name { n args } [format {
            variable macro_stack
            variable macro_index
            set i [::expr $macro_index - $n]
            if { [llength $args] } {
                set macro_stack($i,%s) [lindex $args 0]
            }
            return $macro_stack($i,%s)
        } $name $name]
    }

    proc macro_fname {} {
        variable macro_stack
        variable macro_index
        # skip internal 'do -nofilepause *'
        for { set n $macro_index } { $n } { incr n -1 } {
            if !$macro_stack($n,nofile) {
                return $macro_stack($n,filename)
            }
        }
        return ""
    }

    proc macro_lineno {} {
        variable macro_stack
        variable macro_index
        # skip internal 'do -nofilepause *'
        for { set n $macro_index } { $n } { incr n -1 } {
            if !$macro_stack($n,nofile) {
                return $macro_stack($n,lineidx)
            }
        }
        return 0
    }

} ;# namespace synopsys::do

;# ---------------------------------------------------------------------------

proc synopsys::do_script {} {
    set filename [synEnv::getValue doFilename]
    if { $filename != "" } {
        return [do $filename]
    }
    return
} ;# synopsys::do_script

;# ---------------------------------------------------------------------------

proc synopsys::do::skip_comment {line comment_continue} {
    upvar 1 $comment_continue comment_cont
    set stripped_line [string trim $line]
    if {$comment_cont || [string match {#*} $stripped_line] || [string match {;#*} $stripped_line]} {
        if {[string match {*\\} $stripped_line]} {
            set comment_cont 1
        } else {
            set comment_cont 0
        }
        return 1
    }
    set comment_cont 0
    return 0
} ;# synopsys::do::skip_comment

;# ---------------------------------------------------------------------------

proc synopsys::countBracketsBraces { line } {
    if { [synUtils::isMergeLinesOn] == 0 } {
        return
    }
    foreach x [split $line {}] {
        if { [ string equal $x "#" ] } {
            break
        } elseif { [ string equal $x ";#" ] } {
            break
        } elseif { [ string equal $x "\[" ] } {
            incr do::nBrackets 1
        } elseif { [ string equal $x "\]" ] } {
            if {$do::nBrackets > 0} {
                incr do::nBrackets -1
            }
        } elseif { [ string equal $x "\{" ] } {
            incr do::nBraces 1
        } elseif { [ string equal $x "\}" ] } {
            if {$do::nBraces > 0} {
                incr do::nBraces -1
            }
        }
    }
}

;# ---------------------------------------------------------------------------
;#  The code in synopsys::do shares many of the same functionality found in
;#  C++ function guiSource().  If you change synopsys::do, then please review
;#  guiSource() to see if the change is also needed there.
;#
;#  Note there a 2 versions of guiSource(), one for ucli2Proc
;#  (DVE/Prod/NoGui/noGuiMain.cxx) and the other for native ucli
;#  (vgcommon/ucli_interface/nativeUcli.C).
;# ---------------------------------------------------------------------------

proc synopsys::do { args } {
    variable do::macro_stack
    variable do::macro_index
    variable do::stack_trace
    variable do::TCL_OK
    variable do::TCL_ERROR
    variable do::TCL_RETURN
    variable do::TCL_BREAK
    variable do::TCL_CONTINUE
    variable do::doFileOption
    variable do::internal_pause_type
    variable do::macro_index_interactive
    variable do::stop_and_abort_scripts

    set internal_pause_type 0
    set nofilepause 0

    set arglen [llength $args]

    if { $arglen == 0 } {
        return [help synopsys::do]
    }

    if { $macro_index == 0 } {  ;# root macro
        set echo 0
        set trace 0
        set do::doFileOption  0          ;# simv -i option uses do
    } else {                    ;# inherit from parent
        set echo [do::macro_echo]
        set trace [do::macro_trace]
    }

    ;#
    ;# If the cmd line has -trace or -echo but no filename,
    ;# then the command is modifying the current macro.
    ;# If there *is* a filename, the flags are modifying the
    ;# macro we're going to open, not the current one.
    ;#

    array set flags {}          ;# -echo, -trace, ...
    array set flagorder {}      ;# keep track for return val
    set filename ""             ;# macro to open
    ;# set do::doFileOption  0          ;# simv -i option uses do
    global tcl_prompt1

    for {set i 0} {$i < $arglen} {incr i} {
        set arg [lindex $args $i]

        if { [synUtils::matches "-help" $arg] } {
            return [help synopsys::do]

        } elseif { [synUtils::matches "-echo" $arg] } {
            set nextarg [do::next_arg $args $i]
            if { [do::is_on_off_value $nextarg] } {
                incr i
                set flags(echo) [do::get_on_off_bool $nextarg]
            } else {
                set flags(echo) ""
            }
            set flagorder($i) echo

        } elseif { [synUtils::matches "-trace" $arg] ||
            [synUtils::matches "-traceall" $arg] } {
            ;# -traceall is obsolete (but keep to support old scripts)
            set nextarg [do::next_arg $args $i]
            if { [do::is_on_off_value $nextarg] } {
                incr i
                set flags(trace) [do::get_on_off_bool $nextarg]
            } else {
                set flags(trace) ""
            }
            set flagorder($i) trace

        } elseif { [synUtils::matches "-dofile" $arg] } {
            set do::doFileOption 2
            if $run::runkeep_restore_pause {
                set run::runkeep_restore_pause 0
                set internal_pause_type -2
            }

        } elseif { [synUtils::matches "-pause" $arg] } {
            ;# internal-use-only to support unified TCL in Verdi
            if $arglen>1 {
                set internal_pause_type 1
            } else { ;# internal usage of "do -pause"
                set internal_pause_type 2
                set filename [ucliCore::getVerdiPauseFilename]
                exec touch $filename
            }
 
        } elseif { [synUtils::matches "-nofilepause" $arg] } {
            ;# internal-use-only to create a marco level without file
            ;# and then execute 'pause'
            set internal_pause_type [set nofilepause [lindex $args [incr i]]]
            set args [lrange $args [incr i] end]
            break

        } else {
            set filename $arg
            set args [lrange $args $i end]
            break
        }
    }
    if { $filename == "" && !$nofilepause } {
        if { $macro_index && [array get flags] != "" } {
            ;# We're in a macro, so ok to set or query the current state
            ;# Note: we need to return the results in the same order the
            ;# flags were given, eg: "do -echo -trace" returns {on off}.
            set result ""
            foreach i [lsort -integer [array names flagorder]] {
                set name $flagorder($i)
                if { $flags($name) != "" } {
                    eval do::macro_$name $flags($name) ;# set value
                }
                lappend result [do::get_on_off_string [do::macro_$name]]
            }
            return $result  ;# may be a list
        }
        set msg {"-trace [on/off] -echo [on/off]"}
        return -code error [synUtils::ucliMsgReport UCLI-154 do $msg do]
    }

    if !$nofilepause {
        ;#
        ;# have a filename... flags can only set, not query
        ;#

        if { [array get flags] != "" } {
            foreach name [array names flags] {
                if { $flags($name) != "" } {
                    eval set $name $flags($name)
                } else {
                    eval set $name 1
                }
            }
        }

        ;#
        ;# find file and try to open it
        ;#

        set filename [do::find_macro_file $filename]
        if { ![file exists $filename] } {
            return -code error [synUtils::ucliMsgReport UCLI-085 $filename "File does not exist" "do" ]
        } elseif { ![file readable $filename]} {
            return -code error [synUtils::ucliMsgReport UCLI-083 $filename do ]
        } elseif { [file isdirectory $filename] } {
            return -code error [synUtils::ucliMsgReport UCLI-084 $filename do]
        }

        set errorCode ""
        if { [catch { set chan [open $filename r] } msg] } {
            set myStr [lindex $errorCode 2]
            set errStr [ join $myStr " "]
            return -code error [synUtils::ucliMsgReport UCLI-085 $filename $errStr "do" ]
        }
    }

    set isVerdiNewUnifiedTCL [expr [llength $ucliCore::verdiDoCmdTags]==2]
    if { [lindex $macro_index_interactive end]==$macro_index } {
        set isInteraciveLevel 1
        if $isVerdiNewUnifiedTCL {
            set printVerdiDoCmdTags 1
        } else {
            set printVerdiDoCmdTags 0
        }
    } else {
        set isInteraciveLevel 0
        set printVerdiDoCmdTags 0
    }

    ;#
    ;# start a new macro entry
    ;#

    do::push_macro_stack

    if !$nofilepause {
        do::macro_filename $filename   ;# save input info ...
        do::macro_chan $chan
        do::macro_args $args
        do::macro_trace $trace
        do::macro_echo $echo
    } else {
        do::macro_nofile $nofilepause
        if $nofilepause==3 {do::macro_lineidx $args}
    }

    ;#storeTclScriptName $filename

    if {[info exists ::env(VCS_RUNNING_REGRESSION)] } {
        do::macro_trace 1
    }
    ;# doFileOption simv -i file or simv -do file.

    set cmdEchoCfg on
    set cmdEcho 1
    if { $do::doFileOption } {
        if {[catch {config::getEntry cmdecho} cmdEchoCfg]} { set cmdEchoCfg "on" }
        if {[string equal $cmdEchoCfg "off"]} { set cmdEcho 0 }

        if { $do::macro_index == 1 } {
            array set macro_fields { bscript  {resume} }
        }
    }
    set doVerboseCfg off
    set doVerbose 0
    if {[catch {config::getEntry doverbose} doVerboseCfg]} { set doVerboseCfg "off" }
    if {[string equal $doVerboseCfg "on"]} {
        do::macro_trace 1
        do::macro_echo 1
        set doVerbose 1
    }
    set cur_trace [do::macro_trace]
    set cur_echo [do::macro_echo]
    set cur_doverbose $doVerbose
    if { $cmdEcho == 0 } {
        do::macro_trace 0
        do::macro_echo 0
        set doVerbose 0
    }
    do::setup_macro_namespace   ;# setup stuff that macros reference

    if { [ucliGUI::guiActive] } {
        set gui_mode 1
    } else {
        set gui_mode 0
    }

    if {0} {
        ;# NOTE: I tried to set the name for [info script] to use
        ;# but doing so exposes a CCI bug (which causes some regresion
        ;# tests to fail.)  - mchapman
        set prev_script_name [info script] ;# remember previous name
        catch { info script $filename }    ;# set current script name
    }

    ;#
    ;# On each loop, read one line of the macro file.
    ;#
    ;# Note: for multi-line commands, $cmd_start records the line number
    ;# of the first line of the command.  This is especially important for
    ;# errors like a missing close-quote, which can gobble up a whole file.
    ;#
    set rcode $TCL_OK                  ;# the status of the last cmd run
    set result ""                      ;# the result of the last cmd run
    set stack_trace ""                 ;# macro stack trace (if error)
    set cmdbuf ""
    set cmd_start 1                    ;# lineno of cmd (for error message)
    set comment_continue 0
    set tcl_cmd_incomplete 0

    ;# set doFileOpt $do::doFileOption

    set skipLineVal [synUtils::getSkipLinesCnt]

    set do::nBrackets 0
    set do::nBraces   0

    while { $macro_index } {
        if $internal_pause_type {
            pause
            if $nofilepause {
                if $nofilepause==3 {set result [string equal [do::macro_state] "abort"]}
                break
            }
        } elseif $isVerdiNewUnifiedTCL {
            if [ucliIsScriptPauseByVerdi] {
                puts "[lindex $ucliCore::verdiDoCmdTags 0]temp_pause[lindex $ucliCore::verdiDoCmdTags 1]"
                set internal_pause_type -1
                pause
            }
        }
        if { "[do::macro_state]" == "abort" } {  ;# abort processing this file
            break
        }

        if $printVerdiDoCmdTags==1 {
            puts "[lindex $ucliCore::verdiDoCmdTags 0]$macro_index[lindex $ucliCore::verdiDoCmdTags 1]"
            set printVerdiDoCmdTags 2
        }

        incr macro_stack($macro_index,lineidx)    ;# direct access (more efficient)
        set chan [do::macro_chan]

        catch { gets $chan line }                ;# get next line

        if { [eof $chan] && ![string length $line]} {
            break
        }

        set curLine [do::macro_lineidx]

        if { $skipLineVal >= $curLine } { ::continue }
        if {$skipLineVal} {
            ;# lines skip finished set the skipLines to 0,
            ;# so the followed source command will not skip lines.
            synUtils::setSkipLines 0
            set skipLineVal 0
        }
        if {$do::doFileOption && $macro_index == 1 && !$doVerbose && $cmdEcho} {
            if {[string length $line]} {
                if {!$gui_mode} {
                    if {!$tcl_cmd_incomplete} {
                        puts "[$tcl_prompt1]$line"
                    } else {
                        puts $line
                    }
                } else {
                    ;# gui mode dont write to history pane, just log.
                    ;# when doFileOption==2, skip one line for sim banner.
                    if {!$tcl_cmd_incomplete} {
                        if {$do::doFileOption == 2 } {
                            set do::doFileOption 1
                            writeHistoryLog "\n"
                        }
                        writeHistoryLog "[ucli::get_tcl_prompt1]$line\n"
                    } else {
                        writeHistoryLog "$line\n"
                    }
                }
                ;# writeKeyLog found in Dve noGuiMain.cxx
                writeKeyLog $line\n
            }
        } elseif { [do::macro_trace] } {
            ;# when doFileOption==2, skip one line for sim banner.
            if {$gui_mode && $do::doFileOption == 2  } {
                set do::doFileOption 1
                writeHistoryLog "\n"
            }
            puts [format "%4d  %s" [do::macro_lineidx] $line]
        }
        ;# check for unmatched braces on comment line (see 9000090714)
        if { [do::skip_comment $line comment_continue] } {
            set cmd_start [expr [do::macro_lineidx] + 1]
            ::continue
        }

        countBracketsBraces $line
        append cmdbuf $line

        if { [synUtils::isMergeLinesOn] == 1 } {
            if { $do::nBrackets > 0 || $do::nBraces > 0 } { ;# has open-brace or trailing '\'
                append cmdbuf "\n"
                set prompt "> "
                set tcl_cmd_incomplete 1
                ::continue                           ;# get another line
            }
        }

        if { ![do::info_complete $cmdbuf] } {    ;# has open-brace or trailing '\'
            append cmdbuf "\n"
            set prompt "> "
            set tcl_cmd_incomplete 1
            ::continue                           ;# get another line
        }
        set tcl_cmd_incomplete 0

        ;#
        ;# we now have a complete command
        ;#

        set do::nBrackets 0
        set do::nBraces   0

        set cmdbuf [string trim $cmdbuf]

        if { [string length $cmdbuf] } {

            ;# record last command (for the status display)
            set cmd [lindex [split $cmdbuf "\n"] 0]
            if { [string length $cmd] < [string length $cmdbuf] } {
                append cmd " ..."
            }
            do::macro_command $cmd

            if { $gui_mode } {
                ;# will ensure GUI updates are performed after the command
                set cmdbuf "gui_sim_eval {$cmdbuf}"
            }

            ;#
            ;# evaluate the TCL command
            ;#
            set rcode [catch { uplevel 1 $cmdbuf } result]
            set lastcmd $cmdbuf
            set cmdbuf ""
            ;# echo result, if enabled

            ;# restore doFileOption in case do cmd executed
            ;# set do::doFileOption $doFileOpt
            if { $do::doFileOption } {
                set oldCmdEchoCfg $cmdEchoCfg
                if {[catch {config::getEntry cmdecho} cmdEchoCfg]} { set cmdEchoCfg "on" }
                if {![string equal $oldCmdEchoCfg $cmdEchoCfg]} {
                    if {[string equal $cmdEchoCfg "off"]} {
                        do::macro_trace 0
                        do::macro_echo 0
                        set doVerbose 0
                        set cmdEcho 0
                    } else {
                        do::macro_trace $cur_trace
                        do::macro_echo $cur_echo
                        set doVerbose $cur_doverbose
                        set cmdEcho 1
                    }
                }
            }

            if { $result != "" && $cmdEcho } {
                if { [do::macro_echo] || $do::doFileOption && $do::macro_index == 1 } {
                    if { $gui_mode && $do::doFileOption && $do::macro_index == 1 && !$doVerbose} {
                        writeHistoryLog "$result\n"
                    } elseif {$rcode != $TCL_ERROR} {
                        puts $result
                    }
                }
            }

            if $stop_and_abort_scripts==1 {
                set rcode $TCL_ERROR
                set result "The script is manually stopped. The remaining commands and onerror/onbreak scripts are aborted."
                set stop_and_abort_scripts 2
            }

            if { $rcode == $TCL_RETURN } {  ;# exit from the macro script
                ;# in case of 'do' in a TCL loop such as 'for ... {do <file1>}"
                ;# executed in 'do <file0>', rcode should be kept being TCL_RETURN
                ;# when status of <file0> is abort; otherwise, changing to TCL_OK
                if {$macro_index == 1 || [do::macro_n_state 1] != "abort"} {
                    set rcode $TCL_OK
                }
                set result ""
                break

            } elseif { $rcode == $TCL_ERROR || $rcode == $TCL_BREAK || $rcode == $TCL_CONTINUE } {

                ;# cmd eval error ... run onerror script
                set rcode [catch {
                    do::run_onerror_script $rcode $result $lastcmd [do::macro_fname] $cmd_start
                } result]

                if { $rcode == $TCL_ERROR } {
                    ;# an error was raised in the onerror script (either accidental
                    ;# or intentional), or there was no onerror script defined.
                    ;# in either event, abort this macro.
                    break
                }
            }
            set rcode $TCL_OK

        } ;# if $cmdbuf != ""

        if { [eof $chan] } {
            break
        }

        ;# to handle Verdi Attaching/Detaching simv
        if { [info commands setUcliVerdiStatus] != ""} {
            set curStatus [setUcliVerdiStatus]
            if { $curStatus == 7 } { ;# ucliSigHandling
                set curStatus 2
                setUcliVerdiStatus 2
            }
            if { $curStatus == 2 } { ;# ucliVerdiAttaching
                set rcode [catch { uplevel 1 ucliAttachedByVerdi } result]
                puts $result
            }
        }

        ;# set the starting line number of the next command
        set cmd_start [expr [do::macro_lineidx] + 1]

    } ;# while

    if $stop_and_abort_scripts {
        if $isInteraciveLevel {
            set stop_and_abort_scripts 0
        }
    } elseif { $cmdbuf != "" } {
        ;# have an unfinished command

        ;# generate an error msg for it
        set rcode [catch { uplevel 1 $cmdbuf } result]

        ;# run the onerror script
        set rcode [catch {
            do::run_onerror_script $rcode $result $cmdbuf [do::macro_fname] $cmd_start
        } result]

        if { $rcode != $TCL_ERROR } {
            ;# error was handled by the onerror script
            set result ""
        }
    }

    if $printVerdiDoCmdTags==2 {
        set result "[lindex $ucliCore::verdiDoCmdTags 0]$macro_index,$rcode,$result[lindex $ucliCore::verdiDoCmdTags 1]"
    }

    if {0} {
        catch { info script $prev_script_name }  ;# restore previous name
    }

    ;# pop this macro file off the stack, this will close the file ptr
    ;# and discard any onbreak or onerror scripts defined in this macro.
    do::pop_macro_stack

    ;# reset the global namespace back to the previous macro's settings
    do::setup_macro_namespace

    ;# In temp pause mode, some errors will be handled by bgerror.
    ;# wait bgerror execuates
    if { $ucliCore::tempPauseFlag == 1 } {
        update idle
    }

    return -code $rcode -errorinfo $stack_trace $result

} ;# synopsys::do

;# ---------------------------------------------------------------------------

proc synopsys::onbreak { args } {
    variable do::macro_index

    if { [synUtils::matches "-help" $args] } {
        return [help synopsys::onbreak]
    }
    if { $macro_index == 0 } {
        if { ![info exists ::env(VCS_RUNNING_REGRESSION)] } {
            return [synUtils::ucliMsgReportWarn UCLI-CMD-IGNOR onbreak "the incorrect usage in the interactive mode" "Please make sure the command is executed in a TCL (macro) script file by runtime option '-i|-do <file>' or UCLI 'do <file>' command"]
        }
        return                 ;# command disabled
    }

    set arglen [llength $args]

    if { $arglen == 0 } {      ;# return the current script
        return [do::find_bscript]

    } elseif { $arglen == 1 } {
        ;# replace the existing script (if any)
        do::macro_bscript [string trim [lindex $args 0]]
        do::macro_bline [do::macro_lineno]

    } else {
        return -code error [synUtils::ucliMsgReport UCLI-112 onbreak "at most one argument" onbreak]
    }
    return [do::find_bscript]
} ;# synopsys::onbreak

;# ---------------------------------------------------------------------------

proc synopsys::onerror { args } {
    variable do::macro_index

    if { [synUtils::matches "-help" $args] } {
        return [help synopsys::onerror]
    }

    if { $macro_index == 0 } {
        if { ![info exists ::env(VCS_RUNNING_REGRESSION)] } {
            return [synUtils::ucliMsgReportWarn UCLI-CMD-IGNOR onerror "the incorrect usage in the interactive mode" "Please make sure the command is executed in a TCL (macro) script file by runtime option '-i|-do <file>' or UCLI 'do <file>' command"]
        }
        return                 ;# command disabled
    }

    set arglen [llength $args]

    if { $arglen == 0 } {      ;# return the current script
        return [do::find_escript]

    } elseif { $arglen == 1 } {
        ;# replace the existing script (if any)
        do::macro_escript [string trim [lindex $args 0]]
        do::macro_eline [do::macro_lineno]

    } else {
        return -code error [synUtils::ucliMsgReport UCLI-112 onerror "at most one argument" onerror ]
    }
    return [do::find_escript]
} ;# synopsys::onerror

;# ---------------------------------------------------------------------------

proc synopsys::onfail { args } {
    variable do::macro_index

    if { [synUtils::matches "-help" $args] } {
        return [help synopsys::onfail]
    }

    if { $macro_index == 0 && ![info exists ::env(VCS_RUNNING_REGRESSION)] } {
        return [synUtils::ucliMsgReportWarn UCLI-CMD-IGNOR onfail "the incorrect usage in the interactive mode" "Please make sure the command is executed in a TCL (macro) script file by runtime option '-i|-do <file>' or UCLI 'do <file>' command"]
    }

    if { $ucliCore::nativeUcliMode == 0 } {
        return [synUtils::ucliMsgReportWarn UCLI-CMD-IGNOR onfail "it is not supported when simulation is run with -ucli2Proc switch" "Please try this feature in default UCLI flow"]
    }

    set arglen [llength $args]

    if { $arglen == 0 } {      ;# return the current script
        return [do::find_fscript]

    } elseif { $arglen == 1 } {
        ;# replace the existing script (if any)
        do::macro_fscript [string trim [lindex $args 0]]
        do::macro_fline [do::macro_lineno]

    } else {
        return -code error [synUtils::ucliMsgReport UCLI-112 onfail "at most one argument" onfail ]
    }
    return [do::find_fscript]
} ;# synopsys::onfail

;# ---------------------------------------------------------------------------

proc synopsys::resume {args} {
    variable do::macro_index
    variable do::pause_macro_index_in_vas

    if { [synUtils::matches "-help" $args] } {
        return [help synopsys::resume]
    }

    if { $macro_index == 0 } {
        return                 ;# command disabled
    }

    if { $macro_index == $pause_macro_index_in_vas } {
        return [synUtils::ucliMsgReportWarn UCLI-CMD-IGNOR resume "the 'pause' mode is started in UCLI before Verdi attached to simv or launched by 'start_verdi'" "Please input 'detach_sim' first followed by 'resume'. For more details, please refer to \"Attaching a Running Simulation in Verdi\" section in the VCS and Verdi user guide"]
    }

    set arglen [llength $args]

    if { $arglen != 0 } {
        return -code error [synUtils::ucliMsgReport UCLI-061 resume]
    }

    if [llength $ucliCore::verdi_pause_macro_index] {
        for { set n 0 } { [lindex $ucliCore::verdi_pause_macro_index end-$n] \
                    == $macro_index - $n } { incr n } {
            # skip internal 'do -pause'
        }
        do::macro_n_state $n read           ;# switch back to reading the file
        return
    }

    do::macro_state read           ;# switch back to reading the file
    return
} ;# synopsys::resume

;# ---------------------------------------------------------------------------

proc synopsys::pause {args} {
    variable do::macro_index
    variable do::TCL_OK
    variable do::TCL_ERROR
    variable do::TCL_RETURN
    variable do::TCL_BREAK
    variable do::TCL_CONTINUE
    variable do::doFileOption
    variable do::pause_macro_index_in_vas
    variable do::internal_pause_type
    variable do::macro_index_interactive
    global tcl_prompt1
    global tcl_prompt2
    global gui_prompt

    if { [synUtils::matches "-help" $args] } {
        return [help synopsys::pause]
    }

    if { $macro_index == 0 || [do::macro_state] == "pause" } {
        return                 ;# command disabled
    }

    set arglen [llength $args]

    if { $arglen != 0 } {
        return -code error [synUtils::ucliMsgReport UCLI-061 pause]
    }

    ;# switch to stopped state so DVE will accept keyboard input
    set previous_sim_state [synEnv::getValue state]
    catch {set previous_GUI_state $ucliGUI::state}
    synEnv::setValue state "stopped"
    set ucliGUI::state [synEnv::getValue state]

    if { [ucliGUI::guiActive] } {
        set gui_mode 1
        if { [info exists gui_prompt] } {  ;# we'll restore this later
            set previous_gui_prompt $gui_prompt
        }
        set gui_prompt "pause>"
    } else {
        set gui_mode 0
    }

    switch $internal_pause_type {
        0 {
            puts "Pause in file [do::macro_fname], line [do::macro_lineno]"
            lappend macro_index_interactive $macro_index
        }
        1 {
            puts "Pause before file [do::macro_fname]. Please input 'resume' to continue executing the commands in the file, or input 'abort' to cancel it"
            lappend macro_index_interactive $macro_index
        }
        2 {
            lappend ucliCore::verdi_pause_macro_index $macro_index
        }
        3 {
            puts "Pause in command '[run::runkeep_curcmd]'"
        }
    }
    set internal_pause_type 0

    do::macro_state pause                    ;# enter pause mode

    set prompt $tcl_prompt1
    set cmdbuf ""
    set printPrompt 1

    if { [info commands set_sig_vas_in_waiting_input] == "" } {
        set isVerdiAttachable 0
    } else {
        set isVerdiAttachable 1
        proc checkVerdiAttaching {} {
            set uvs [setUcliVerdiStatus]
            if { $uvs == 7 } { ;# ucliSigHandling
                setUcliVerdiStatus 2 ;# ucliVerdiAttaching
                return 1
            }
            if { $uvs == 2} { return 1 }
            return 0
        }
    }

    set isVerdiAttaching 0

    while { $macro_index && "[do::macro_state]" == "pause" } {

        if { $printPrompt && !$gui_mode } {
            $prompt
        }

        if { $isVerdiAttachable } {
            if { $isVerdiAttaching || [set isVerdiAttaching [checkVerdiAttaching]] } {
                catch { uplevel 1 ucliAttachedByVerdi } result
                puts $result
                set isVerdiAttaching 0
                set prompt $tcl_prompt1
                set cmdbuf ""
                set printPrompt 1
                ::continue
            }
            if { $do::doFileOption == 0 } {
                set_sig_vas_in_waiting_input 1
            }
        }

        set nBytes  [gets stdin line]         ;# get next line

        if { $isVerdiAttachable && $do::doFileOption == 0 } {
            if { [set_sig_vas_in_waiting_input] == 0 } {
                set_sig_vas_in_waiting_input -1
                set printPrompt 0
                ::continue
            } else {
                set_sig_vas_in_waiting_input -1
            }
        }

        if { [eof stdin] } {
            break
        }

        if {$nBytes == -1} {
            set printPrompt 0
            set iclRtn [synopsys::readstdout]
            after 100
            ::continue                       ;# get another line
        }

        set printPrompt 1
        append cmdbuf $line

        if { ![do::info_complete $cmdbuf] } { ;# has open-brace or trailing '\'
            if { $isVerdiAttachable && [set isVerdiAttaching [checkVerdiAttaching]] } {
                synUtils::ucliMsgReportWarn UCLI-VERDI-ATTACH-REQUEST "current incompleted" "Please wait for Verdi's attaching"
                set printPrompt 0
                ::continue
            }
            append cmdbuf "\n"
            set prompt $tcl_prompt2
            ::continue                       ;# get another line
        }

        ;#
        ;# we now have a complete command
        ;#

        set cmdbuf [string trim $cmdbuf]

        if { [string length $cmdbuf] } {

            if { [info exists ::env(VCS_RUNNING_REGRESSION)] } {
                puts $cmdbuf
            }
            ;# writeHistoryLog implemented in Dve noGuiMain.cxx
            if { $do::doFileOption && $macro_index == 1} {
                set cmdEchoCfg "on"
                if {[catch {config::getEntry cmdecho} cmdEchoCfg]} { set cmdEchoCfg "on" }
                if {[string equal $cmdEchoCfg "on"]} { writeHistoryLog $cmdbuf\n }
            }

            if { $gui_mode } {
                ;# will ensure GUI updates are performed after the command
                set cmdbuf "gui_sim_eval {$cmdbuf}"
            } else {
                catch { history add $cmdbuf }  ;# catch needed for CCI bug
            }

            ;#
            ;# evaluate the TCL command in the calling routine's namespace
            ;#
            set rcode [catch { uplevel \#0 $cmdbuf } result]

            if { $rcode == $TCL_RETURN } {
                break

            } elseif { $rcode == $TCL_BREAK || $rcode == $TCL_CONTINUE } {
                set result "invoked \"[do::c2str $rcode]\" outside of a loop"
            }

            if { [string length $result] } {
                puts $result
            }
        }

        ;# reset loop variables
        set prompt $tcl_prompt1
        set cmdbuf ""

    } ;# while

    if [lindex $macro_index_interactive end]==$macro_index {
        set macro_index_interactive [lrange $macro_index_interactive 0 end-1]
    }

    if { $gui_mode } {
        if { [info exists previous_gui_prompt] } {
            set gui_prompt $previous_gui_prompt
        } else {
            unset gui_prompt
        }
    }

    synEnv::setValue state $previous_sim_state
    if {[info exists previous_GUI_state]} {
        set ucliGUI::state $previous_GUI_state
    } else {
        set ucliGUI:state $previous_sim_state
    }
    return
} ;# synopsys::pause

;# ---------------------------------------------------------------------------

proc synopsys::abort { args } {
    variable do::macro_stack
    variable do::macro_index
    variable do::pause_macro_index_in_vas

    if { [synUtils::matches "-help" $args] } {
        return [help synopsys::abort]
    }

    if { $macro_index == 0 } {
        return                 ;# command disabled
    }

    if { $macro_index == $pause_macro_index_in_vas } {
        return [synUtils::ucliMsgReportWarn UCLI-CMD-IGNOR abort "the 'pause' mode is started in UCLI before Verdi attached to simv or launched by 'start_verdi'" "Please input 'detach_sim' first followed by 'abort'. For more details, please refer to \"Attaching a Running Simulation in Verdi\" section in the VCS and Verdi user guide"]
    }

    if {[lindex $ucliCore::verdi_pause_macro_index end] == $macro_index} {
        if {$args == "-verdi"} {
            # only accept 'abort -verdi' for internal 'do -pause'
            set ucliCore::verdi_pause_macro_index [lreplace \
                    $ucliCore::verdi_pause_macro_index end end]
            do::macro_state abort
            return -code return
        }
    }

    set levels 1
    set arglen [llength $args]

    if { $arglen > 1 } {
        return -code error [synUtils::ucliMsgReport UCLI-112 abort {"[<n> | all]"} abort]

    } elseif { $arglen == 1 } {
        set arg [lindex $args 0]

        if { [synUtils::matches "all" $arg] } {
            set levels $macro_index   ;# abort all of the macro files

        } elseif { [regexp -- {^[1-9][0-9]*$} $arg] } {
            set levels $arg           ;# abort N number of files

        } else {
            return -code error [synUtils::ucliMsgReport UCLI-112 abort {"[<n> | all]"} abort]
        }
    }

    if [set sl [llength $ucliCore::verdi_pause_macro_index]] {
        set to_skip [lindex $ucliCore::verdi_pause_macro_index [incr sl -1]]
        for { set n 0 } { $levels && $n < $macro_index } { incr n } {
            if [expr $to_skip == $macro_index - $n] {
                # skip internal 'do -pause'
                if $sl {
                    set to_skip [lindex $ucliCore::verdi_pause_macro_index [incr sl -1]]
                } else {
                    set to_skip 0
                }
            } else {
                do::macro_n_state $n abort
                incr levels -1
            }
        }
        return
    }

    ;#
    ;# for the specified number of stack entries, set the 'state' field
    ;# to "abort"; this will cause each of the nested do commands to exit
    ;# as it pops back up for processing.
    ;#
    for { set n 0 } { $n < $levels } { incr n } {
        do::macro_n_state $n abort
    }

    ;# use code 'return' to break out of a for or while loop (if any)
    return -code return

} ;# synopsys::abort

;# ---------------------------------------------------------------------------

proc synopsys::status { args } {
    variable do::macro_index
    variable do::macro_stack
    variable do::macro_fields

    if { [synUtils::matches "-help" $args] } {
        return [help synopsys::status]
    }

    if { $macro_index == 0 } {
        return                 ;# command disabled
    }

    set result ""
    set debug 0
    set show_runkeep 0
    set arglen [llength $args]

    if { $arglen > 1 } {
        return -code error [synUtils::ucliMsgReport UCLI-112 status {"[file | line]"} status]
    } elseif { $arglen == 1 } {

        set arg [lindex $args 0]

        if { [synUtils::matches "file" $arg] } {
            return [do::macro_fname]

        } elseif { [synUtils::matches "line" $arg] } {
            return [do::macro_lineno]

        } elseif { [synUtils::matches "-runkeep" $arg] } {
            set show_runkeep 1

        } elseif { [string equal "-debug" $arg] } {
            set debug 1        ;# for internal use

        } else {
            return -code error [synUtils::ucliMsgReport UCLI-112 status {"[file | line]"} status]
        }
    }

    ;# loop though each level in the stack (starting at the last macro
    ;# loaded) and display filename, lineno and last cmd executed.

    for { set i 0 } { $i < $macro_index } { incr i } {
        set level [::expr $macro_index - $i]
        if { $debug } {     ;# display all fields
            append result "Macro $level:\n"
            foreach { name defval } [array get macro_fields] {
                append result [format "%10s = %s\n" $name [do::macro_n_$name $i]]
            }

        } elseif !$macro_stack($level,nofile) { ;# normal display
            foreach n { filename lineidx command bscript escript fscript } {
                set $n [do::macro_n_$n $i]
            }
            append result "Macro $level: file $filename, line $lineidx\n"
            append result "  executing command: \"$command\"\n"
            if { "$bscript" != "" } {
                append result "  onbreak script: {$bscript}\n"
            }
            if { "$escript" != "" } {
                append result "  onerror script: {$escript}\n"
            }
            if { "$fscript" != "" } {
                append result "  onfail script: {$fscript}\n"
            }
        } elseif { $show_runkeep && $macro_stack($level,nofile) == 3 } {
            append result "Macro $level: [run::runkeep_info $macro_stack($level,lineidx)]\n"
        }
    }

    return [string trim $result]
} ;# synopsys::status

;# ---------------------------------------------------------------------------

proc synopsys::halt {} {
    variable do::macro_index

    if { $macro_index == 0 } {
        return                 ;# command disabled
    }

    ;# Do we need to add additional tests here to limit the
    ;# places where halt can be called from???

    run_onbreak_script
    return
} ;# synopsys::halt

;# ---------------------------------------------------------------------------

proc synopsys::macro_is_running {} {
    variable do::macro_index
    variable do::macro_stack
    # skip internal 'do -nofilepause *'
    for {set n $macro_index} {$n && $macro_stack($n,nofile)} {incr n -1} {}
    return $n     ;# non-zero if script is running
} ;# synopsys::macro_is_running

;# ---------------------------------------------------------------------------

proc synopsys::do::find_bscript {} {
    variable macro_index

    set bscript ""
    for { set i 0 } { $i < $macro_index } { incr i } {
        set bscript [macro_n_bscript $i]
        if { $bscript != "" } { break }
    }
    return $bscript
} ;# synopsys::do::find_bscript

;# ---------------------------------------------------------------------------

proc synopsys::do::find_bfname {} {
    variable macro_index

    set fname ""
    for { set i 0 } { $i < $macro_index } { incr i } {
        set lineno [macro_n_bline $i]
        if { $lineno != 0 } {
            set fname [macro_n_filename $i]
            break
        }
    }
    return $fname
} ;# synopsys::do::find_efname

;# ---------------------------------------------------------------------------

proc synopsys::do::find_bline {} {
    variable macro_index

    set lineno 0
    for { set i 0 } { $i < $macro_index } { incr i } {
        set lineno [macro_n_bline $i]
        if { $lineno != 0 } { break }
    }
    return $lineno
} ;# synopsys::do::find_bline

;# ---------------------------------------------------------------------------

proc synopsys::do::find_escript {} {
    variable macro_index

    set escript ""
    for { set i 0 } { $i < $macro_index } { incr i } {
        set escript [macro_n_escript $i]
        if { $escript != "" } { break }
    }
    return $escript
} ;# synopsys::do::find_escript

;# ---------------------------------------------------------------------------

proc synopsys::do::find_efname {} {
    variable macro_index

    set fname ""
    for { set i 0 } { $i < $macro_index } { incr i } {
        set lineno [macro_n_eline $i]
        if { $lineno != 0 } {
            set fname [macro_n_filename $i]
            break
        }
    }
    return $fname
} ;# synopsys::do::find_efname

;# ---------------------------------------------------------------------------

proc synopsys::do::find_eline {} {
    variable macro_index

    set lineno 0
    for { set i 0 } { $i < $macro_index } { incr i } {
        set lineno [macro_n_eline $i]
        if { $lineno != 0 } { break }
    }
    return $lineno
} ;# synopsys::do::find_eline

;# ---------------------------------------------------------------------------

proc synopsys::do::find_fscript {} {
    variable macro_index

    set fscript ""
    for { set i 0 } { $i < $macro_index } { incr i } {
        set fscript [macro_n_fscript $i]
        if { $fscript != "" } { break }
    }
    return $fscript
} ;# synopsys::do::find_fscript

;# ---------------------------------------------------------------------------

proc synopsys::do::find_ffname {} {
    variable macro_index

    set fname ""
    for { set i 0 } { $i < $macro_index } { incr i } {
        set lineno [macro_n_fline $i]
        if { $lineno != 0 } {
            set fname [macro_n_filename $i]
            break
        }
    }
    return $fname
} ;# synopsys::do::find_ffname

;# ---------------------------------------------------------------------------

proc synopsys::do::find_fline {} {
    variable macro_index

    set lineno 0
    for { set i 0 } { $i < $macro_index } { incr i } {
        set lineno [macro_n_fline $i]
        if { $lineno != 0 } { break }
    }
    return $lineno
} ;# synopsys::do::find_fline

;# ---------------------------------------------------------------------------

proc synopsys::do::check_for_break_or_continue { rcode result } {
    variable TCL_BREAK
    variable TCL_CONTINUE

    if { $rcode == $TCL_BREAK || $rcode == $TCL_CONTINUE } {
        set result "invoked \"[c2str $rcode]\" outside of a loop"
    }
    return $result
} ;# synopsys::do::check_for_break_or_continue

;# ---------------------------------------------------------------------------

proc synopsys::do::run_onbreak_script {} {
    variable macro_index
    variable stack_trace
    variable TCL_OK
    variable TCL_ERROR
    variable TCL_RETURN
    variable TCL_BREAK
    variable TCL_CONTINUE
    variable stop_and_abort_scripts

    ;#
    ;# This routine is called when simulation stops and control returns
    ;# to the debugger.  There are a number of reasons for stopping, we
    ;# only want to run the onbreak script if the stop reason is due to
    ;# a watchpoint, a verilog $stop task, or a ctrl-c (SIGINT).
    ;#

    if { [synUtils::isTempStop] } {
        ;# make temporary stops transparent to the user, ie handle as if
        ;# they didn't occur at all. Temporary stops are used by the GUI,
        ;# for example when you set a BP while the tool is running.
        return
    }

    if { $macro_index && !$stop_and_abort_scripts} {

        if { 0 } synUtils::display_call_stack

        ;# We only want to to run the onbreak script if we're in batch
        ;# mode (ie, reading a file), not in interactive mode.

        if { "[macro_state]" == "read" } {

            ;# Verify that this is a user breakpoint (label > 0) or
            ;# an interrupt:

            array set stop [synUtils::getStopCode]

            if { ( $stop(type) == "watch" && $stop(label) != 0 ) ||
                ( $stop(type) == "internal_intr" ) ||
                ( $stop(type) == "external_intr" ) ||
                ( $stop(type) == "cosim_intr" ) } {

                set bscript [find_bscript]
                if { $bscript == "" } {

                    ;# no script defined, go into pause mode
                    catch { pause }

                } else {
                    ;# run the onbreak script

                    ;# set the state to onbreak so that we don't get
                    ;# into an endless loop if the script causes another
                    ;# breakpoint to fire.
                    macro_state onbreak

                    ;#
                    ;# evaluate the break script (in the root :: namespace)
                    ;#
                    set rcode [catch { uplevel \#0 $bscript } bresult]

                    if { $rcode == $TCL_ERROR || $rcode == $TCL_BREAK || $rcode == $TCL_CONTINUE } {
                        ;# have an error in the onbreak script

                        set bline [find_bline]
                        set bfname [find_bfname]

                        set bresult [check_for_break_or_continue $rcode $bresult]

                        ;# run the onerror script
                        set rcode [catch { run_onerror_script $rcode $bresult $bscript $bfname $bline } eresult]

                        if { $rcode == $TCL_ERROR } {
                            ;# an error was raised in the onerror script (either accidental
                            ;# or intentional), or there was no onerror script defined.
                            ;# Print the error here since the calling routine (the stop cmd
                            ;# event handler) doesn't check our return status (and thus
                            ;# won't print the error.)
                            if { [find_efname] != "" } {
                                ;# display the error from the onerror script
                                puts [add_location $eresult [find_efname] [find_eline]]
                            }
                            ;# display the error from the onbreak script
                            puts [add_location $bresult $bfname $bline]
                            set ::errorInfo $stack_trace
                            macro_state abort
                        }
                    }

                    ;# if no abort command in onbreak script, switch back to reading
                    if { "[macro_state]" == "onbreak" } {
                        macro_state read
                    }
                }
            }
        }
    }

    synUtils::clearStopCode

    return
} ;# synopsys::do::run_onbreak_script

;# ---------------------------------------------------------------------------

proc synopsys::do::fault_handler {args} {

    set rcode   0

    if {[info exists ::env(VCS_RUNNING_REGRESSION)] } {
        # just to make this work under ts.verify
        synopsys::do::macro_command "dummy"
        synopsys::do::macro_filename "test.tcl"
        synopsys::do::macro_lineidx "1"
        synopsys::do::macro_fline "1"
    }
    set result  "System Fault"
    set lastcmd [synopsys::do::macro_command]
    set fname   [synopsys::do::macro_fname]
    set lineno  [synopsys::do::macro_lineno]


    set rcode [catch {
        synopsys::do::run_onfail_script $rcode $result $lastcmd $fname $lineno
    } result]

    pause
    return -code $rcode $result

} ;# synopsys::do::fault_handler

;# ---------------------------------------------------------------------------

proc synopsys::do::run_onerror_script { rcode result cmd fname lineno } {
    variable macro_index
    variable stack_trace
    variable TCL_OK
    variable TCL_ERROR
    variable TCL_RETURN
    variable TCL_BREAK
    variable TCL_CONTINUE
    variable stop_and_abort_scripts
    ;#
    ;# If an onerror script is defined and runs successfully - this
    ;# routine will return the tcl_ok status.
    ;#
    ;# If an onerror script is defined but raises an error while
    ;# running - this routine will return that status and result.
    ;#
    ;# If NO onerror script is defined - the original rcode and
    ;# result (plus file/line location info) are returned.
    ;#

    set result [check_for_break_or_continue $rcode $result]

    ;# first check for a local onerror script
    set escript [macro_escript]
    set efname [macro_fname]
    set eline [macro_eline]

    if { "$escript" == "" } {
        ;# check for a default error script
        set escript [config onerror]
        set efname ""
        set eline 0
    }

    if { "$escript" == "" } {
        ;# search up the macro hierarchy for a script
        set escript [find_escript]
        set efname [find_efname]
        set eline [find_eline]
    }

    if { "$escript" != "" && !$stop_and_abort_scripts } {

        ;# display the error msg before we run the onerror script so
        ;# it prints before any pause cmd that might be in the script
        puts [add_location $result $fname $lineno]

        ;# set global errorInfo (for the onerror script to use)
        ;# fix for STAR 9000298091
        ;# add stack trace of procedure info:
        ;# the original errorInfo after 'while executing' before '"$proc_name"'
        set procStack ""
        set st1 [string first "while executing"  $::errorInfo]
        set st2 [string last \n\"$cmd\"\n  $::errorInfo]
        if { ($st1 != -1) && ($st2 != -1) && ([expr $st1+15] < $st2) } {
            set procStack [string range $::errorInfo [expr $st1+16] [expr $st2]]
        }
        set ::errorInfo [incr_stack_trace $result $cmd $fname $lineno $procStack]

        ;#
        ;# evaluate the onerror script (in the root :: namespace)
        ;#
        set rcode [catch { uplevel \#0 $escript } eresult]

        if { $rcode == $TCL_ERROR || $rcode == $TCL_BREAK || $rcode == $TCL_CONTINUE } {
            ;#
            ;# the onerror script raised an error
            ;#
            set eresult [check_for_break_or_continue $rcode $eresult]

            set stack_trace [incr_stack_trace $eresult $escript $efname $eline]
            set stack_trace [incr_stack_trace $result $cmd $fname $lineno]

            ;# add file/line location
            set result [add_location $eresult $efname $eline]

        } else {
            ;# error was handled by the onerror script
            set stack_trace ""
        }

    } else {
        ;# no onerror script defined
        ;# push our file/line location on the stack trace
        set stack_trace [incr_stack_trace $result $cmd $fname $lineno]

        ;# add file/line location
        set result [add_location $result $fname $lineno]
    }

    ;# break and continue commands are illegal outside of loops
    if { $rcode == $TCL_BREAK || $rcode == $TCL_CONTINUE } {
        set rcode $TCL_ERROR
    }

    return -code $rcode $result
} ;# synopsys::do::run_onerror_script
;# ---------------------------------------------------------------------------

proc synopsys::do::run_onfail_script { rcode result cmd fname lineno } {
    variable macro_index
    variable stack_trace
    variable TCL_OK
    variable TCL_ERROR
    variable TCL_RETURN
    variable TCL_BREAK
    variable TCL_CONTINUE
    ;#
    ;# If an onfail script is defined and runs successfully - this
    ;# routine will return the tcl_ok status.
    ;#
    ;# If an onfail script is defined but raises an error while
    ;# running - this routine will return that status and result.
    ;#
    ;# If NO onfail script is defined - the original rcode and
    ;# result (plus file/line location info) are returned.
    ;#

    set result [check_for_break_or_continue $rcode $result]

    ;# first check for a local onfail script
    set fscript [macro_fscript]
    set ffname [macro_fname]
    set fline [macro_fline]

    if { "$fscript" == "" } {
        ;# check for a default fail script
        set fscript [config onfail]
        set ffname ""
        set fline 0
    }

    if { "$fscript" == "" } {
        ;# search up the macro hierarchy for a script
        set fscript [find_fscript]
        set ffname [find_ffname]
        set fline [find_fline]
    }

    if { "$fscript" != "" } {

        ;# display the error msg before we run the onfail script so
        ;# it prints before any pause cmd that might be in the script
        puts [add_location $result $fname $lineno]

        ;# set global errorInfo (for the onfail script to use)
        ;# fix for STAR 9000298091
        ;# add stack trace of procedure info:
        ;# the original errorInfo after 'while executing' before '"$proc_name"'
        set procStack ""
        set st1 [string first "while executing"  $::errorInfo]
        set st2 [string last \n\"$cmd\"\n  $::errorInfo]
        if { ($st1 != -1) && ($st2 != -1) && ([expr $st1+15] < $st2) } {
            set procStack [string range $::errorInfo [expr $st1+16] [expr $st2]]
        }
        set ::errorInfo [incr_stack_trace $result $cmd $fname $lineno $procStack]

        ;#
        ;# evaluate the onfail script (in the root :: namespace)
        ;#
        set rcode [catch { uplevel \#0 $fscript } fresult]
        puts $fresult
        if { $rcode == $TCL_ERROR || $rcode == $TCL_BREAK || $rcode == $TCL_CONTINUE } {
            ;#
            ;# the onfail script raised an error
            ;#
            set fresult [check_for_break_or_continue $rcode $fresult]

            set stack_trace [incr_stack_trace $fresult $fscript $ffname $fline]
            set stack_trace [incr_stack_trace $result $cmd $fname $lineno]

            ;# add file/line location
            set result [add_location $fresult $ffname $fline]

        } else {
            ;# error was handled by the onfail script
            set stack_trace ""
        }

    } else {
        ;# no onfail script defined
        ;# push our file/line location on the stack trace
        set stack_trace [incr_stack_trace $result $cmd $fname $lineno]

        ;# add file/line location
        set result [add_location $result $fname $lineno]
    }

    ;# break and continue commands are illegal outside of loops
    if { $rcode == $TCL_BREAK || $rcode == $TCL_CONTINUE } {
        set rcode $TCL_ERROR
    }

    return -code $rcode $result
} ;# synopsys::do::run_onfail_script

;# ---------------------------------------------------------------------------

proc synopsys::do::incr_stack_trace { result script fname lineno {procstack ""} } {
    variable stack_trace

    set einfo $stack_trace

    if { $einfo == "" && $result != "" } {
        append einfo "[string trimright $result]\n"
    }
    append einfo "    while executing\n"
    append einfo $procstack

    if { $lineno == 0 } {
        append einfo "config onerror script: "
    } else {
        append einfo "file $fname, line $lineno "
    }

    if { [string length $script] > 100 } {
        set script "[string range $script 0 100] ..."
    }
    append einfo "\"$script\"\n"
    return $einfo
} ;# synopsys::do::incr_stack_trace

;# ---------------------------------------------------------------------------

proc synopsys::do::add_location { result fname lineno } {
    ;# add file/line location if this is the triggering (first) error

    if { ![regexp {^file [^,]+, line} $result] &&
        ![regexp {^config onerror script} $result] } {

        if { $lineno == 0 } {
            set result "config onerror script: $result"
        } else {
            set result "file $fname, line $lineno: $result"
        }
    }
    return $result
} ;# synopsys::do::add_location

;# ---------------------------------------------------------------------------

proc synopsys::do::pause_in_macro {} {
    variable macro_index
    if { $macro_index && [macro_state] == "pause" } {
        return 1
    }
    return 0
} ;# synopsys::do::pause_in_macro

;# ---------------------------------------------------------------------------

proc synopsys::do::c2str { n } {
    ;# convert catch's return code to it's string value
    switch $n {
        0 { set str "ok" }
        1 { set str "error" }
        2 { set str "return" }
        3 { set str "break" }
        4 { set str "continue" }
        default { set string "" }
    }
    return $str
} ;# synopsys::do::c2str

;# ---------------------------------------------------------------------------

proc synopsys::do::decr { var { n -1 } } {
    ;# decr is the opposite of 'incr'
    upvar $var v
    incr v $n
} ;# synopsys::do::decr

;# ---------------------------------------------------------------------------

proc synopsys::do::is_on_off_value { value } {
    if { $value == 1 || $value == "on" ||
        $value == 0 || $value == "off" } {
        return 1
    }
    return 0
} ;# synopsys::do::is_on_off_value

;# ---------------------------------------------------------------------------

proc synopsys::do::get_on_off_bool { value } {
    if { $value == "on" || $value == 1 } { return 1 }
    return 0
} ;# synopsys::do::get_on_off_bool

;# ---------------------------------------------------------------------------

proc synopsys::do::get_on_off_string { value } {
    if { [get_on_off_bool $value] } { return "on" }
    return "off"
} ;# synopsys::do::get_on_off_string

;# ---------------------------------------------------------------------------

proc synopsys::do::next_arg { arglist i } {
    return [lindex $arglist [incr i]]
} ;# synopsys::do::next_arg

;# ---------------------------------------------------------------------------

proc synopsys::do::find_macro_file { filename } {
    variable macro_index

    ;# If the 'do' command is run from a macro file, the file is located
    ;# relative to the directory of the calling macro file.  This allows
    ;# groups of macro files to be moved to another directory and still work.
    ;# When the 'do' command is run from the command line, pathnames are
    ;# relative to the current working directory.

    if { $macro_index && "[macro_state]" == "read" } {
        ;# look for the file relative to the current macro's directory
        set dirname [file dirname [macro_fname]]
        set relname [file join $dirname $filename]
        if { [file exists $relname] && [file isfile $relname] } {
            return $relname
        }
        ;# relative file doesn't exist ... drop through and return the
        ;# original filename
    }

    return $filename
} ;# synopsys::do::find_macro_file

;# ---------------------------------------------------------------------------

proc synopsys::do::close_macro_file {} {
    variable macro_index

    if { $macro_index } {
        set chan [macro_chan]   ;# get the channel id
        if { $chan != 0 } {
            if { [catch {close $chan} msg] } {
                puts "[macro_fname]: $msg"
            }
            macro_chan 0        ;# set to zero to indicate it's closed
        }
    }
    return
} ;# synopsys::do::close_macro_file

;# ---------------------------------------------------------------------------

proc synopsys::do::unset_parameter_vars {} {
    set len [llength [macro_args]]
    for { set i 1 } { $i < $len } { incr i } {
        if { [info exists ::$i] } {
            unset ::$i
        }
    }
    return
} ;# synopsys::do::unset_parameter_vars

;# ---------------------------------------------------------------------------

proc synopsys::do::unset_macro_fields { index } {
    variable macro_stack
    variable macro_fields
    foreach { name defval } [array get macro_fields] {
        unset macro_stack($index,$name)
    }
    return
} ;# synopsys::do::unset_macro_fields

;# ---------------------------------------------------------------------------

proc synopsys::do::pop_macro_stack {} {
    variable macro_index

    if { $macro_index } {
        close_macro_file
        unset_parameter_vars
        unset_macro_fields $macro_index
        decr macro_index    ;# pop the stack
    }
    return
} ;# synopsys::do::pop_macro_stack

;# ---------------------------------------------------------------------------

proc synopsys::do::push_macro_stack {} {
    variable macro_index
    variable macro_fields

    if { $macro_index } {
        unset_parameter_vars
    }
    incr macro_index            ;# push the stack

    ;# set default values for each field
    foreach { name defval } [array get macro_fields] {
        macro_$name $defval
    }
    return
} ;# synopsys::do::push_macro_stack

;# ---------------------------------------------------------------------------

proc synopsys::do::setup_macro_namespace {} {
    variable macro_index
    global argc

    ;#
    ;# Set or unset the global $argc variable.
    ;#

    if { $macro_index } {
        set argc [::expr [llength [macro_args]] - 1]
    } else {
        if { [info exists argc] } { unset argc }
    }

    ;#
    ;# Set the $1, $2, ... variables.  (Unsetting is done by
    ;# the synopsys::do::unset_parameter_vars routine.)
    ;#

    if { $macro_index } {
        set args [macro_args]
        set len [llength $args]
        for { set i 1 } { $i < $len } { incr i } {
            set ::$i [lindex $args $i]
        }
    }

    ;#
    ;# Register or Unregister the stop event callback routine
    ;#

    if { $macro_index } {
        synUtils::registerStopEvent MacroOnbreakCb synopsys::do::run_onbreak_script
    } else {
        synUtils::removeRegisterStopEvent MacroOnbreakCb
    }

    return
} ;# synopsys::do::setup_macro_namespace

;# ---------------------------------------------------------------------------

proc synopsys::do::return_code {} {
    ;#
    ;# If user has asked to abort, tell the calling command (run, continue,
    ;# next, etc.) to break out of any loop it might be in so that we can
    ;# abort the execution of this macro.
    ;#
    variable macro_index
    set rcode "ok"
    if { $macro_index && "[macro_state]" == "abort" } {
        set rcode "return"
    }
    return $rcode
} ;# synopsys::do::return_code

;# ---------------------------------------------------------------------------

proc synopsys::do::info_complete { cmd } {
    ;#
    ;# the CCI version of "info complete" is broken,
    ;# it throws an error if cmd is not complete
    ;#
    global errorInfo

    if { $::tcl_version >= 8.5 } {  ;#  Needed for DVE
        if { ![info complete $cmd\n] } { return 0; }
        return [info complete $cmd];
    }

    ;# save previous value of errorInfo
    set errinfo $errorInfo

    if { [catch { info complete $cmd } value] } {
        set errorInfo $errinfo
        return 0
    }
    return $value
} ;# synopsys::do::info_complete

;# ---------------------------------------------------------------------------
;#
;# Define help text for each of the macro commands
;#

helpdoc set {synopsys::do} {
    brief { Evaluate a TCL (macro) script; Superset of 'source' TCL command }
    usage {
        do [-trace [on|off]] [-echo [on|off]] <filename> [<macro parameters>]
    }
    description {
        Arguments:

        <filename> can be any valid filename.  If the 'do' command is
        run from the command line, the file name should be specified
        relative to the current working directory.  When do is run from
        a macro file, then the file is sought relative to the directory
        of the calling macro file.

        Parameter values (optional) can be accessed from within the
        macro file using the variables $1, $2, etc.  The $argc
        variable contains the total number of actual parameters.

        The -trace option tells the 'do' command to display each source
        line before evaluating it. The -echo option turns on display of
        the command result (as if each command was "puts [command]").
        A macro can use the second form (without a filename), to query
        or set the current state.  If unspecified, macros inherit the
        state of the parent macro (which is off for the root macro.)

        Overview:

        The do command reads "macro" files.  Macro files are similar
        to 'source' command files except that additional commands are
        enabled which provide more control over simulation breakpoints,
        error conditions and user input.

        The do command can be called recursively, ie, one macro file
        can load another.  Each file can define it's own local 'onbreak'
        and 'onerror' scripts (or inherit it's parent's scripts.)

        Macro files can switch into interactive mode (using 'pause')
        in order to get input from the command line and then 'resume'
        reading the file, or 'abort' the rest of the commands in that
        file.  The pause, resume and abort commands can also be used
        in onbreak and onerror scripts.

        Commands:

        do           # Evaluate a macro subscript
        onbreak      # Specify script to run when a macro hits a stop-point
        onerror      # Specify script to run when a macro encounters an error
        onfail       # Specify script to run when a macro encounters a failure
        resume       # Resume execution of a macro file
        pause        # Pause execution of a macro file
        abort        # Abort evaluation of a macro file
        status       # Display the macro file stack
    }
    examples {
        cmd% do clock_generator.tcl
        cmd% do clock_generator.tcl 10 2
        cmd% do -trace clock_generator.tcl
        1: puts [do -trace -echo]
        on off
        2: do -trace off -echo on
        off on
    }
}

;# ---------------------------------------------------------------------------

helpdoc set {synopsys::abort} {
    brief { Abort evaluation of a macro file }
    usage {
        abort [<n> | all]
    }
    description {
        Options:
          <n>   - abort N levels of nested macro files, default is 1.
          all   - abort all of the macro files.

        The abort command stops the execution of a macro file and the
        remaining commands in that file are discarded.  The abort command
        can be used in an onbreak, onerror or onfail script, at the pause prompt,
        or as a macro file command - for example, within a conditional
        expression.  The abort command is similar to using 'return' in
        a proc or 'source' file.
    }
    examples {
        abort
        abort 2
    }
}

;# ---------------------------------------------------------------------------

helpdoc set {synopsys::onbreak} {
    brief { Specify script to run when a macro hits a stop-point }
    usage {
        onbreak [{<commands>}]
    }
    description {
        <commands> - separate multiple commands with a semicolon.  If omitted,
        onbreak will return the current command script.  Use an empty string to
        delete the current script.

        The onbreak command is used to specify one or more commands to run when
        a stop-point, $stop task or ctrl-c is encountered while executing a
        macro file.

        Each macro file can define it's own local onbreak script.  The onbreak
        script can contain any commands.  The script is not re-entrant however,
        a command (such as run) which causes another breakpoint to fire will
        not re-run the onbreak script.

        If a macro doesn't define an onbreak script, a breakpoint will cause the
        macro to pause.

        In the case of stop-points, the onbreak commands are run after the commands
        specified with the "stop -command {<commands>}" option (if any) are run.
    }
    examples {
        onbreak { puts "data=[gets data]"; resume }
        ==> puts "data=[gets data]"; resume
        onbreak
        ==> puts "data=[gets data]"; resume
        onbreak ""  # delete script
    }
}

;# ---------------------------------------------------------------------------

helpdoc set {synopsys::onerror} {
    brief { Specify script to run when a macro encounters an error }
    usage {
        onerror [{<commands>}]
    }
    description {
        <commands> - separate multiple commands with a semicolon.  If omitted,
        onerror will return the current command script.  Use an empty string to
        delete the current script.

        The onerror command is used to specify one or more commands to run when
        a macro file encounters an error.

        Each macro file can define it's own local onerror script.  The onerror
        script can contain any command.  The script is not re-entrant however -
        a command which raises another error will cause the macro to abort.

        If a macro doesn't define an onerror script, the default onerror script
        will be used (see "help config onerror").  If a default script has not
        been specified, then the first ancestor script found will be used.
        If no ancestor has a onerror script defined then the macro will abort.
    }
    examples {
        onerror { pause }  # give user a chance to investigate
        onerror
        ==> pause
        onerror ""       # delete previous script
        # display error message and keep running:
        onerror { puts $errorInfo ; resume }
    }
}

;# ---------------------------------------------------------------------------

helpdoc set {synopsys::onfail} {
    brief { Specify script to run when a macro encounters a failure }
    usage {
        onfail [{<commands>}]
    }
    description {
        <commands> - separate multiple commands with a semicolon.  If omitted,
        onfail will return the current command script.  Use an empty string to
        delete the current script.

        The onfail command is used to specify one or more commands to run when
        a macro file encounters a failure (crash, assertion or simulation error/fatal).

        Each macro file can define it's own local onfail script.  The onfail
        script can contain any command.  The script is not re-entrant however -
        a command which raises another error will cause the macro to abort.

        If a macro doesn't define an onfail script, the default onfail script
        will be used (see "help config onfail").  If a default script has not
        been specified, then the first ancestor script found will be used.
        If no ancestor has a onfail script defined then the macro will abort.
    }
    examples {
        onfail { pause }  # give user a chance to investigate
        onfail
        ==> pause
        onfail ""       # delete previous script
    }
}

;# ---------------------------------------------------------------------------

helpdoc set {synopsys::pause} {
    brief { Pause execution of a macro file }
    usage {
        pause
    }
    description {
        The pause command interrupts the execution of a macro file.
        In pause mode the prompt is displayed as
           pause>
        and the debugger will accept input from the command line.  In
        pause mode, you can execute any tcl or debugger command.  You
        can use the 'status' command to display the stack (ie, nesting)
        of macro files.  Use the 'resume' command to resume execution
        of the macro file, and 'abort' to skip the rest of the commands
        in the macro file.
    }
}

;# ---------------------------------------------------------------------------

helpdoc set {synopsys::resume} {
    brief { Resume execution of a macro file }
    usage {
        resume
    }
    description {
        The resume command is used to resume execution of a macro file
        after a breakpoint, error or a pause command.  (See help for
        onbreak, onerror and pause commands respectively.)
    }
    examples {
        onbreak { puts "data=[get data]" ; resume }
    }
}

;# ---------------------------------------------------------------------------

helpdoc set {synopsys::status} {
    brief { Display the macro file stack }
    usage {
        status [file | line | -runkeep]
    }
    description {
        file    - return the current macro's filename.
        line    - return the current macro's line number.

        The status command displays the stack of nested macro files,
        showing the filename and position of interruption in each file.
        With -runkeep, it also displays the stack of nested 'run -keep'
        commands, showing if each command is complete or not.
    }
    examples {
        pause% status
        Macro 1: file break.do, line 2
          executing command: "run"
          onbreak script: {pause}
        pause% status -runkeep
        Macro 2: Runkeep#1 "run 20 -keep"
          status: incomplete
        Macro 1: file test.in, line 6
          executing command: "run 20 -keep"
          onbreak script: {resume}
    }
}
