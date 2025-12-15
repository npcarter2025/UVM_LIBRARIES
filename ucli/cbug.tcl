#
#    Copyright (c) 2004 Synopsys...
#
#
#    File:    cbug.tcl
#    Summary: Synopsys core UCLI rotuines:
#             CBug = C-debugging
#
#    Author:  Leigh Brady

package require Tcl 8.3

package provide cbug 1.0

namespace eval cbug {

    variable tried_auto_start 0  ;# helper flag for cbug -auto
    variable auto_start_flag 0   ;# attach cbug whenever tool starts?
    variable auto_start_args ""  ;# CBug args for later auto start
    variable cmds_registered 0   ;# was registerCmds called before ?
    variable disable_reason      ;# prohibits starting CBug if defined.
    ;# content gives explanation why
    variable attach_on_bp_flag "0";# if 1: cbug -auto when C bp is set
    variable mode                ;# array with mode settings
    variable attaching 0         ;# 1 while cbug attaches, 0 before and after,
    ;# also 0 once attached and still active

    variable hdl_in_c_flag       ;# <>0 : HDL-in-C is enabled
    variable puresc              ;# <>0 if this is a simulation with just SystemC
    ;# and not HDL at all
    variable systemc_version     ;# (0, 201, 210, 220, ...): the used SystemC version
    variable systemc_version_checked ;# is 1 when checked already, otherwise 0

    variable auto_start_on_restart 0;# attach cbug when restart is issued
    variable attach_after_restart 0;

    variable tbgui_flag 0        ;# is or will the separate TB GUI activate?
    variable save_restore_warning_printed 0  ;# print warning only once

    variable pconfig_cmds        ;# array(ident) holding persistent config commands

    ;# initial values
    set mode(attach)  "UNDEFINED"
    set mode(startup) "fast_and_sloppy"
    set mode(add_sc_source_info) "auto"
    set mode(pretty_print) "always"
    set mode(fifo_dump_data) "-1"
    set mode(fifo_dump_proc) "0"
    set mode(radix) "auto"
    set mode(allow_sw_vcbp) "0"
    set mode(enable_python) "0"
    set mode(max_array_elements) "50"
    set mode(uvmml_qstatic) [info exists ::env(CBUG_UVMML_QSTATIC)]

    set puresc        0
    set hdl_in_c_flag 1
    set systemc_version 0
    set systemc_version_checked 0

    # register also for native UCLI, most checks are for SystemC
    register::preCommandAdd synopsys::save     { cbug::save_sc_cb_ }

    register::postCommandAdd synopsys::restart { cbug::pconfig_restore_ }

    trace var cbug::mode(fifo_dump_proc) w {cbug::_config_cb}
    trace var cbug::mode(fifo_dump_data) w {cbug::_config_cb}
}

#-----------------------------------------------------------------
#  Man/help for 'cbug'
#-----------------------------------------------------------------

helpdoc set {synopsys::cbug} {
    brief       [cbug::_manCbugText]
    usage       [cbug::_manCbugUsage]
    description [cbug::_manCbugFull]
    options     { subst }
}

proc cbug::_init { } {
}

namespace eval cbug { _init }   ;# force initial settings

;#
;#  Man for 'cbug' command
;#
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
;#       'full' gives long  description
proc cbug::help { { type text } } {

    set msg ""

    switch -glob -- $type {
        text { append msg [_manCbugText] }
        info { append msg [_manCbugInfo] }
        full { append msg [_manCbugFull] }
        simprofile { append msg [_manCbugSimprofile] }
        default { append msg [_manCbugInfo] }
    }
    return $msg
}

proc cbug::_manCbugText {} {
    return "Debugging support for C, C++ and SystemC source files"
}

proc cbug::_manCbugInfo {} {
    set msg "[_manCbugText]\n"
    append msg "usage: \n"
    append msg [_manCbugUsage]
    return [string trim $msg]
}

proc cbug::_manCbugUsage {} {
    set    msg "    cbug \[-auto\]  ==> attach CBug now = enable C debugging support\n"
    append msg "    cbug -detach  ==> detach CBug = disable C debugging support\n"
    return $msg
}

proc cbug::_manCbugFull {} {
    set msg ""
    append msg [_manCbugBasic]
    append msg [_manCbugDetach]
    append msg [_manCbugGeneral]
    append msg [_manCbugSimprofile]
    return $msg
}

;#
;#  Man for 'cbug'
;#
proc cbug::_manCbugBasic {} {
    set msg ""
    append msg "\nusage: cbug \[-auto\]\n"
    append msg "    attach CBug to the simulation\n"
    append msg "    \n"
    append msg "    Debugging of C/C++/SystemC code is supported through the CBug feature.\n"
    append msg "    CBug needs to be attached to the simulation in order to be used. You can\n"
    append msg "    attach CBug to the simulation at any time with the 'cbug' command and later\n"
    append msg "    detach with the 'cbug -detach` command if you like. Calling 'cbug' multiple\n"
    append msg "    time is OK; the first call will really attach CBug, later calls will be\n"
    append msg "    silently ignored.\n"
    append msg "    \n"
    append msg "    CBug always use gdb from your path as the debugger.\n"
    append msg "    We recommend to use gdb 6.1.1 or later.\n"
    append msg "    \n"
    append msg "    Use -auto to automatically attach CBug whenever possible. You can call cbug -auto\n"
    append msg "    as often and whenever you want. The first call after the tool has been running\n"
    append msg "    triggers one attempt to attach CBug and will produce an error message if it\n"
    append msg "    fails. Later calls of cbug -auto do not trigger any attempt nor message.\n"
    append msg "    \n"
    append msg "usage: cbug -always_on_tool_start <args>\n"
    append msg "    Specify to always start attach whenever a tool is started (attach\n"
    append msg "    is considered as the same as a tool start). The arguments are stored\n"
    append msg "    and will be used for a later attach on tool start.\n"
    append msg "    \n"
    append msg "usage: cbug -tool_start\n"
    append msg "    Call cbug with this argument directly after a tool is started.\n"
    append msg "    CBug will attach if previously specific with -always_on_tool_start,\n"
    append msg "    otherwise will do nothing.\n"
    append msg "    \n"
    return $msg
}

;#
;#  Man for 'cbug -detach'
;#
proc cbug::_manCbugDetach {} {
    set msg "usage: cbug -detach\n"
    append msg "    detach CBug from the simulation. This will disable C-debugging.\n"
    append msg "    \n"
    return $msg
}

;#
;#  Man for general information about CBug
;#
proc cbug::_manCbugGeneral {} {
    set msg ""
    append msg "\n"
    append msg "General information about CBug and Troubleshooting\n"
    append msg "\n"
    append msg "HDL versus C domain\n"
    append msg "-----------------------------\n"
    append msg "The simulation can be stopped in either the \"HDL domain\" (e.g. Verilog or VHDL\n"
    append msg "source code) or in the \"C domain\" (C, C++ or SystemC source code). Certain\n"
    append msg "behavior is different depending on the domain you are stooped in.\n"
    append msg "\n"
    append msg "In which domain am I stopped?\n"
    append msg "\n"
    append msg "You can notice in which domain the simulation is stopped by checking\n"
    append msg "the prompt. It is \"cbug\" in C domain and \"ucli\" in HDL domain. When\n"
    append msg "running under DVE, the lower right corner of DVE shows the domain.\n"
    append msg "\n"
    append msg "\n"
    append msg "What are the restrictions in the C domain?\n"
    append msg "---\n"
    append msg "If stopped in C domain, you cannot execute many commands that apply to the\n"
    append msg "HDL side. These are \n"
    append msg "* set/clear breakpoints in Vlog or VHDL code\n"
    append msg "* adding traces\n"
    append msg "* get/set/force/release of Vlog/VHDL variables\n"
    append msg "* opening the design hierarchy\n"
    append msg "* run for a specific amount of time\n"
    append msg "\n"
    append msg "The restrictions apply only temporarily as long as you are stopped in\n"
    append msg "C domain. Once the simulation continues and you are back in the HDL domain,\n"
    append msg "then these commands will work again.\n"
    append msg "\n"
    append msg "\n"
    append msg "What happens if I do such a command while stopped in C domain?\n"
    append msg "---\n"
    append msg "You get an error message like this:\n"
    append msg "\n"
    append msg "  Can not execute HDL commands while stuck in a C function. \n"
    append msg "  Continue out of the C function with ... and try again.\n"
    append msg "\n"
    append msg "\n"
    append msg "What can I do to get out of the C domain?\n"
    append msg "---\n"
    append msg "Continue the simulation so it will stop in HDL domain (Verilog/VHDL).\n"
    append msg "Use one of these commands:\n"
    append msg "\n"
    append msg "  * continue       to continue to next breakpoint\n"
    append msg "  * next -hdl      to stop at the next HDL line or C breakpoint \n"
    append msg "                   (whatever comes first).\n"
    append msg "\n"
    append msg "If you have no breakpoint set in HDL code, then the only way to get back\n"
    append msg "to the HDL domain is using the \"next -hdl\" command. This command will stop\n"
    append msg "at the next possible line in HDL domain or at the next breakpoint in\n"
    append msg "C domain, whatever comes first. In case you stop first at a C breakpoint, \n"
    append msg "use \"continue\" repeatedly to proceed until you stop in HDL domain. \n"
    append msg "\n"
    append msg "\n"
    append msg "\n"
    append msg "\n"
    append msg "Got lost in C domain / without-g.txt\n"
    append msg "-----------------------------\n"
    append msg "C source code can be compiled with or without the debug flag \"-g\". If\n"
    append msg "you stop in a function compiled without, then there is no source code\n"
    append msg "to display. Instead, CBug will print a message like\n"
    append msg "\n"
    append msg "  CBug: (W) Function Nabc_1 is compiled without -g.\n"
    append msg "\n"
    append msg "and show file without-g.txt.\n"
    append msg "\n"
    append msg "\n"
    append msg "When does this happen?\n"
    append msg "\n"
    append msg "There are several situations when that can happen. \n"
    append msg "* Your source code was compiled without the \"-g\" flag. Recompile\n"
    append msg "  all C/C++ source file and re-build the simulation. Use the following\n"
    append msg "  commands:\n"
    append msg "    - gcc -g ... file.c ...\n"
    append msg "    - syscan ... -cflags -g ... \n"
    append msg "    - vcs ... -cflags -g ...\n"
    append msg "    - scs ... -cflags -g ...\n"
    append msg "* You stepped into a system library functions like printf. Such functions\n"
    append msg "  are generally compiled without -g. Do not step *into* such function,\n"
    append msg "  instead use 'next' to step *over* these functions.\n"
    append msg "* When you stop in C file (for example due to a breakpoint) and then\n"
    append msg "  keep doing \"next\" or \"step\" then you will eventually step out of the C\n"
    append msg "  function and step into the VCS or SystemC kernel code. This code is\n"
    append msg "  compiled without -g flag.\n"
    append msg "\n"
    append msg "\n"
    append msg "What can I do?\n"
    append msg "\n"
    append msg "Advance simulation to a point where you can see source code again.\n"
    append msg "Use one of the following commands:\n"
    append msg "\n"
    append msg "  * continue       to continue to next breakpoint\n"
    append msg "  * next -hdl      to stop at the next HDL line or C breakpoint \n"
    append msg "                   (whatever comes first).\n"
    append msg "  * set a breakpoint at a known location (e.g., just after the call \n"
    append msg "    of the function where you just stepped in.) and continue.\n"
    return $msg
}

proc cbug::_manCbugSimprofile {} {
    set msg ""
    append msg ""
    append msg ""
    append msg "VCS runtime profile and CBug"
    append msg ""
    append msg "The VCS runtime profiler and CBug influence each other.\n"
    append msg "Using both together is not recommended. If you do it anyway,\n"
    append msg "then be aware that the runtime profile may not be accurate\n"
    append msg "anymore. Furthermore, interactive debug in C/C++/SystemC\n"
    append msg "source files may be affected, for example, a 'step'\n"
    append msg "command may lead --surprisingly-- into VCS-internal \n"
    append msg "functions used for profiling such as 'prof_time_sampler()'.\n"
    append msg "\n"
    append msg "Note 'CBUG-PROFILE-1' will be printed once when CBug\n"
    append msg "attaches in case that the runtime profile is active.\n"
    append msg "\n"
    append msg "If profiling is more important than debugging for you,\n"
    append msg "then detach CBug with command 'cbug -detach' rightaway \n"
    append msg "and proceed.\n"
    append msg "\n"
    append msg "If debugging is more important, then disable the runtime\n"
    append msg "profile with any one of the following approaches:\n"
    append msg "- Recompile without elab option '-simprofile'\n"
    append msg "- Restart the simulation with a runtime option\n"
    append msg "  '-simprofile noprof' or '-simprofile mem'\n"
    append msg "- Abort/disable the profiler with UCLI command\n"
    append msg "  'get cbug_simprofile_disable()'. All profile data may\n"
    append msg "  be lost but debugging in the C domain can proceed\n"
    append msg "  undisturbed.\n"
    append msg "\n"
    append msg "If the simulation happens to stop in a VCS-internal function\n"
    append msg "used for profiling such as 'prof_time_sampler(), then\n"
    append msg "warning CBUG-PROFILE-2 will be printed. If you want to\n"
    append msg "continue debugging, then proceed as follows:"
    append msg "- First type 'get cbug_simprofile_disable()'\n"
    append msg "- Next, type UCLI command 'stack' and locate your function\n"
    append msg "  from which the runtime profiler call started.\n"
    append msg "- Type 'next -end' repeatedly until you reach your\n"
    append msg "  function again.\n"
    append msg "- Proceed with debugging as usual. The runtime profiler\n"
    append msg "  should not interfere anymore. Note that profile data\n"
    append msg "  may be lost or invalid.\n"
    append msg "\n"
    append msg "Note that the VCS *memory* profiler and CBug can be used\n"
    append msg "together without problems.\n"
    return $msg
}


#
# cbug::supportedPlatform
# is this platform supported by CBug ?
#
proc cbug::supportedPlatform { arch } {
    switch $arch {
        redhat72 -
        linux64 -
        amd64 -
        suse32 -
        suse64 -
        aarch64 -
        linux { return 1 }
        default { return 0 }
    }
}

proc cbug::man_forkpty {} {
    set msg ""
    append msg "CBug uses OS call forkpty() to launch gdb. This call\n"
    append msg "may fail in rare cases. If so, then please check the Unix\n"
    append msg "installation of your host. Look for the permission\n"
    append msg "of 'pt_chown'. The correct permission should be\n"
    append msg "'-rws******' whereby the 's' in 4th position is\n"
    append msg "important. The location of pt_chown varies with the\n"
    append msg "Unix version.\n"
    append msg  "    RedHat:\n"
    append msg  "      ls -lL /usr/libexec/pt_chown\n"
    append msg  "    SuSe server 11 SP1:\n"
    append msg  "      ls -lL /usr/lib64/pt_chown\n"
    append msg  "      ls -lL /usr/lib/pt_chown\n"
    append msg  "    SuSe server 10:\n"
    append msg  "      ls -lL /usr/lib64/pt_chown\n";
    return $msg
}


#
# cbug::cbug     Start / detach CBug
#
proc cbug::cbug { args } {

    variable tried_auto_start
    variable auto_start_args
    variable auto_start_flag
    variable disable_reason
    variable auto_start_on_restart

    if { $ucliCore::ucTrace >= 2 } {
        puts "  cbug::cbug called with $args"
    }

    set nArgs [llength $args]
    set arg0 [lindex $args 0]
    set arg1 [lindex $args 1]

    # -help
    if { [synUtils::matches "-help" $args] } {
        return [help synopsys::cbug]
    }

    if { $nArgs == 1 && $arg0=="-detach" } {
        set tried_auto_start 0
        set auto_start_on_restart 0
        return [ucliCore::stop_cbug detach]
    }

    #
    # -always_on_tool_start [<args>] :
    #   specify to always attach cbug whenever a
    #   simulation starts. Remember args.
    #
    if { $nArgs >= 1 && $arg0=="-always_on_tool_start" } {
        set auto_start_flag 1
        set auto_start_args [lrange $args 1 end]
        return [ cbug -auto ] ;# try start rightaway
    }

    #
    # -disable <reason> :
    #   disable that CBug can be started. Give reason why.
    #
    if { $nArgs == 2 && $arg0=="-disable" } {
        set cbug::disable_reason $arg1
        return
    }

    #
    # -enable :
    #   enable that CBug can be started.
    #   Cancels previous -disable (if any)
    #
    if { $nArgs == 1 && $arg0=="-enable" } {
        catch { unset cbug::disable_reason }
        return
    }

    #
    # -tool_start :
    #   start now cbug if previously specified with -always_on_tool_start
    #
    if { ($nArgs >= 1 && $arg0=="-tool_start") || $auto_start_on_restart } {
        if { $auto_start_flag || $auto_start_on_restart } {
            set auto_start_on_restart 0
            return [cbug -auto]
        }
        return
    }

    # -auto: try to start cbug. Try only once after tool has been started.
    #  Avoid useless error messages.
    set auto 0
    if { $nArgs >= 1 && $arg0=="-auto" } {
        set auto 1
        set args [lrange $args 1 end]
        set nArgs [llength $args]
        set arg0 [lindex $args 0]
    }
    if { $auto } {
        if { $tried_auto_start } { return }           ;# try only once
        if { [ucliCore::getToolPID] <= 0 } { return } ;# on first occasion once tool runs
        set tried_auto_start 1
        if { [ucliCore::cbugActive] } { return }
        if { $cbug::mode(attach)=="explicit" } { return }
        if { ! [reverse::executingReverseCommand] } {
            puts "Information: CBug is automatically attaching. This can be"
            puts "disabled with command \"cbug::config attach explicit\".\n"
        }
    }

    if { [ucliCore::cbugActive] } {
        puts "Information: CBug is already attached to the simulation"
        return
    }

    # we can only attach CBug to a running simulation. Check that we have one.
    if { [ucliCore::getToolPID] <= 0 } {
        return -code error [ synUtils::ucliMsgReport4SimStopped "'cbug'"]
    }

    # check is disabled
    if { [info exists cbug::disable_reason] } {
        return -code error [synUtils::ucliMsgReport UCLI-047 $disable_reason]
    }

    # -------
    # if we reach this point, then really try to start cbug
    # -------

    set saveBlock [synUtils::isSaveBlockOn]
    ;#puts "Save Block found = $saveBlock"

    if { $ucliCore::nativeUcliMode == 1 && $saveBlock == 0} {
        return -code error [synUtils::ucliMsgReport UCLI-118]
    }

    if { $ucli::ucliPrompt == "init% " } {
        return -code error [synUtils::ucliMsgReport UCLI-INVALID-CMD-SV-INIT "cbug"]
    }

    # check for CBug removed: it works now also with checkpoints and reverse

    # if called without any other arg, then use auto_start_args
    if { $nArgs==0 && $auto_start_args!=""} {
        set args $auto_start_args
        set nArgs [llength $args]
        set arg0 [lindex $args 0]
        if { $ucliCore::ucTrace >= 3 } { puts "   use auto_start_args: $args" }
    }

    set arch [synUtils::getArch]

    if { [llength $arch] > 0 && ! [cbug::supportedPlatform $arch] } {
        return -code error [synUtils::ucliMsgReport UCLI-048 $arch]
    }

    set x [synopsys::call +cbug valid]
    if { $x=="1" } {
        return -code error [synUtils::ucliMsgReport CBUG-DISABLED-FPGA]
    }


    # locate CBug, tool and pid
    set toolPath [format "%s/%s" [ucliCore::getToolInfo dirPath] [ucliCore::getToolInfo exeName]]
    if { ! [file executable $toolPath] || [file isdirectory $toolPath] } {
        return -code error [synUtils::ucliMsgReport UCLI-047 "no executable tool at $toolPath" ]
    }
    set pid [ucliCore::getToolPID]

    if { [info exists ::env(CBUG_EXEC)] } {
        set cbug $::env(CBUG_EXEC)
    } else {
        if { ! [info exists ::env(VCS_HOME)] } {
            return -code error [synUtils::ucliMsgReport UCLI-047 "VCS_HOME is not set"]
        }
        set d [format "%s/%s" $::env(VCS_HOME) $arch]
        if { [llength $arch] > 0 && [file isdirectory $d] } {
            set cbug [format "%s/%s/bin/CBug" $::env(VCS_HOME) $arch]
        } else {
            set cbug [format "%s/bin/CBug" $::env(VCS_HOME)]
        }
    }
    if { ! [file executable $cbug] } {
        return -code error [synUtils::ucliMsgReport UCLI-047 "Cannot execute CBug at $cbug. File not executable."]
    }

    # which debugger to use
    if { [info exists ::env(CBUG_DEBUGGER)] } {
        set debugger $::env(CBUG_DEBUGGER)
        if { ! [info exists ::env(PYTHONHOME)] && [info exists ::env(CBUG_PYTHONHOME)] } {
            set ::env(PYTHONHOME) $::env(CBUG_PYTHONHOME)
        }
    } else {
        # locate in sandbox or image
        if { $cbug::mode(enable_python) == "0" } {
            set debugger $::env(VCS_HOME)/bin/cbug-gdb-64/bin/gdb
            if { ! [file executable $debugger] } {
                set debugger $::env(VCS_HOME)/$arch/bin/cbug-gdb-64/bin/gdb
            }
        } else {
            set debugger $::env(VCS_HOME)/bin/cbug-gdb-64-python/bin/gdb
            if { ! [file executable $debugger] } {
                set debugger $::env(VCS_HOME)/$arch/bin/cbug-gdb-64-python/bin/gdb
            }
            if { ! [info exists ::env(PYTHONHOME)] } {
                if { [info exists ::env(CBUG_PYTHONHOME)] } {
                    set ::env(PYTHONHOME) $::env(CBUG_PYTHONHOME)
                } else {
                    set ::env(PYTHONHOME) $::env(VCS_HOME)/$arch/bin/Python-2.7.15
                }
            }
        }

        if { ! [file executable $debugger] } {
            synUtils::ucliMsgReportWarn UCLI-057 $debugger "File does not have executable permissions"
            if { [ catch { set debugger [exec which gdb] } err] } {
                synUtils::ucliMsgReportWarn UCLI-058
                set debugger gdb
            }
        }

        if { $nArgs > 0 } {
            switch  -exact -- [lindex $args 1] {
                -debugger {
                    if { $nArgs != 2 } { return [cbug::_manCbugInfo] }
                    set debugger [lindex $args 2]
                }
                default {  return [cbug::_manCbugInfo] }
            }
        }
    }
    set ::env(CBUG_DEBUGGER) $debugger

    if { $ucliCore::ucTrace >= 3 } {
        puts "  cbug::cbug about to start cbug=$cbug tool=$toolPath pid=$pid arch=$arch debugger=$debugger"
    }

    if { [info exists ::env(CBUG_DEBUGGER_ARGS)] } {
        set debugger_args $::env(CBUG_DEBUGGER_ARGS)
    } else {
        set debugger_args {}
        if { $cbug::mode(startup) == "slow_and_thorough" } { lappend debugger_args --readnow }
    }

    if { [reverse::executingReverseCommand] } {
        lappend debugger_args --silent
    }

    if { $ucliCore::ucTrace >= 3 } {
        puts "  cbug::cbug about to start cbug=$cbug tool=$toolPath pid=$pid arch=$arch debugger=$debugger debugger_args=$debugger_args"
    }

    set full64_flag ""
    if { [call +cbug is64bit] } { set full64_flag "-full64" }

    catch {call +cbug ena_gdb_attach}

    if {$stat::on} {stat::begin "synopsys::cbug attach"}
    set t_start [clock seconds]
    set warn_if_slow 0
    if { ! $cbug::_attach_slow_notified && $cbug::mode(startup) != "fast_and_sloppy" && ![cbug::_regr_mode]} {
        set warn_if_slow 1
    }
    if {$warn_if_slow} {set notify_id [after 10000 cbug::_attach_slow_notify]}

    set result [ucliCore::start_cbug $cbug $toolPath $pid $debugger_args]

    if {$warn_if_slow} {after cancel $notify_id}
    set t_diff [expr [clock seconds] - $t_start]
    if {$stat::on} {stat::end "synopsys::cbug attach"}

    # DVE and other applications might be sensitive to errorInfo,
    # therefore make sure a failure leaves no trace
    set old_errorInfo $::errorInfo
    set old_errorCode $::errorCode
    catch { cbug::pconfig_restore }
    set ::errorInfo $old_errorInfo
    set ::errorCode $old_errorCode

    return $result;
}

#
# cbug::abort
#
# If calling when cbug is attaching:
# shut-down cbug brutally without any further attempt to do synchronization
#
# Illegal to call when cbug is not active at all or already attached.
#
proc cbug::abort {} {
    if {! $cbug::attaching} {
        return -code error [synUtils::ucliMsgReport UCLI-049 ]
    }
    set pid [ucliCore::getToolPID_CBUG]
    puts "Kill CBug process $pid"
    exec kill -9 $pid
    exec sleep 1
}

#
# cbug::hasFinished      call when CBug has finished
#  - regularly with stop_bug
#  - abort_bug during attaching
#  - cbug crashed
#
# Routine will close/unset all variable and cleanup
# all internal states. It also does resets settings
# for periodic time update etc that were modified for
# CBug
#
proc cbug::hasFinished { { abnormal_shutdown 0 } } {

    variable tried_auto_start

    catch {close $ucliCore::subjob_cbug}
    catch {unset ucliCore::subjob_cbug}
    array unset ucliCore::tool PID_CBUG
    set ucliCore::expect_cbug_eof 0
    set ucliCore::cbug_active 0
    set cbug::attaching 0
    set tried_auto_start 0

    if { $abnormal_shutdown } {
        set ucliCore::tool(init_cbug) 2
    } else {
        set ucliCore::tool(init_cbug) -
    }
}

#
# callback before synopsys::watch is executed:
# automatically attach cbug if filename is in C domain
#
proc cbug::attach_on_bp { args } {

    if { $cbug::attach_on_bp_flag } {
        if { [regexp { \-test} $args all dummy] } {
            return
        }
        if { [regexp {\-file\s+(\S+)} $args all fname] } {
            if { [regexp {([^\{\}]+)\}+} $fname all x] } {
                set fname $x
            }
            if { [synUtils::fname_is_C_domain $fname] } {
                cbug -auto
            }
        }
    }
}

#
# configure cbug options
#
# leaving add_sc_class_members in here for a transition period,
# it now issues a UCLI-050-DEP warning:
proc cbug::config { {mode -help} {value1 ""} {value2 "<undef>"} {value3 "<undef>"} } {

    switch -exact -- $mode {
        -help              { return [cbug::_config_help $value1] }
        startup            { return [cbug::_config_startup $value1] }
        attach             { return [cbug::_config_attach $value1] }
        add_sc_source_info { return [cbug::_config_add_sc_source_info $value1] }
        add_sc_class_members { return [cbug::_config_add_sc_class_members $value1] }
        fifo_dump          { return [cbug::_config_fifo_dump $value1 $value2 $value3] }
        radix              { return [cbug::_config_radix $value1] }
        pretty_print       { return [cbug::_config_pretty_print $value1] }
        step_through       { return [cbug::_config_step_through $value1] }
        pthread_locking    { return [cbug::_config_pthread_locking $value1] }
        allow_sw_vcbp      { return [cbug::_config_allow_sw_vcbp $value1] }
        enable_python      { return [cbug::_config_enable_python $value1] }
        max_array_elements { return [cbug::_config_max_array_elements $value1] }
        uvmml_qstatic      { return [cbug::_config_uvmml_qstatic $value1] }
        default { return -code error [synUtils::ucliMsgReport UCLI-050 $mode] }


    }
    return
}

proc cbug::_config_help { value } {
    set msg ""
    append msg "Configure CBug:\n"
    append msg "   \n"
    append msg "cbug::config <mode>\n"
    append msg "  \n"
    append msg "==> print current setting of <mode>\n"
    append msg "\n"
    append msg "cbug::config attach auto|always|explicit\n"
    append msg "  \n"
    append msg "==> When should CBug attach? Default is 'auto'.\n"
    append msg "\n"
    append msg "cbug::config startup slow_and_thorough|fast_and_sloppy\n"
    append msg "  \n"
    append msg "==> How does gdb read symbolic information when CBug attaches:\n"
    append msg "   The mode 'slow_and_thorough' instructs gdb to read all available C/C++ debug\n"
    append msg "   information at the time when CBug/gdb is attaching. The time to attach and\n"
    append msg "   memory consumed by gdb will increase. The mode 'fast_and_sloppy' postpones\n"
    append msg "   loading debug information until it is needed. CBug will attach faster, and gdb\n"
    append msg "   will use less memory but debugging may be hindered in rare cases, for eample\n"
    append msg "   setting breakpoints in inlined methods. Default is 'fast_and_sloppy'.\n"
    append msg "   \n"
    append msg "cbug::config add_sc_source_info auto|always|explicit\n"
    append msg "   \n"
    append msg "==> The cbug::add_sc_source_info command stores source file/line information for all SystemC\n"
    append msg "   instances and processes in the VPD file. Doing that may take\n"
    append msg "   a long time but is useful for post-processing a VPD file after the simulation ended.\n"
    append msg "   'auto' invokes cbug::add_sc_source_info automatically when CBug attaches and the\n"
    append msg "   simulation runs without the DVE GUI; 'always' invokes cbug::add_sc_source_info\n"
    append msg "   automatically whenever CBug attaches; 'explicit' never invokes it automatically.\n"
    append msg "   Default is 'auto'.\n"
    append msg "   \n"
    append msg "   \n"
    append msg "cbug::config fifo_dump data off \[<path-to-fifo>\]\n"
    append msg "cbug::config fifo_dump data on  \[<path-to-fifo>\]\n"
    append msg "cbug::config fifo_dump data 10  \[<path-to-fifo>\]\n"
    append msg "cbug::config fifo_dump proc on\n"
    append msg "cbug::config fifo_dump proc off\n"
    append msg "   \n"
    append msg "==> Configures how much data is dumped into a VPD file for sc_fifo objects.\n"
    append msg "   \n"
    append msg "   Default is to print only the number of available data elements as a single\n"
    append msg "   number which is the same as setting \"data off\". Setting \"data on\" prints\n"
    append msg "   all data regardless of their number. Setting \"data 10\" restricts the data\n"
    append msg "   to the 5 most recent and 5 least recent values. If no path is specified,\n"
    append msg "   then the limit applies to all FIFOs. If a path is specified, then this\n"
    append msg "   limit applies to just the specified FIFO.\n"
    append msg "   Setting \"proc on\" enables to print which processes are dynamically\n"
    append msg "   waiting for a read() or write() operation, which are usually the thread\n"
    append msg "   processes that got stuck in sc_fifo::write() or read() method. This\n"
    append msg "   setting applies to all FIFOs. Processes are never printed for FIFOs that\n"
    append msg "   have \"data off\" specified.\n"
    append msg "   \n"
    append msg "cbug::config radix auto|dec|oct|hex\n"
    append msg "==> Configures the default radix for ANSI integer types and native SystemC bit-vectors.\n"
    append msg "   Applies to all values from the C-domain with a type that is either an\n"
    append msg "   integer-type (e.g. 'int') or a native SystemC bit-vector type (e.g.\n"
    append msg "   sc_int or sc_lv).\n"
    append msg "   Does not apply to strings, bool and enums and other types that cannot be\n"
    append msg "   easily expressed as an integer.\n"
    append msg "       Example for an integer with decimal value 17:\n"
    append msg "   'auto' the radix is selected by GDB. In most case same as 'dec'.\n"
    append msg "   'dec'  17\n"
    append msg "   'oct'  021\n"
    append msg "   'hex'  0x11\n"
    append msg "   \n"
    append msg "cbug::config pretty_print always|auto|off\n"
    append msg "   \n"
    append msg "==> Configures how much data is printed for SystemC class, and struct objects.\n"
    append msg "   'always' prints concise data for all ojects which pretty_print supports.\n"
    append msg "            This is the default in UCLI mode.\n"
    append msg "   'auto'   prints concise data except for sc_fifo and tlm_gp.\n"
    append msg "            This is the default in DVE and supports interective expansion of \n"
    append msg "            sc_fifo and tlm_gp in the Locals and Watch panes.\n"
    append msg "   'off'    prints detailed data for all class and struct objects.\n"
    append msg "            This is useful in DVE to support the interective expansion of \n"
    append msg "            classes and structs in the Locals and Watch panes.\n"
    append msg "   \n"
    append msg "cbug::config step_through on|off\n"
    append msg "   \n"
    append msg "==> Configures whether to turn allow step-through for STL/Kernel functions or not.\n"
    append msg "   Default is on which means it will not stop in SystemC kernel code or STL functions. \n"
    append msg "   \n"
    append msg "cbug::config pthread_locking on|off\n"
    append msg "   \n"
    append msg "==> Configures gdb posix thread locking for 'step' and 'next' commands.\n"
    append msg "    Default is off.\n"
    append msg "    If locking is off, then a 'step' or a 'next' command may switch to a\n"
    append msg "    different posix thread. If locking is on, then a 'step' or 'next'\n"
    append msg "    command will always stay in the current thead even if this thread is\n"
    append msg "    waiting for another thread. This may cause a deadlock, simulation may hang.\n"
    append msg "    Do not enable locking for Systemc posix threads.\n"
    append msg "   \n"
    append msg "cbug::config allow_sw_vcbp on|off\n"
    append msg "   \n"
    append msg "==> Allow software value-change breakpoints, a.k.a. GDB software watchpoint.\n"
    append msg "    Any software VCBP will drastically slow-down the simulation.\n"
    append msg "    Use only with caution.\n"
    append msg "   \n"
    append msg "cbug::config enable_python on|off\n"
    append msg "   \n"
    append msg "==> Turn on or off the support of Python in gdb.\n"
    append msg "    Python allows to have a better display of STL containers\n"
    append msg "    such as std::vector or std::list in CBug and in Verdi.\n"
    append msg "   \n"
    append msg "cbug::config max_array_elements <number>\n"
    append msg "   \n"
    append msg "==> Configure the maximum number of displayed elements\n"
    append msg "    in an array or a vector.\n"
    append msg "   \n"
    append msg "cbug::config uvmml_qstatic on|off\n"
    append msg "   \n"
    append msg "==> Enable interactive debugging (breakpoint, step, next, ...) during the\n"
    append msg "    quasi-static phase of UVM_ML.\n"
    append msg "    If turned off: the simulation will automatically do a 'run 0' during\n"
    append msg "      simulation startup. Interactive debug of SV or C++ code during the UVM \n"
    append msg "      build and connect phase is not possible. SystemC instances and processes\n"
    append msg "      that are created during the quasi-static phase are visible in the hierarchy\n"
    append msg "      and can be fully debugged.\n"
    append msg "    If turned on: the 'run 0' is not done. Interactive debug in SV or C++ code\n"
    append msg "      is possible during all UVM phases. SystemC instances and processes\n"
    append msg "      that are created during the quasi-static phase may NOT be visible in the \n"
    append msg "      hierarchy or may not be fully debuggable.\n"
    append msg "    Default: off. Set env var CBUG_UVMML_QSTATIC to change default to 'on'.\n"
    append msg "   \n"
}



proc cbug::_config_attach { value } {
    # check that value is legal
    switch $value {
        always -
        auto -
        explicit {}
        "" { return $cbug::mode(attach) }
        default {
            ;# unknown value for attach
            return -code error [synUtils::ucliMsgReport UCLI-051 $value attach "always, auto, explicit"]
        }
    }

    set cbug::mode(attach) $value

    if { $value=="auto" } {
        set cbug::attach_on_bp_flag 1
        set cbug::tried_auto_start 0
    } else {
        set cbug::attach_on_bp_flag 0
    }

    if { $value=="always" } {
        set cbug::auto_start_flag 1
    } else {
        set cbug::auto_start_flag 0
    }
    return
}

proc cbug::_config_startup { value } {
    # check that value is legal
    switch $value {
        "" { return $cbug::mode(startup) }
        fast_and_sloppy -
        slow_and_thorough { set cbug::mode(startup) $value }
        default {
            return -code error [synUtils::ucliMsgReport UCLI-051 $value startup "fast_and_sloppy or slow_and_thorough"]
        }
    }
}

proc cbug::_config_add_sc_source_info { value } {
    # check that value is legal
    switch -- $value {
        auto -
        always -
        explicit {}
        "" { return $cbug::mode(add_sc_source_info) }
        default {
            return -code error [synUtils::ucliMsgReport UCLI-051 $value add_sc_source_info "always, auto, explicit"]
        }
    }
    set cbug::mode(add_sc_source_info) $value
}

proc cbug::_config_step_through { value } {
    # check that value is legal
    switch -- $value {
        on -
        off {}

        "" {
            set val "off"
            catch {set val $ucliCore::cbug_mode(step_through)}
            return $val
        }
        default {
            return -code error [synUtils::ucliMsgReport UCLI-051 $value step_through "on off"]
        }
    }
    cbug -auto
    cbug::pconfig_add -exec cbugMode_step_through "ucliCore::cbugMode step_through $value"
    return {}
}

proc cbug::_config_add_sc_class_members { value } {
    # check that value is legal
    switch -- $value {
        auto -
        always { set ucli_conf "on" }
        explicit { set ucli_conf "off" }
        "" {
            synUtils::ucliMsgReport UCLI-050-DEP add_sc_class_members "config syscaddplainmembers" "config syscaddplainmembers"
            return synopsys::config syscaddplainmembers
        }
        default {
            return -code error [synUtils::ucliMsgReport UCLI-051 $value add_sc_class_members "always, auto, explicit"]
        }
    }
    synUtils::ucliMsgReport UCLI-050-DEP add_sc_class_members "config syscaddplainmembers $ucli_conf" "config syscaddplainmembers on|off|dontcare"
    synopsys::config syscaddplainmembers $ucli_conf
}

proc cbug::_config_pthread_locking { value } {
    # check that value is legal
    switch -- $value {
        on -
        off {}

        "" {
            set val "off"
            catch {set val $ucliCore::cbug_mode(pthread_locking)}
            return $val
        }
        default {
            return -code error [synUtils::ucliMsgReport UCLI-051 $value pthread_locking "on off"]
        }
    }
    cbug -auto
    cbug::pconfig_add -exec cbugMode_pthread_locking "ucliCore::cbugMode pthread_locking $value"
    return {}
}

proc cbug::_config_allow_sw_vcbp { value } {
    # check that value is legal
    switch -- $value {
        on -
        off {}

        "" {
            set val "off"
            catch {set val $ucliCore::cbug_mode(allow_sw_vcbp)}
            return $val
        }
        default {
            return -code error [synUtils::ucliMsgReport UCLI-051 $value allow_sw_vcbp "on off"]
        }
    }
    cbug -auto
    cbug::pconfig_add -exec cbugMode_allow_sw_vcbp "ucliCore::cbugMode allow_sw_vcbp $value"
    return {}
}

proc cbug::_config_enable_python { value } {
    # check that value is legal
    switch $value {
        "" { return $cbug::mode(enable_python) }
        on { set cbug::mode(enable_python) "1" }
        off { set cbug::mode(enable_python) "0" }
        default {
            return -code error [synUtils::ucliMsgReport UCLI-051 $value enable_python "on off"]
        }
    }
}

proc cbug::_config_max_array_elements { value } {
    # check that value is legal
    if {![string is integer -strict $value] || ($value < 0)} {
        return -code error [synUtils::ucliMsgReport UCLI-051 $value max_array_elements "positive number"]
    }
    # keep the value
    set cbug::mode(max_array_elements) $value
    # apply the value only if cbug is started
    if {$ucliCore::cbug_active} {
        cbug::set_max_array_elements
    }
}

proc cbug::_config_uvmml_qstatic { value } {
    # check that value is legal
    switch $value {
        "" { return $cbug::mode(uvmml_qstatic) }
        on { set cbug::mode(uvmml_qstatic) "1" }
        off { set cbug::mode(uvmml_qstatic) "0" }
        default {
            return -code error [synUtils::ucliMsgReport UCLI-051 $value uvmml_qstatic "on off"]
        }
    }
}

proc cbug::set_max_array_elements {} {
    set iclRtn [ synUtils::sendTool2 -cbug _icl_directCmd "set \$cbug_max_array_elements=$cbug::mode(max_array_elements)" ]
    return $iclRtn
}

# Hint about implementation: the chain-of-events for setting
# fifo_dump configuration is a a bit tricky because both
# UCLI and DVE must be able to modify the default value on equal terms
# and they need to be to be remembered after restart.
#
# (1) Calling "cbug::config fifo_dump proc (on|off)"
#     sets variable cbug::mode(fifo_dump_proc) which ...
# (2) triggers trace "w" callback cbug::_config_cb  which executes ...
# (3) synopsys::call +cbug sc_snps_fifo_dump_proc=(0|1) which ...
# (4) sets variable bf_fifo_dump_proc which is used by SC kernel
#
# When one types cbug::config command, then (1)-(4) happen.
# When one clicks in DVE in the preferences, then DVE changes
# the preferences -category {Globals} -key {cbug_fifo_dump_enable_data}
# etc, which trigger a callback of UCLI proc
# gui_pref_notify_ucli_cbug_fifo_dump_data defined in DVE which
# cause (3)+(4) to happen.
# Modify variable cbug::mode(fifo_dump_proc) directly and (2)-(4) will happen.
# On connect/start/restart, cbug::pconfig_restore is called, causing (2)-(4).
#
# Note that DVE has no support to set data limit for a specific
# fifo, just the general data limit. Therefore the chain above is
# used only for commands "cbug::config fifo_dump data 10" and
# "cbug::config fifo_dump proc on". A different chain is used to
# set fifo specific data limits specified by command
# "cbug::config fifo_dump_data 10 Top.fifo". Here the chain is
# (1) Calling "cbug::config fifo_dump data 10 Top.fifo"
#     adds a command to cbug::pconfig:
#         "call +cbug sc_snps_fifo_dump_data=$val:$obj"
#     pconfig executes the command rightaway ...
# (3) synopsys::call +cbug sc_snps_fifo_dump_data=10:Top.fifo which ...
# (4) calls C_sc_snps_cbug_fifo_set_limit_num_objects
#     which is a pointer to sc_snps_cbug_fifo_set_limit_num_objects()
#     in the SC kernel

proc cbug::_config_fifo_dump { what limit obj } {
    set scver [cbug::get_systemc_version]
    switch -- $scver {
        233 -
        232 -
        231 -
        230 -
        220 {}
        0 -
        default { return -code error \
                [synUtils::ucliMsgReport CBUG-NOSC {cbug::config fifo_dump}]}
    }
    switch -- $what {
        proc {
            if {$obj != "<undef>"} {
                return -code error [synUtils::ucliMsgReport UCLI-052 {cbug::config fifo_dump proc} 2 1]
            }
            switch -- $limit {
                on  { set cbug::mode(fifo_dump_proc) 1 }
                off { set cbug::mode(fifo_dump_proc) 0 }
                <undef> {
                return -code error [synUtils::ucliMsgReport UCLI-052 {cbug::config fifo_dump proc} 0 1] }
                default {
                    return -code error [synUtils::ucliMsgReport UCLI-051 $limit "fifo_dump proc" "'on' or 'off'"]
                }
            }
            return
        }
        data {
        return [cbug::_config_fifo_dump_data $limit $obj] }
        default {
            return -code error [synUtils::ucliMsgReport UCLI-051 $what fifo_dump "'proc' or 'data'"]
        }
    }
}

proc cbug::_config_fifo_dump_data {  limit  obj } {
    switch -regexp -- $limit {
        on { set val 0 }
        off { set val -1 }
        ^[0-9]+$ { set val $limit }
        ^<undef>$ {
            return -code error [synUtils::ucliMsgReport UCLI-052 \
                    "cbug::config fifo_dump data" 0 "1 or 2"]
        }
        default {
            return -code error [synUtils::ucliMsgReport UCLI-051 "$limit" \
                    "fifo_dump data" "'on', 'off' or a positive number"]
        }
    }
    if { $obj == "<undef>" } {
        set cbug::mode(fifo_dump_data) $val
        return
    } else {
        set R [ cbug::pconfig_add -exec \
                "fifo_dump data $obj" \
                "call +cbug sc_snps_fifo_dump_data=$val:$obj" ]
        switch -regexp -- $R {
            ^-?[0-9]+$ {}
            default {
                return -code error [synUtils::ucliMsgReport CBUG-CONFIG "fifo_dump" $R]
            }
        }
        return
    }
}

proc cbug::_config_cb { name elem op } {
    set arch [synUtils::getArch]
    if { [llength $arch] > 0 && ! [cbug::supportedPlatform $arch] } {
        return
    }
    if {$elem != ""} {
        set name ${name}($elem)
    }
    upvar $name value
    switch -exact -- $name {
        cbug::mode(fifo_dump_proc) { catch { call +cbug sc_snps_fifo_dump_proc=$value } }
        cbug::mode(fifo_dump_data) { catch { call +cbug sc_snps_fifo_dump_data=$value } }
        default { puts "cbug::_config_cb ignores CB for $name" }
    }
}


proc cbug::_config_radix { value } {
    # check that value is legal
    switch $value {
        auto -
        dec -
        oct -
        hex {}
        "" { # no arg: print current setting
            set val $cbug::mode(radix)
            if { [info exist ucliCore::cbug_mode(radix)] } {
                set val $ucliCore::cbug_mode(radix)
            }
            return $val
        }
        default {
            ;# unknown value for radix
            return -code error [synUtils::ucliMsgReport UCLI-051 $value radix "auto, dec, oct, hex"]
        }
    }

    # local cache
    set cbug::mode(radix) $value

    if { [ucliCore::cbugActive] } {
        cbug::pconfig_add -exec cbugMode_radix "ucliCore::cbugMode radix $value"
    } else {
        cbug::pconfig_add -noexec cbugMode_radix "ucliCore::cbugMode radix $value"
    }
    return {}
}


proc cbug::_config_pretty_print { value } {
    # check that value is legal
    switch $value {
        always -
        auto -
        off {}
        "" {
            set val $cbug::mode(pretty_print)
            if { [info exist ucliCore::cbug_mode(pretty_print)] } {
                set val $ucliCore::cbug_mode(pretty_print)
            }
            return $val
        }
        default {
            ;# unknown value for pretty_print
            return -code error [synUtils::ucliMsgReport UCLI-051 $value pretty_print "always, auto, off"]
        }
    }

    # local cache
    set cbug::mode(pretty_print) $value

    if { [ucliCore::cbugActive] } {
        cbug::pconfig_add -exec cbugMode_pretty_print "ucliCore::cbugMode pretty_print $value"
    } else {
        cbug::pconfig_add -noexec cbugMode_pretty_print "ucliCore::cbugMode pretty_print $value"
    }
    return {}
}


#
# Persistent CBug configurations:
# Support to store settings that affect either CBug, gdb or C/C++/SystemC part
# of simv such that they are remembered after a restart of simv.
#
# cbug::pconfig_add (-exec|-noexec) ident md
#                                      Add new command. Distinguish commands by ident,
#                                       so same command with same ident but different
#                                       arguments is stored only once. Option -exec
#                                       executes command prior to storing.
# cbug::pconfig_restore                Restore (execute) commands
#                                       Will be called automatically after restart.
#                                       Commands causing errors are printed and remove.
# cbug::pconfig_clear                  Clear storage = forget all commands
#                                       will be called automatically on start
#
# Besides the settings stored with pconfig_add, there are a few hard-coded settings:
# * cbug::mode(fifo_dump_data)  config how FIFO dumping works: num data items
# * cbug::mode(fifo_dump_proc)   " , show processes
#
proc cbug::pconfig_add { mode ident cmd } {
    set result {}
    if {$mode == "-exec"} {
        if {[catch $cmd result]} {
            return -code error [synUtils::ucliMsgReport CBUG-INT-WARN \
                    "Executing '$cmd' for '$ident' failed: $result"]
        }
    }
    set cbug::pconfig_cmds($ident) $cmd
    return $result
}

proc cbug::pconfig_restore {} {

    # hard-coded variables:
    # set the same value, this will trigger write callback cbug::_config_cb
    catch { set cbug::mode(fifo_dump_proc) $cbug::mode(fifo_dump_proc) }
    catch { set cbug::mode(fifo_dump_data) $cbug::mode(fifo_dump_data) }

    # everything else
    if {[array size cbug::pconfig_cmds]==0} { return }
    if {![ucliCore::cbugActive]} { return }
    foreach idx [array names cbug::pconfig_cmds] {
        set cmd $cbug::pconfig_cmds($idx)
        if {[catch $cmd result]} {
            puts [synUtils::ucliMsgReport CBUG-CMD-RESTORE $cmd \
            "FIFO dumping configuration" $result]
            array unset cbug::pconfig_cmds $idx
        }
    }
}

proc cbug::pconfig_restore_ { args } {
    cbug::pconfig_restore
}

proc cbug::pconfig_clear {} {
    set cbug::mode(fifo_dump_proc) 0
    set cbug::mode(fifo_dump_data) -1
    array unset ::cbug::pconfig_cmds
    array set ::cbug::pconfig_cmds {}
}

proc cbug::pconfig_clear_ { args } {
    cbug::pconfig_clear
}

#
# cbug::addr_of_sc_object  <path>
#
# Return address of SystemC object located by MHPI <path>, e.g. "0xa124b"
# Return error if address cannot be located for any reason
#
proc cbug::addr_of_sc_object { path } {
    # make sure we can ask CBug about SystemC
    set scver [cbug::get_systemc_version]
    if {$scver==0} {
        return -code error [synUtils::ucliMsgReport CBUG-NOSC "cbug::addr_of_sc_object"]
    }
    cbug -auto
    if {![ucliCore::cbugActive]} {
        return -code error [synUtils::ucliMsgReport UCLI-053]
    }

    # get addr, strip down to "0x12a4b"
    set arg "cbug_wrap_get_sysc_object_by_name(\"$path\")"
    if {[catch {get $arg} addr]} {
        return -code error [synUtils::ucliMsgReport CBUG-INT-WARN \
                "Locating sc_object address with '$arg' failed: $addr"]
    }
    if {$addr=="(void *) 0x0"} {
        return -code error [synUtils::ucliMsgReport CBUG-SCOBJ-1 $path]
    } elseif {[regexp {^[0-9]+$} $addr all]} {
        # CBug may not know return type of func, so we get
        # integer. Let's hope this also works for mode64
        return $addr
    } elseif {[regexp {^\(void \*\) (0x[0-9a-fA-F]+)$} $addr all hex]} {
        return $hex
    } else {
        return -code error [synUtils::ucliMsgReport CBUG-INT-ERR \
                "Locating sc_object address with '$arg' failed: $addr"]
    }
}


#
# Return 1 if CBug is enabled at all
#
proc cbug::enabled {} {
    return 1
}

#
# Called once when UCLI initializes
#
proc cbug::init {} {
    if { [cbug::enabled] } {
        # register::preCommandAdd synopsys::watch cbug::attach_on_bp
        cbug::config attach auto
    } else {
        set msg "Debugging of C/C++/SystemC (CBug) is not enabled. Please talk\n"
        append msg "to your Synopsys support or sales person how to enable it.\n"
        cbug::cbug -disable $msg
    }
}

#
#
#

#
# cbug::registerCmds
#
#  Register pre and post commands for CBug.
#  Do this only once for the lifetime of the tcl shell.
#  You can call this function as often as you want, only the first call
#  will have an effect; later calls are silently ignored.
#
proc cbug::registerCmds { args } {
    variable cmds_registered

    if { $cmds_registered } { return }

    if {! $ucliCore::nativeUcliMode} {
        register::preCommandAdd synopsys::step     { ucliCore::cbugMode_ last_run_command step }
        register::preCommandAdd synopsys::next     { ucliCore::cbugMode_ last_run_command next }
        register::preCommandAdd synopsys::continue { ucliCore::cbugMode_ last_run_command run }
        register::preCommandAdd synopsys::run      { ucliCore::cbugMode_ last_run_command run }
        #    register::preCommandAdd synopsys::finish  { ucliCore::stop_cbug_ finish }
        register::preCommandAdd synopsys::start    {
            ucliCore::stop_cbug_ async
        }
        register::preCommandAdd synopsys::restart  {
            set cbug::auto_start_on_restart [ucliCore::cbugActive];
            ucliCore::stop_cbug_ async
        }
        register::preCommandAdd synopsys::save     { cbug::save_cb_ }
        register::preCommandAdd synopsys::restore  { cbug::restore_cb_ }
    }
    set cmds_registered 1
}

#
# cbug::lookup_src
#
# Return {filename line} for a SystemC object such as a
# SystemC process. Call with absolute path to object, e.g. "top.m1.p1"
#
proc cbug::lookup_src { args } {

    if { [llength $args] != 1 } {
        ;# Wrong number of args
        return -code error [synUtils::ucliMsgReport UCLI-052 "cbug::lookup_src" [llength $args] 1]
    }

    cbug -auto
    if {! [ucliCore::cbugActive] } {
        ;#CBug not running
        return -code error [synUtils::ucliMsgReport UCLI-053 ]
    }
    if { [catch {synUtils::sendTool2 -cbug _icl_showWhere $args {} {} {}} result ] } {
        # if source code was compile without -g, then print error message
        # to screen and return without-g.txt instead
        # puts "### result = $result"
        if { [ regexp -nocase {without compiler flag -g} $result] } {
            synUtils::ucliMsgReportWarn UCLI-102 $args

            set loc ""
            catch { append loc $::env(VCS_HOME) }
            append loc "/etc/cbug/without-g.txt 1"
            return $loc
        } else {
            set parent ""
            regsub {(.*)\.[^.]*} $args {\1} parent
            if { [string equal $parent {}] } {
                return [ error $result "" error ]
            }
            # puts "### parent = [show $parent]"
            set offspring [show -signals -ports $parent]
            regsub {.*\.([^.]*)} $args {\1} child
            # puts "### offspring = $offspring"
            # puts "### child = $child"
            # puts "### lsearch -exact $offspring $child = [lsearch -exact $offspring $child]"
            if { [lsearch -exact $offspring $child] == -1 } {
                # puts "### child not in offspring"
                return [ error $result "" error ]
            }
            if { [ catch {synUtils::sendTool2 -cbug _icl_showWhere $parent {} {} {}} result2 ] } {
                # puts "### still no success"
                return [ error $result "" error ]
            } else {
                synUtils::ucliMsgReportWarn CBUG-LOOKUP-2 $args $parent
                set result $result2
            }
        }
    }
    return $result
}

#
# cbug::raw_sigint_mode
# Switches raw sigint handling on or off. For raw_sigint_mode != 0
# control-C always stops at the current C location, and never falls
# through to HDL. This behavior is normally unwanted for optimized
# functions. However, there might be rare cases where the raw behavior
# is needed when there's an infinite loop in optimized C code.
#
proc cbug::raw_sigint_mode { args } {

    if { [llength $args] < 1 } {
        set arg 1
    } else {
        set arg [lindex $args 0]
    }
    cbug::pconfig_add -exec cbugMode_raw_sigint_mode \
            "ucliCore::cbugMode_ raw_sigint_mode $arg"
}

#
# cbug::add_sc_source_info
#
# Add source file/line info about SystemC objects to the VPD file:
# 1)  Check for all dumped SystemC scopes that have no file/line
#     information attached to them: _icl_dumpGetSyscScopes
# 2) inquire this information from CBug: _icl_showWhere
# 3) add the information to VPD: _icl_dumpSyscAddFileInfo
#

proc cbug::add_sc_source_info  { {silent 0} } {

    if {! [ucliCore::cbugActive] } {
        cbug -auto
    }

    if {! [ucliCore::cbugActive] } {
        ;# CBug not running
        return -code error [synUtils::ucliMsgReport UCLI-053 ]
    }
    set t_start [clock seconds]

    if { [catch {synUtils::sendTool2 -tool _icl_dumpGetSyscScopes} result ] } {
        return [ error "_icl_dumpGetSyscScopes failed" "" error ]
    }
    set num [expr [llength $result] / 2]
    if { [string length $result] < 1 } { return ""}

    catch {synUtils::sendTool2 -cbug _icl_showWhere -dumpall $result {} {}} result
    if { [string length $result] < 1 } { return ""}

    catch {synUtils::sendTool2 -tool _icl_dumpSyscAddFileInfo $result {}} result

    set t_diff [expr [clock seconds] - $t_start]
    if { ! [info exists ::env(QADEBUG)]} {
        return "CBug stored source file/line information for $num SystemC objects in VPD file ($t_diff second(s))"
    } else {
        return "CBug stored source file/line information for $num SystemC objects in VPD file (several second(s))"
    }
}

#
# Automatically add source file/line info to SystemC objects
#
proc cbug::auto_add_sc_source_info  {} {

    if {! [ucliCore::cbugActive] } { return }
    set m $cbug::mode(add_sc_source_info)
    if {$m=="explicit"} { return }
    if {$m=="auto" && [ucliGUI::guiActive]} { return }

    # Do it!
    # Print information if the command takes up >2 seconds and this
    # may come as a surprise because we are in GUI mode.
    # If UCLI non-GUI mode, then we assume this is batch mode and
    # any extra output is just disturbing. If GUI && auto mode, then
    # we will never reach this place here, so only GUI && always
    # should get to this point
    set verbose [ucliGUI::guiActive]

    set t_start [clock seconds]
    set cbug::_add_sc_source_info_notified 0
    if {$verbose} {set notify_id [after 1800 cbug::_add_sc_source_info_notify]}
    set msg [cbug::add_sc_source_info]  ;# this is the real call
    if {$verbose} {after cancel $notify_id}
    set t_diff [expr [clock seconds] - $t_start]
    if {$cbug::_add_sc_source_info_notified} {
        puts $msg
    }
}

proc cbug::_regr_mode {} {
    if { [info exists env(VCS_RUNNING_REGRESSION)] } { return 1 }
    if { [info exists env(SCSIM_RUNNING_REGRESSION)] } { return 1 }
    if { [info exists env(VCS_RUNNING_BENCHMARK)] } { return 1 }
    return 0
}



# Helper function for cbug::add_sc_source_info
namespace eval cbug {
    variable _add_sc_source_info_notified 0
    variable _attach_slow_notified 0
}

proc cbug::_add_sc_source_info_notify {} {
    if { ! [info exists ::env(QADEBUG)]} {
        puts "Information: *** CBug is collecting source file/line info for SystemC modules. This may take some  ***"
        puts "Information: *** time. You can disable the feature with 'cbug::config add_sc_source_info explicit'.***"
        set cbug::_add_sc_source_info_notified 1
    }
}

proc cbug::_attach_slow_notify {} {
    synUtils::ucliMsgReportWarn CBUG_ATTACH_MODE
    set cbug::_attach_slow_notified 1
}


#
# cbug::add_PLI_info
#
# Collect information about DPI, PLI, VHPI, etc. We need this for cross-stepping.
#
proc cbug::add_PLI_info {} {

    if {! [ucliCore::cbugActive] } {
        return -code error [synUtils::ucliMsgReport UCLI-053 ]
    }
    set t_start [clock seconds]
    set cbug::_add_PLIinfo_notified 0
    set notify_id [after 1500 cbug::_add_PLIinfo_notify]

    if {[catch {synUtils::sendTool -cbug _icl_valueGet cbug_init_vhpi "" "" "" "" "0" "0"} err]} {
        puts "Error: collecting PLI info for CBug failed: $err"
    }

    after cancel $notify_id
    set t_end [clock seconds]
    set t_diff [expr $t_end - $t_start]
    if {$cbug::_add_PLIinfo_notified} {
        puts "Information: CBug collected information for DPI, PLI, VHPI, etc in $t_diff second(s)"
    }
}

# Helper function for cbug::add_PLI_info
namespace eval cbug {
    variable _add_PLIinfo_notified 0
}
proc cbug::_add_PLIinfo_notify {} {
    puts "Information: *** CBug is collecting information about DPI, PLI, VHPI, etc. This may take a while. ***"
    set cbug::_add_PLIinfo_notified 1
}


#
# cbug::tool_has_started is called by UCLI master whenever a tool
# is started or connected.
# - In case of UVM_ML is present but the quasi-static phase was not run yet:
#   advance time by 'run 0' such that SV initial statements of the UVM_ML 
#   code get executed and call SystemC CTORs. For Verdi and DVE, we need
#   the SystemC hierarchy to be elaborated before the first UCLI prompt
#   appears. This is still necessary even if CBug is not attached.
#   Don't do this if uvmml_qstatic is enabled. 
# - Check if this is a pure SystemC simulation and, if yes,
#   configure master layer accordingly
#
proc cbug::tool_has_started {} {

    catch {
        if {([cbug::get_systemc_version] > 0) && $cbug::mode(uvmml_qstatic)==0} {
            set x [synopsys::call +cbug dlsym_read_int=snps_uvm_ml_phase]
            # 0=no UVM_ML, 1=UVM_ML present, 2=present+qstatic done
            if {$x==1} {
                puts "Advancing time with 'run 0' because UVM_ML is present but the quasi-static phase was not run yet"
                puts "Disable with 'cbug::config uvmml_qstatic on' and restart"
                puts [run 0]
            }
        }
    }

    cbug::cbug -tool_start
    catch { synEnv::unsetValue hasFataled }

    if {! [ucliCore::cbugActive] } {
        # DVE and other applications might be sensitive to errorInfo,
        # therefore make sure a failure leaves no trace
        if { [info exist ::errorInfo] } {
            set old_errorInfo $::errorInfo
        } else {
            set old_errorInfo ""
        }
        set old_errorCode $::errorCode
        catch { cbug::pconfig_restore }
        set ::errorInfo $old_errorInfo
        set ::errorCode $old_errorCode
    }

    # in case of pure SC:
    # * disable some commands in tool state
    # * handle case when stopped outside of C domain
    cbug::check_puresc
    if {[cbug::is_puresc]} {
        puts "Information: Simulation contains only SystemC but no HDL modules"
        cbug::_puresc_stopped_outside_cbug_domain
        synEnv::activeIsCurrent
        catch { ucliCore::refreshSourceLocation }
    }
}

#
# cbug::cbug_has_started
#
# This proc is called once when gdb has already attached.
# Put here activity to be done once during CBug startup.
#
proc cbug::cbug_has_started {} {
    if {$ucliCore::cbug_active} {
        cbug::copy_pathmap_to_gdb
    }

    if {$ucliCore::cbug_active && ![info exists ::env(CBUG_NO_AUTO_LOOKUP)]} {
        cbug::auto_add_sc_source_info
    }

    if {$ucliCore::cbug_active} {
        cbug::set_max_array_elements
    }

    if {! [info exists ::env(VCS_RUNNING_REGRESSION)] } {
        if {[synopsys::get cbug_simprofile_active()] == "1"} {
            puts [synUtils::ucliMsgReport CBUG-PROFILE-1]
        }
    }

    if {! [info exists ::env(VCS_RUNNING_REGRESSION)] } {
        if {[synopsys::get cbug_fgp_active()] == "1"} {
            puts [synUtils::ucliMsgReport CBUG-FGP-1]
        }
    }
}


#
# When SystemC is part of the simulator, here the check is made
# which version it is. When '0', SystemC is not part of the simulator
#
# cbug::check_systemc_version  --> find out and cache result
# cbug::get_systemc_version    --> return cached result (0, 201, 210, 220, ...)
#
proc cbug::get_systemc_version {} {
    cbug::check_systemc_version
    return $cbug::systemc_version
}

proc cbug::setSystemCVersionChecked {} {
    variable systemc_version_checked
    set systemc_version_checked 1
}

proc cbug::check_systemc_version {} {
    variable systemc_version
    variable systemc_version_checked

    if { $systemc_version_checked == 0 } {
        set systemc_version 0
        # DVE and other applications might be sensitive to errorInfo,
        # therefore make sure a failure leaves no trace
        set old_errorInfo $::errorInfo
        set old_errorCode $::errorCode
        catch {
            set x [synopsys::call +cbug dlsym_read_int=snps_systemc_version]
            set systemc_version $x
        }
        set ::errorInfo $old_errorInfo
        set ::errorCode $old_errorCode
        set systemc_version_checked 1
    }
}


#
# Is this is pure SystemC simulation = a simulation that contains
# only SystemC but no HDL files at all?
#
# cbug::check_puresc   --> find out and cache result
# cbug::is_puresc      --> return cached result (0 or 1)
#
proc cbug::is_puresc {} {
    # cached during start/attach of simulation
    return $cbug::puresc
}

proc cbug::check_puresc {} {
    variable puresc
    set puresc 0

    set l_errorInfo $::errorInfo
    set l_errorCode $::errorCode

    catch {
        set x [synopsys::call +cbug dlsym_read_int=sysc_only]
        if { $x=="1" } {
            set puresc 1
            cbug::enable_hdl_in_c 1
        }
    }
    set ::errorInfo $l_errorInfo
    set ::errorCode $l_errorCode
}

#
# Return 1 if SystemC is present and the new SC/HDL sync loop is used.
# Return 0 in all other cases.
#
proc cbug::is_sc_new_sync {} {
    if { ![cbug::get_systemc_version] } { return 0 }
    set x [synopsys::call +cbug dlsym_read_int=sysc_new_sync]
    if { $x!="0" } { return 1 }
    return 0
}

#
# In case of pure SC, there is a
# dummy Vlog module in which we stop in certain cases. This
# module is supposed to be hidden, therefore change the
# active* variables to point to a helper file instead.
#
# cbug::icl_response_cb
#     --> Callback which is called after an
#         ICL response from the tool or cbug is received
# cbug::_puresc_stopped_outside_cbug_domain
#     --> correct the active* variables
#
proc cbug::icl_response_cb {} {
    if {[cbug::is_puresc]} {
        if { [synEnv::getValue activeDomain] != "CBug" } {
            cbug::_puresc_stopped_outside_cbug_domain
        }
    }
}

proc cbug::_puresc_stopped_outside_cbug_domain {} {
    synEnv::setValue activeDomain "CBug"
    synEnv::setValue activeFile "$::env(VCS_HOME)/etc/cbug/sc_kernel_between_processes.txt"
    synEnv::setValue activeLine 1
    synEnv::setValue activeThread {}
    synEnv::setValue activeFrame {}
}


#
# HDL-in-C alias cbugtool :
# cbug::enable_hdl_in_c  0|1     --> enable/disable
# cbug::hdl_in_c_enabled         --> return 1 if enabled (default),
#                                           0 if disabled
#
proc cbug::enable_hdl_in_c { status } {
    if { $status } {
        set cbug::hdl_in_c_flag 1
    } else {
        set cbug::hdl_in_c_flag 0
    }
}

proc cbug::hdl_in_c_enabled {} {
    return $cbug::hdl_in_c_flag
}


#
# This is an internal command of cbug::gdb
# Create error message for redundant commands
#
proc cbug::_gdb_err { gdb_cmd ucli_cmd } {
    ;#GDB command not allowed
    return -code error [synUtils::ucliMsgReport UCLI-054 $gdb_cmd $ucli_cmd ]
}

#
# cbug::gdb
#
# Send a command directly to gdb, return unfiltered response
#
proc cbug::gdb { args } {

    if { [llength $args] < 1 } {
        return -code error [synUtils::ucliMsgReport UCLI-055 ]
    }

    # check if command is probably harmless (level 0), potentially
    # dangerous (level 1) or deadly (level 2)
    set level 1
    switch -regexp -- "[lindex $args 0] [lindex $args 1]" {
        ^attach -
        ^command -
        ^core\-file -
        ^detach -
        ^disconnect -
        ^echo -
        ^edit -
        ^exec\-file -
        ^file -
        ^kill -
        ^load -
        ^make  -
        ^quit -
        ^run -
        ^start -
        ^target -
        ^tty -
        ^watch { set level 2}

        ^add.*symbol -
        ^apply -
        ^bt -
        ^apropos -
        ^compare\-sections -
        ^complete -
        ^dir -
        ^directory -
        ^disas -
        ^disassemble -
        ^document -
        ^dump -
        ^enable\ mem -
        ^flushregs -
        ^forward\-search -
        ^generate\-core\-file -
        ^help -
        ^info -
        ^list -
        ^p\  -
        ^p\/ -
        ^print -
        ^path -
        ^ptype -
        ^pwd -
        ^reverse\-search -
        ^search -
        ^sharedlibrary -
        ^show -
        ^thread -
        ^whatis -
        ^where -
        ^x { set level 0 }

        default { set level 1 }
    }

    if { [info exists ::env(CBUG_ENABLE_ALL_GDBCMD)] } {
        set limit 1
    } else {
        set limit 0
    }

    if {$level > $limit} {
        switch -regexp -- "[lindex $args 0] [lindex $args 1]" {
            ^b\    -
            ^break { return [cbug::_gdb_err break stop] }
            {^set var} { return [cbug::_gdb_err "set var" "force -deposit"] }
            ^n\    -
            ^next { return [cbug::_gdb_err next next] }
            ^s\    -
            ^step { return [cbug::_gdb_err step step] }
            ^c\    -
            ^cont { return [cbug::_gdb_err continue {synopsys::continue or run}] }
        }

        return -code error [synUtils::ucliMsgReport UCLI-155 "$args" ]
    }

    # OK to use it, now do it
    cbug -auto
    if {! [ucliCore::cbugActive] } {
        return -code error [synUtils::ucliMsgReport UCLI-053 ]
    }
    if { [catch {synUtils::sendTool2 -cbug _icl_directCmd $args} result ] } {
        return [ error $result "" error ]
    }
    return $result
}

proc cbug::tbgui_cb { on arglist } {

    cbug -enable
}

#
# Refuse to let a synopsys::save|restore happen when CBug is attached
#
proc cbug::save_cb_ { args } {
    if { ![ucliCore::cbugActive]} { return }
    if { $cbug::save_restore_warning_printed == 0 } {
        set cbug::save_restore_warning_printed 1
        return -code error [synUtils::ucliMsgReport UCLI-105 ]
    }
    return -code error [synUtils::ucliMsgReport UCLI-056 "synopsys::save" ]
}

proc cbug::restore_cb_ { args } {
    if { ![ucliCore::cbugActive]} { return }
    if { $cbug::save_restore_warning_printed == 0 } {
        set cbug::save_restore_warning_printed 1
        return -code error [synUtils::ucliMsgReport UCLI-105 ]
    }
    return -code error [synUtils::ucliMsgReport UCLI-056 "synopsys::restore" ]
}

#
# Check SystemC specific restrictions for synopsys::save
#
proc cbug::save_sc_cb_ { args } {
    ;#puts "Came to save_sc_cb_"
    if { ! [cbug::get_systemc_version] } {
        # no systemc ==> no restriction
        return
    }
    set x [synopsys::call +cbug dlsym_read_int=sysc_new_sync]
    if { $x!=2 } {
        return -code error [synUtils::ucliMsgReport UCLI-150 ]
    }

    set x [synopsys::call +cbug dlsym_read_int=sysc_init_done]
    if { $x!=1 } {
        return -code error [synUtils::ucliMsgReport UCLI-153 ]
    }

    set x [synopsys::call +cbug dlsym_read_int=bf_use_pthreads]
    if { $x!=0 } {
        return -code error [synUtils::ucliMsgReport UCLI-160 ]
    }

    if { $ucliCore::state=="cbug" || $ucliCore::state=="cbugtool" } {
        return -code error [synUtils::ucliMsgReport UCLI-152 ]
    }
}


#
# cbug::get_external_functions
#
# Send a command to CBug to list the external functions
#
proc cbug::get_external_functions { args } {

    cbug -auto
    if {! [ucliCore::cbugActive] } {
        return -code error [synUtils::ucliMsgReport UCLI-053 ]
    }

    if { [catch {synUtils::sendTool2 -cbug _icl_getExternalFunctions} result ] } {
        return [ error $result "" error ]
    }
    return $result
}

#
# cbug::getPID_GDB
#   return PID if GDB process controlled by CBug
#   return -1 if CBug not attached or other error
#
proc cbug::getPID_GDB {} {
    if {! [ucliCore::cbugActive] } {return -1}
    if { [catch {synUtils::sendTool2 -cbug _icl_mode gdb_pid {}} pid ] } {
        return -1
    }
    return $pid
}

#
# FIXME: map ucliCore::cbugMode properly to cbug::config
#

#
# GDB has a path of directories where to search for source files.
# Add 'dir' to the front of the source path.
#
proc cbug::_add_to_gdb_src_dirs {dir} {
    if {[file isdirectory $dir]} {
        catch { gdb dir $dir }
    }
}

#
# GDB has a path of directories where to search for source files.
# Set the source path to 'path_list'. '$cdir:$cwd' are added if missing.
#
proc cbug::_set_to_gdb_src_dirs {path_list} {
    # Create the string comma-separated path list
    set path_list_txt ""
    foreach elem $path_list {
        append path_list_txt "$elem:"
    }
    # Remove final ':'
    set path_list_txt [string range $path_list_txt 0 [expr [string length $path_list_txt] - 2]]
    # Set the search path directories to gdb
    if { [catch {synUtils::sendTool2 -cbug _icl_directCmd "set directories $path_list_txt"} result ] } {
        return [ error $result "" error ]
    }
    return $result
}

#
# Get the location of file filename with full path
# as located in gdb directories.
# Warning : Do not use it directly: use cbug::_get_stop_id_file_full_path instead.
#
proc cbug::_get_file_line_full_path {filename line} {
    catch { gdb list $filename:$line }
    set info_source_out [gdb info source]
    set lines [split $info_source_out \n]
    set located_in_line [lindex $lines 2]
    # Make sure located_in_line starts with "Located in " string
    if { [string match "Located in *" $located_in_line] } {
        set located_in_path [string range $located_in_line 11 end]
        if { [file exists $located_in_path] == 1 } {
            return $located_in_path
        } else {
            return [ error "Location of file $filename is incorrect: $located_in_path" "" error ]
        }
    } else {
        return [ error "Could not find location of file $filename" "" error ]
    }
}

#
# Get the full path of a file where a stop is set from its stop id
# This command gets the stop characteristics (file and line), and
# returns the full path to the file where the breakpoint is set.
# To be used only on a "stop -file ... -line ..." type breakpoint.
#
proc cbug::_get_stop_id_file_full_path {stop_id} {
    if { [catch {stop -show $stop_id} stop_show_res] } {
        return [ error $stop_show_res "" error ]
    } else {
        set stop_show_list [split $stop_show_res " "]
        if { [lindex $stop_show_list 1] == "-line" && [lindex $stop_show_list 3] == "-file" } {
            return [cbug::_get_file_line_full_path [lindex $stop_show_list 4] [lindex $stop_show_list 2]]
        } else {
            return [error "Stop id should be a file/line breakpoint" "" error]
        }
    }
}

#
# Extract pathmap info from VCS/DVE
# and copy all target directories to GDB internal search list.
# Call this routine once directly after CBug has attached gdb.
#
# Limitations:
# * The mapping of src file names will thus become very similar
#   between DVE and CBug, however, not fully identical.
# * The routine relies on DVE 'gui_pathmap' command and will work
#   only in GUI mode. Calling in UCLI mode is safe but has no effect.
# * The routine only add to the GDB DIR; it never removes anything.
#   That means changes to the pathmap done at DVE runtime by means of
#   gui_pathmap -remove are not pushed to GDB.
#
proc cbug::copy_pathmap_to_gdb {} {
    catch {
        set paths [split [gui_pathmap -show] \n]
        foreach line $paths {
            # example: (1) /u/joe/ABC -> /u/joe/DEF
            if {[regexp {\([0-9]+\) (.*) \-> (.*)} $line dummy1 dir1 dir]} {
                cbug::_add_to_gdb_src_dirs $dir

                # example: (2) /u/joe/XYZ
            } elseif {[regexp {(\([0-9]+\)) (.*)} $line dummy1 dummy2 dir]} {
                cbug::_add_to_gdb_src_dirs $dir

                # skip all other lines
            }
        }
    }
}

proc cbug::invokeElabcom {} {
    if { ![cbug::get_systemc_version] } { return }
    set args [format "%s.daidir/default.ridb" [ucliCore::getToolFullPath]]
    set regenerate 1
    if { [file exists $args] && ([file mtime $args] > [file mtime [ucliCore::getToolFullPath]]) } {
        set cmd [format "%s/%s/bin/elabcom" $::env(VCS_HOME) [synUtils::getArch]]
        if { [catch { exec $cmd -ridb $args -dumpRIDBFingerprint $args.fingerprint } fp1 err] } {
            ;# report error
        } else {
            set f1 [open $args.fingerprint r]
            set fp1 [read $f1]
            close $f1
            set fp2 [call +cbug dlsym_call=vcs_cbug_getFingerPrint]
            if { $fp1 == $fp2 } { set regenerate 0 }
        }
    }
    if { $regenerate == 0 } { return }
    ridbDump $args
    set elabcomPath [format "%s.daidir/.elabcomCmd" [ucliCore::getToolFullPath]]
    if { [catch { exec $elabcomPath } err] } {
        ;# report error
    }
}
