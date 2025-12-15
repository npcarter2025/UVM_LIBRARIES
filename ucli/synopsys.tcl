# $Id: synopsys.tcl,v 1.1 2006/08/30 05:35:35 canyez Exp canyez $ $Author: canyez $ $DateTime$
#
#    Copyright (c) 2003 Synopsys...
#
#
#    File:    synopsys.tcl
#    Summary: Synopsys UCLI commands
#             common UCLI commands across all the VTG tools
#             Note: commands which modify simulation time must update
#             the ucliGUI::state variable.  See synopsys::start for the
#             basic procedure.
#
#    Author:  Leigh Brady

package require Tcl 8.3

set tcl_precision 17

package require ucliGUI
package require help
package require step
package require next
package require continue
package require finish
package require scope
package require dump
package require drivers
package require loads
package require watch
package require run
package require show
package require get
package require tblog
package require msglog
package require checkpoint
package require loaddl
package require change
package require force
package require release
package require find_forces
package require config
package require expr
package require call
package require alias
package require listing
package require do
package require stack
package require thread
package require memory
package require initreg
package require cbug
package require save
package require restore
package require ace
package require virtual
package require coverage
package require tcheck
package require xprop
package require report_violations
package require power
package require saif
package require lp_show
package require search
package require synXml
package require readstdout
package require assertion
package require report_timing
package require dumplist
package require constraints
package require stat

package provide synopsys 1.0

namespace eval synopsys {

    # package variables
    variable env                         ;# array containing tool information

    # debug variables
    variable sTrace     0

    ;#
    ;#  Initialize the 'synopsys::env' array with the core
    ;#   set of array elements supported by UCLI.
    ;#
    proc _initArray {} {
        variable env

        lappend elements activeFile activeLine activeScope
        lappend elements activeFrame activeThread
        lappend elements file line scope frame thread
        lappend elements time timePrecision
        lappend elements logFilename keyFilename inputFilename
        lappend elements vcdFilename vpdFilename fsdbFilename

        foreach i $elements {
            set env($i) ""
        }
    }

    variable regress 0
    if { [info exists ::env(VCS_RUNNING_REGRESSION)] ||
        [info exists ::env(SCSIM_RUNNING_REGRESSION)] } {
        set regress 1
    }

    _initArray   ;# set up env array with core values upon startup
    # this should be someplace else...
}


;#  Invoke CBug
proc synopsys::cbug { args } {
    if { [info exists ucliGUI::state] } {
        set old_state_gui $ucliGUI::state
    } else {
        set old_state_gui ""
    }
    set oldCbugActive [ucliCore::cbugActive]
    set code [catch { eval cbug::cbug $args } result]
    if {$old_state_gui != [synEnv::getValue state]} {
        set ucliGUI::state [synEnv::getValue state]
    }
    if { !$oldCbugActive && [ucliCore::cbugActive] } {
        # CBug got attached; now restore BPs
        watch::reattach_cbug_breakpoints
    }
    return -code $code $result
}

;# set verbosity level:
;#  0=silent, 10=most verbose
proc synopsys::verbose { value } {
    ucliCore::_setTraceDebug $value
    ucliCore::_traceICL $value
}


;#
;#  Environment array
;#
proc synopsys::env { args } {
    variable env
    variable regress

    set arglen [llength $args]

    # accepts zero or one argument
    if { $arglen > 1 } {
        ;# wrong number of args
        return -code error [synUtils::ucliMsgReport UCLI-052 senv $arglen "zero or one"]
    }

    # check for env -help
    if { [synUtils::matches "-help" $args] } {
        return [help synopsys::env]
    }

    if { $arglen == 1 } {
        if { $args == "time" } {
            set cTime $env(time)
            return [watch::appendTimeUnit $cTime]
        }
        if { [string compare -length 6 "active" $args] == 0 } {
            synEnv::updateEnvArray
        }

        if { [info exists env($args)] } {
            return $env($args)
        }

        ;# error - unknown environment value
        set options [join [lsort [array names env]] ", "]
        return -code error [synUtils::ucliMsgReport UCLI-109 "$args" $options]
    }
    synEnv::updateEnvArray

    ;#
    ;# Note: when running regression tests, mask values which
    ;# change from run to run (like pid).
    ;#

    ;# no arguments given -- list array name/value pairs
    foreach name [lsort [array names env]] {
        if { $regress && $name == "pid" } {
            set value "NNN"
        } else {
            set value $env($name)
        }
        append stuff "$name: $value\n"
    }
    return [string trim $stuff]
}


;#  Invoke the tool
proc synopsys::start { args } {
    if {$ucliCore::nativeUcliMode == 1 } {
        return -code error [synUtils::ucliMsgReport UCLI-119]
        #puts "Can not start the tool externaly in Native UCLI Mode, came with Args $args"
        #exit 1
    }
    if [synUtils::matches "-help" $args] {
        return [help synopsys::start]
    }
    set isRestart 0
    lappend args -ucli2Proc
    ;# note: the DVE GUI traces the ucliGUI::state variable.
    ;# tell GUI we're in a running state
    set ucliGUI::state running
    register::preExists "synopsys::start" [list $args]
    set code [catch { ucliCore::start $args $isRestart } result]
    register::postExists "synopsys::start" [list $args]
    ;# tell GUI we're in a stopped or terminated state
    set ucliGUI::state [synEnv::getValue state]
    return -code $code $result
}

;#  Connect to a running tool
proc synopsys::connect { args } {
    set ucliGUI::state running
    set code [catch { ucliCore::connect $args } result]
    set ucliGUI::state [synEnv::getValue state]
    return -code $code $result
}

;#  Re-start the tool
proc synopsys::restart { args } {
    # Check whether the command is even valid to run at this stage.
    set validState [ synUtils::validateCmdToRun "restart" ]
    if {$validState != "OK" } {
        return -code error $validState
    }

    set arglist_length [ llength $args ]
    if { $arglist_length == 1 && [synUtils::matches "-help" $args] } {
        return [help synopsys::restart]
    } elseif { $arglist_length != 0 } {
        ;#Wrong number of args
        return -code error [synUtils::ucliMsgReport UCLI-112 restart "at most one argument" restart]
    }
    if {$ucliCore::nativeUcliMode == 0 && ![synUtils::isSVInitDebugEnabled]} {
        if { [lsearch $args -ucli2Proc] == -1 } {
            lappend args -ucli2Proc
        }
    }
    synEnv::updateEnvArray
    set ucliGUI::state running
    register::preExists "synopsys::restart" [list $args]
    set code [catch { ucliCore::restart } result]
    register::postExists "synopsys::restart" [list $args]
    set ucliGUI::state [synEnv::getValue state]
    return -code $code $result
}

;#
;#  Stub implementation for 'synopsys::stop'
;#   Calls 'synopsys::watch' for now;
;#   The 'synopsys::watch' command will be depricated
;#
proc synopsys::stop { args } {
    return [ eval synopsys::watch $args ]
}

proc synopsys::start_verdi { args } {
    if { [info commands ucliLaunchVerdi] == ""} {
        return -code error [synUtils::ucliMsgReport UCLI-168 start_verdi]
    } else {
        set arglist_length [ llength $args ]
        if { $arglist_length == 1 && [synUtils::matches "-help" $args] } {
            return [help synopsys::start_verdi]
        }
        if { $arglist_length > 3 } {
            ;#Wrong number of args
            return -code error [synUtils::ucliMsgReport UCLI-112 start_verdi "at most 3 arguments" start_verdi]
        }
        set verdi_arg ""
        set opt ""
        for {set i 0} {$i < $arglist_length} {incr i} {
            set arg [lindex $args $i]
            switch -glob -- $arg {
                -sx -
                -ultra { set opt $arg }
                -v* {
                    if { [synUtils::matches "-verdi_opts" $arg] } {
                        if { [incr i] < $arglist_length } {
                            set verdi_arg [lindex $args $i]
                        }
                    } else {
                        return -code error [synUtils::ucliMsgReport UCLI-003 $arg start_verdi]
                    }
                }
                default {
                    return -code error [synUtils::ucliMsgReport UCLI-003 $arg start_verdi]
                }
            }
        }
        if { [catch {uplevel 1 ucliLaunchVerdi $verdi_arg $opt} rst] } {
            return -code error $rst
        } else {
            return $rst
        }
    }
}

proc synopsys::detach_sim { args } {
    if { [info commands ucliDetachVerdi] == ""} {
        return -code error [synUtils::ucliMsgReport UCLI-168 detach_sim]
    } else {
        set arglist_length [ llength $args ]
        if { $arglist_length == 1 && [synUtils::matches "-help" $args] } {
            return [help synopsys::detach_sim]
        }
        if { $arglist_length > 2 } {
            ;#Wrong number of args
            return -code error [synUtils::ucliMsgReport UCLI-112 detach_sim "at most 2 arguments" detach_sim]
        }
        for {set i 0} {$i < $arglist_length} {incr i} {
            set arg [lindex $args $i]
            if { [synUtils::matches "-run" $arg] } {
                runAfterDetachVerdi 1
            } elseif { [synUtils::matches "-abort_script" $arg] } {
                abortScriptAfterDetachVerdi 1
            } else {
                return -code error [synUtils::ucliMsgReport UCLI-003 $arg detach_sim]
            }
        }
        catch {eval $ucliCore::detach_resume_config_cmd}
        if { [catch {uplevel 1 ucliDetachVerdi} rst] } {
            return -code error $rst
        } else {
            return $rst
        }
    }
}

proc synopsys::dtl_load { args } {
    set arglist_length [ llength $args ]
    if { $arglist_length == 1 && [synUtils::matches "-help" $args] } {
        return [help synopsys::dtl_load]
    }
    catch { synopsys::scope -active }
    return [uplevel 1 synopsys::call {\$dtl_load}]
}
