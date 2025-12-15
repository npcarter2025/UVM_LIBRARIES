#
#    Copyright (c) 2003 Synopsys...
#
#
#    File:    ucli.tcl
#    Summary: Synopsys top level UCLI package functionality
#
#    Author:  Leigh Brady


package require Tcl 8.3

package provide ucli 1.0

namespace eval ucli {

    ;# package variables
    variable loadingResourceFile ""
    variable profileFile ""
    variable isSysCfg 0
    variable ucliPrompt "ucli% "

    ;# debug variables
    variable _uTrace     0

    # Used for unit testing only.
    variable testVar_ 0
}


# Used for unit testing only.
proc ucli::getTestVar {} {
    variable testVar_
    return $testVar_
}


;# Set $platform to the VCS_HOME <platform> subdirectory name
if { [info exist sh_arch] } {
    set platform $sh_arch
}

;# systemVerilog global declaration
set root \$root

;#
;# Load TCL profiler (the one from the "tcllib" distribution)
;# The UCLI_PROFILER environment string has the format:
;#
;#   "<profiler package directory> [<report filename>]"
;#
;# The report goes to stdout if a file is not specified.
;#
if { [info exists ::env(UCLI_PROFILER)] } {
    lappend ::auto_path [lindex $::env(UCLI_PROFILER) 0]    ;# pkg dir
    set ucli::profileFile [lindex $::env(UCLI_PROFILER) 1]  ;# report file

    if { [catch { package require profiler 0.2 } msg] } {
        puts "ucli: $msg\nauto_path = $::auto_path"
    } else {
        ::profiler::init
    }
}

package require ucliCore
package require synopsys

#proc ucli::tcl_prompt_interactive {} {
#puts "Came to tcl_prompt interactive...\n"
#    if { [ucliCore::isSimRunning] } {
#        set reasonInteractive "EXEC_REASON_INTERACTIVE"
#        set rtn [ ucliCore::_sendTool $reasonInteractive ]
#    }
#    set retVal [tcl_prompt1]
#puts "Finished executing tcl_prompt1"
#}

# _prompt: init% for sv init phase
#          ucli% for normal ucli phase
proc ucli::setUcliPrompt { _prompt } {
    variable ucliPrompt

    if { $_prompt == "init%" } {
        set synUtils::svInitDebugEnabled 1
    }
    set ucliPrompt $_prompt
    append ucliPrompt " "
}

# called only in DVE
# reset ucli% and synUtils::svInitDebugEnabled
proc ucli::resetUcliPrompt {} {
    variable ucliPrompt

    if { [synUtils::isSVInitDebugEnabled] } {
        set synUtils::svInitDebugEnabled 0
        set ucliPrompt "ucli% "
    }
}

proc ucli::tcl_prompt1 {} {
    printPromptStr [get_tcl_prompt1]
    return
}
proc ucli::tcl_prompt1_nocle {} {
    puts -nonewline [get_tcl_prompt1]
    return
}

proc ucli::get_tcl_prompt1 {} {
    variable ucliPrompt

    if { [synEnv::getValue activeDomain] == "RandomizeCall" } {
        return "cstr% "
    } elseif { [ucliCore::cbugActivePoint] } {
        return "CBug% "

    } elseif { $::config::env(prompt) != "default" } {
        ;# run config-defined proc to get prompt string
        if { [synopsys::do::pause_in_macro] } {
            set prefix "(pause) "
        } else {
            set prefix ""
        }
        catch { namespace eval :: $::config::PromptProc } text
        return "${prefix}${text}"

    } elseif { [synopsys::do::pause_in_macro] } {
        return "pause% "

    } else {
        return $ucliPrompt
    }
}

proc ucli::get_tcl_prompt2 {} {
    return "> "
}

proc ucli::tcl_prompt2 {} {
    printPromptStr "> "
    return
}
proc ucli::tcl_prompt2_nocle {} {
    puts -nonewline "> "
    return
}

set tcl_prompt1 ucli::tcl_prompt1_nocle
set tcl_prompt2 ucli::tcl_prompt2_nocle

set tcl_prompt_interactive ucli::tcl_prompt_interactive

;#
;# Update global variable $now whenever env(time) changes
;#
proc ucli::update_now {name1 name2 op} {
    set ::now $synopsys::env(time)
}
trace variable synopsys::env(time) w ucli::update_now


;# -------------------------------------------------------------------
;#  General routines
;# -------------------------------------------------------------------

;#
;#  Fill the UCLI 'synopsys::env' array
;#  Called from within pre/post markers of the tool response
;#  The routine accepts an arbitrary set of name/value pairs
;#
proc ucli::setEnvArray { args } {

    if { [ llength $args ] == 0 } { return }

    set activeLine -1
    set scope 0
    set activeScope 0

    foreach {element} $args {
        foreach { name value} $element {
            # adjust 'esc/ext' scope ids
            if { [string equal $name scope] } {
                set scope 1
            }
            if { [string equal $name activeScope] } {
                set activeScope 1
            }
            if {[string equal $name activeLine]} {
                set activeLine $value
            } else {
                set synopsys::env($name) "$value"
            }
        }
    }
    if {$activeLine != -1} {set synopsys::env(activeLine) $activeLine}

    ;# if config -followactivescope is on, then update scope
    ;# NB: if "ucli::setEnvArray" is updating 'scope' directly, then don't copy
    ;# activeScope over as that may break things
    ;# NB2: use integer compare instead of strcmp since this is a heavily used routine
    if { $config::FollowActiveScope == 1 && $scope == 0 && $activeScope == 1 } {
        synEnv::activeIsCurrent
    }
    return
}


#  THIS SHOULD NOT BE DONE
#  TEMPORARY SOLUTION
package require specman


;# -------------------------------------------------------------------
;#  Internal routines
;# -------------------------------------------------------------------
proc ucli::_setTraceDebug { debug } {
    variable _uTrace

    set _uTrace $debug

    # turn tracing on in the packages
    ucliCore::_setTraceDebug $debug
    synUtils::_setTraceDebug $debug

    return
}


;#
;#  Initial proc called when the package is loaded
;#
proc ucli::_init {} {
    _loadResourceFile 1
    cbug::init
}


;#
;#  Load the ucli resource file '.synopsys_ucli_prefs.tcl'
;#  Load order:
;#    - ucli installation dir (for system-wide configuration)
;#    - user's home directory (for user-specific configuration)
;#    - current working directory (for design-specific config)
;#    - DVE_USERSETUP_PATH directories (for additional config)
;#
proc ucli::_loadResourceFile  { systemWideCfg } {
    variable _uTrace
    variable isSysCfg
    global env

    set fname ".synopsys_ucli_prefs.tcl"
    set isSysCfg $systemWideCfg

    ;# locate the ucli installation directory
    ;# (use the ucliCore.tcl file as a marker)
    if { $systemWideCfg } {
        foreach dir $::auto_path {
            if {$_uTrace} { puts "looking at '$dir'" }
            set mfile [file join $dir ucliCore.tcl]
            set rfile [file join $dir $fname]
            if { [file exists $mfile] && [file exists $rfile] } {
                loadFile $dir $fname
                break;
            }
        }
        return
    }

    if { ![info exists env(VCS_RUNNING_REGRESSION)] &&
        ![info exists env(SCSIM_RUNNING_REGRESSION)] } {

        ;# check $HOME dir
        if { [info exists env(HOME)] } {
            if { [file exists [file join $env(HOME) $fname]] } {
                loadFile $env(HOME) $fname
            }
        }
        ;# check local dir
        if { [file exists [file join [pwd] $fname]] } {
            loadFile [pwd] $fname
        }
    }

    ;# check $DVE_USERSETUP_PATH dirs
    if { [info exists env(DVE_USERSETUP_PATH)] } {
        set dirs [split $env(DVE_USERSETUP_PATH) ":"]
        foreach dir $dirs {
            if { [file exists [file join $dir $fname]] } {
                loadFile $dir $fname
            }
        }
    }
}


;#
;#  Verify that the directory and filename point to a
;#  file that exists and is readable, if yes then source
;#  the file
;#
proc ucli::loadFile { dname fname } {
    variable _uTrace
    variable loadingResourceFile
    variable isSysCfg

    set name [file join $dname $fname]

    # test that directory exists
    if { [file isdirectory  $dname] && [file isfile $name] } {
        if {$_uTrace} {puts "sourcing    [file join $dname $fname]"}
        ;# source commands into the global namespace

        ;# let other routines know we're loading a resource file
        set loadingResourceFile $name

        if { [catch { namespace eval :: source $name } result] && [ucliGUI::guiActive] } {
            puts $::errorInfo
        } elseif { $result != "" } {
            puts $result
        }

        set loadingResourceFile ""

        return 1
    }
    return 0
}

;#--------------------------------------------------------------
proc ucli::profiler_report {args} {
    variable profileFile

    if { [info commands ::profiler::print] == "" } return

    ;# Report TCL code profiling

    ::profiler::suspend

    set reports {}
    set channel stdout

    for {set i 0} {$i < [llength $args]} {incr i} {
        set arg [lindex $args $i]
        if { $arg == "-output" } {
            set val [lindex $args [incr i]]
            if { $val == "" } {
                error "ucli::profiler_report: missing -output <filename>"
            }
            set profileFile $val
        } else {
            lappend reports $arg
        }
    }

    if { $profileFile != "" } {
        set channel [open $profileFile "w"]
    }

    if { [llength $reports] == 0 } {
        set reports { calls compileTime totalRuntime avgRuntime
        exclusiveRuntime avgExclusiveRuntime nonCompileTime }
    }

    puts $channel "UCLI_PROFILER \"$::env(UCLI_PROFILER)\""
    puts $channel ""

    foreach report_type $reports {
        puts $channel ""
        puts $channel "====================================="
        puts $channel "Profile: \"$report_type\""
        puts $channel "====================================="

        ;# First traverse the list and collect total values so
        ;# we can calculate the percentage for each proc.
        set max_fn_length 0
        set total_value 0.0
        set results [::profiler::sortFunctions $report_type]
        set results [lsort -decreasing -integer -index 1 $results]
        foreach fn $results {
            set fname [lindex $fn 0]
            set fvalue [mpexpr 0.0 + abs([lindex $fn 1])]
            set total_value [mpexpr 0.0 + $total_value + $fvalue]
            set len [string length $fname]
            if { $len > $max_fn_length } { set max_fn_length $len }
        }

        ;# Now format and print
        set fstr1 "%-${max_fn_length}s %10.0f    %5.2f%%"
        foreach fn $results {
            set fname [lindex $fn 0]
            set fvalue [mpexpr 0.0 + abs([lindex $fn 1])]
            if { $fvalue == 0 } { break }
            set percent [mpexpr ( $fvalue / $total_value ) * 100.0]
            puts $channel [format $fstr1 $fname $fvalue $percent]
        }
    }

    puts $channel ""
    puts $channel "====================================="
    puts $channel "Call graph:"
    puts $channel "====================================="

    set callgraph {}
    foreach { fn data } [::profiler::dump] {
        set calledby  [lindex $data 3]
        set called    [lindex $data end]
        if { $calledby != "" || $called != "" } {
            lappend callgraph [format "%-${max_fn_length}s called %s called-by %s" $fn "{$called}" "{$calledby}"]
        }
    }
    foreach fn [lsort $callgraph] {
        puts $channel $fn
    }

    ::profiler::resume

} ;# ucli::profiler_report


;# #############################################################
;# End of namespace
;# #############################################################

rename exit tcl_exit
proc exit {} {
    catch { ucliCore::exit }
    tcl_exit
}

proc quit {} {
    set finishResult ""
    # is a tool running?
    if { [ ucliCore::getToolPID ] > 0 } {
        if {[checkpoint::executionInPast]} {
            # We need to rewind to active point and leave read-only mode
            # to correctly finalize FSDB file.
            catch {checkpoint::joinActivePoint}
        }

        # tool is running; send a 'finish'
        catch {synopsys::finish} finishResult
    }

    checkpoint::cleanupByExit
    if {$finishResult == "3"} {
        return
    }

    ucliCore::fifo_cleanup
    ucli::profiler_report            ;# if enabled

    # now use regular tcl exit
    tcl_exit
}


namespace eval ucli {
    _init
}
