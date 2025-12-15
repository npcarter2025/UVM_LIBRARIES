;# *************************************************************
;# load Ucli package and initialize Ucli/Dve interface.
;# *************************************************************

set errorInfo ""

;# Revert ::proc so that the proc created later no longer through SPW
::tcl::spw::rename ::proc ::tcl::spw::newproc
::tcl::spw::rename ::tcl::spw::proc    ::proc

if { [info commands define_proc_attributes] != "" } {
    ;# This command is used in SPW to update proc attribute,
    ;# for example, hide a proc.
    ;# Calling it on a proc not being created through SPW will cause error
    rename define_proc_attributes _spw_define_proc_attributes
    proc define_proc_attributes {args} {
        if { [llength $args] && [lindex $args 0] == "__tmp__aliases__" } {
            ;# workaround of internal error in CLE flow:
            ;# do not return error for hiding this internal tmp proc
            ;# created by ::proc which is no longer through SPW
            return
        }
        return [eval _spw_define_proc_attributes $args]
    }
}

;# *************************************************************
;# The unknown command is defined in init.tcl.
;# The unknown command handles command abbreviations.
;# Command abbreviations  will not work unless tcl_interactive == 1.
;# Note-tclsh typically defines tcl_interactive.
;#
;# cci sets tcl_interactive flag to read_only.
;# This flag should be removed in noGuiMain.cxx
;# *************************************************************

if { [info exists tcl_interactive ] } {
    set tcl_interactive 1
}

;# *************************************************************
;# Execute the init.tcl script.
;# *************************************************************
set upt_vcs_home ""
if {[info exists ::env(VCS_HOME)]} {
    set upt_vcs_home $::env(VCS_HOME)
}

if {![ file isfile $upt_vcs_home/etc/auxx/tcllib/lib/tcl$tcl_version/init.tcl ]} {
    if {[info exists ::env(VCS_RUNNING_REGRESSION)] && \
                [ file isfile $upt_vcs_home/release-structure/vcs-mx/etc/auxx/tcllib/lib/tcl$tcl_version/init.tcl ]} { ;# Regression still has build path as VCS_HOME
        set upt_vcs_home $upt_vcs_home/release-structure/vcs-mx
    } else {
        puts "Warning: Cannot find init.tcl. Interactive simulation is unavailable."
        exit 1
    }
}

source $upt_vcs_home/etc/auxx/tcllib/lib/tcl$tcl_version/init.tcl

namespace eval dveMisc {
    variable result 0
}
;# *************************************************************
;# env variable used to load ucli package from different location.
;# *************************************************************

if {[ info exists ::env(DVELOADUCLITCLPATH) ]} {

    # The following is used for debug only

    lappend auto_path $::env(DVELOADUCLITCLPATH)
    puts "DVELOADUCLITCLPATH $auto_path"

} else {

    if {$upt_vcs_home != ""} {

        if {[ file isdir $upt_vcs_home/etc/ucli ]} {
            lappend auto_path $upt_vcs_home/etc/ucli

        } elseif {[ file isdir $upt_vcs_home/lib/ucli ]} {
            lappend auto_path $upt_vcs_home/lib/ucli
        }
        ;# platform is not real <arch>
        ;# it is set only for path of UCLI/mpexpr
        if { [info exists ucliPlatform] } { ;# passing from simv
            set platform $ucliPlatform
        } elseif { [info exist sh_arch] } {
            set platform $sh_arch
        } else {
            set platform ""
            if { [catch { set platform [exec vcs -platform] }] } {
                catch { set platform [exec vcs -platform -full64] }
            }
        }

        if { [ llength $platform ] > 0 } {

            ;# This code loads Matt's mpexpr tcl code for large numbers.

            set uclidir $upt_vcs_home/$platform/lib/ucli

            if {[ file isdir $uclidir ]} {
                lappend auto_path $uclidir
            } elseif {[file isdir $uclidir/mpexpr]} {
                lappend auto_path $uclidir/mpexpr
            }
        }
    }
}

;# *************************************************************
;# Load Ucli package.
;# *************************************************************
if {[ catch { package require ucli} result ]} {
    puts "Warning: Cannot load package ucli. Interactive simulation is unavailable"
    puts $::errorInfo
}

if {[ catch { package require ucliGUI} result ]} {
    puts "Warning: Cannot load package ucliGUI. Interactive simulation is unavailable"
}

;# *************************************************************
;# set arch in UCLI
;# *************************************************************
synUtils::getArch

;# *************************************************************
;# Automated testing for checkpoint feature.
;# *************************************************************
if {[info exists ::env(CHKPT_AUTO_REGR)]} {
    if {[info exists ::env(DVE_AUXX_GUI)]} {
        if {[ file isfile $::env(DVE_AUXX_GUI)/dve/chkpt_auto_regr.tcl ]} {
            source $::env(DVE_AUXX_GUI)/dve/chkpt_auto_regr.tcl
        } else {
            puts "Warning: Cannot find chkpt_auto_regr.tcl. Interactive rewind automated testing is unavailable."
        }
    } elseif {[info exists ::env(DVE)]} {
        if {[ file isfile $::env(DVE)/auxx/gui/dve/chkpt_auto_regr.tcl ]} {
            source $::env(DVE)/auxx/gui/dve/chkpt_auto_regr.tcl
        } else {
            puts "Warning: Cannot find chkpt_auto_regr.tcl. Interactive rewind automated testing is unavailable."
        }
    } else {
        if {[ file isfile $upt_vcs_home/etc/ucli2/chkpt_auto_regr.tcl ]} {
            source $upt_vcs_home/etc/ucli2/chkpt_auto_regr.tcl
        } else {
            puts "Warning: Cannot find chkpt_auto_regr.tcl. Interactive rewind automated testing is unavailable."
        }
    }
}
unset upt_vcs_home

;# *************************************************************
;# echo goes to gui history pane
;# *************************************************************
proc echo { args } {
    puts [join $args]
    return ""
}

;# *************************************************************
;# puts goes to gui history pane
;# *************************************************************
rename puts GUI_tcl_shell_puts
proc ucliCore::puts { args } {
    if { [ llength $args ] > 3 } { error "Invalid arguments" }

    set newline "\n"
    if { [string match "-nonewline" [lindex $args 0]] } {
        set newline ""
        set args [lreplace $args 0 0]
    }

    if { [ llength $args ] == 1 } {
        set chan stdout
        set string [ lindex $args 0]$newline
    } else {
        set chan [lindex $args 0]
        set string [lindex $args 1]$newline
    }
    ;#      flush channel, so nonewline prompt written to output.

    GUI_tcl_shell_puts -nonewline $chan $string
    flush $chan

    if {$chan == "stdout"} {
        writeHistoryLog $string
    }

    return ""
}
alias puts ucliCore::puts
;#
;# error routine used by -i script .

proc ucliGUI::onerror { rcode file lineno } {

    set status 0
    set result $dveMisc::result

    if { $rcode == 4 || $rcode == 3 } {
        set result "invoked \"[synopsys::do::ctos $rcode]\" outside of a loop"
    }
    set escript [config defaulterrorscript]

    if { "$escript" != "" } {
        ;#
        ;# evaluate the onerror script
        ;#
        set rcode [catch { namespace eval :: $escript } result]

        if { $rcode == 1 || $rcode == 3 || $rcode == 4 } {
            ;#
            ;# have an error in the onerror script
            ;#
            if { $rcode == 3 || $rcode == 4 } {
                set result "invoked \"[synopsys::do::ctos $rcode]\" outside of a loop"
            }
            puts "defaulterrorscript returned: $result"
            set status 1
        }

    } else {
        puts  "Error: script '$file' stopped at line $lineno"
        puts  $result
        set status 1
    }

    return $status
}

;#
;# failure routine used by -i script .

proc ucliGUI::onfail { rcode file lineno } {

    set status 0
    set result $dveMisc::result

    if { $rcode == 4 || $rcode == 3 } {
        set result "invoked \"[synopsys::do::ctos $rcode]\" outside of a loop"
    }
    set fscript [config defaultfailscript]

    if { "$fscript" != "" } {
        ;#
        ;# evaluate the onerror script
        ;#
        set rcode [catch { namespace eval :: $fscript } result]

        if { $rcode == 1 || $rcode == 3 || $rcode == 4 } {
            ;#
            ;# have an error in the onerror script
            ;#
            if { $rcode == 3 || $rcode == 4 } {
                set result "invoked \"[synopsys::do::ctos $rcode]\" outside of a loop"
            }
            puts "defaultfailscript returned: $result"
            set status 1
        }

    } else {
        puts  "Failure: script '$file' stopped at line $lineno"
        puts  $result
        set status 1
    }

    return $status
}

if {[string length [info commands help]]} {
    rename help dve_help
}
proc help {args} {
    return [eval synopsys::help $args]
}
if {[ catch { rename source GUIsource } ]} {
    puts "Warning: Cannot rename source"
}
proc source { args } {
    variable theResult

    if {0} {
        ;# NOTE: I tried to set the name for [info script] to use
        ;# but doing so exposes a CCI bug (which causes some regresion
        ;# tests to fail.)  - mchapman
        set prev_script_name [info script]      ;# remember previous name
        catch { info script [lindex $args 0] }  ;# set current script name
    }

    if {[catch {config::getEntry uclisourceretvalue} cfgSourceRet] == 1} {
        set cfgSourceRet "on"
    }
    if {[catch {config::getEntry tclinfoscript} cfgInfoScript] == 1} {
        set cfgInfoScript "off"
    }

    if { ([llength $args] > 1) || ([string first "/etc/auxx/tcllib/lib/tcl" $args] >= 0) } {
        ;# Call the orignal "source":
        ;# 1) Fix the TCL 8.5 issue in "clock format <t>":
        ;# It calls "source -encoding utf-8 .../clock.tcl"
        ;# which is not supported by "guiSource".
        ;# 2) for QCOM star 9001047103, "source .../msgcat/msgcat.tcl" crashed
        ;# The 'string first' check is for those 'internal' tcl files
        ;# which is better to use the orignal 'source' than 'guiSource'
        set rst [catch {uplevel 1 GUIsource $args} theResult]
    } elseif { $cfgSourceRet == "off" } {
        if { $cfgInfoScript == "on" } {
            set prev_script_name [info script]      ;# remember previous name
            catch { info script [lindex $args 0] }  ;# set current script name
        }
        ;# 'guiSource' (UCLI 'source') only supports "source <file>" here
        ;# In <file>, command abbreviation is supported.
        ;# For example, q => quit
        ;# The orignal "source" does not support command abbreviation
        set rst [catch {uplevel 1 guiSource $args} theResult]
        if { $cfgInfoScript == "on" } {
            catch { info script $prev_script_name } ;# restore previous name
        }
    } else {
        if { $cfgInfoScript == "on" } {
            set prev_script_name [info script]      ;# remember previous name
            catch { info script [lindex $args 0] }  ;# set current script name
        }
        ;# with 'config uclisourceretvalue on', UCLI 'source' should return
        ;# TCL_ERROR when the command in <file> returns TCL_ERROR
        ;# Passing an extra option "cfgreton" to handle this case
        set rst [catch {uplevel 1 guiSource $args cfgreton} theResult]
        if { $cfgInfoScript == "on" } {
            catch { info script $prev_script_name } ;# restore previous name
        }
    }
    if {0} {
        catch { info script $prev_script_name } ;# restore previous name
    }

    if {$cfgSourceRet != "off" && $rst == 1} {
        return -code error $theResult
    }

    ;#source cmd returns result of last cmd executed
    return $theResult
}
;# ****************************************
;# Fix Star 9000193432
;# HEK  10/3/2007
;#*****************************************

if {[info command setenv] == ""} {
    proc ::setenv {args} {
        global ::env
        set arglen [llength $args]
        if { $arglen == 0 } {
            puts "Required argument 'variable_name' was not found"
            puts "Required argument 'new_value' was not found"
            return -code error
        }
        for {set i 0} { $i < $arglen } {incr i} {
            set val [lindex $args $i]
            if { $val == "-help" } {
                puts "Usage: setenv    # Set the value of a system environment variable"
                puts "        variable_name          (Name of system variable to set)"
                puts "        new_value              (New value for the variable)"
                return
            }
        }
        if { $arglen == 1 } {
            puts "Required argument 'new_value' was not found"
            return -code error
        }
        if { $arglen > 2 } {
            puts "extra positional option or options '[lindex $args 2]'"
            return -code error
        }
        set arg0 [lindex $args 0]
        set arg1 [lindex $args 1]
        set ::env($arg0) $arg1
    }
}
if {[info command getenv] == ""} {
    proc ::getenv {args} {
        global ::env
        set arglen [llength $args]
        if { $arglen == 0 } {
            puts "Required argument 'variable_name' was not found"
            return -code error
        }
        for {set i 0} { $i < $arglen } {incr i} {
            set val [lindex $args $i]
            if { $val == "-help" } {
                puts "Usage: getenv    # Return the value of a system environment variable"
                puts "        variable_name          (Name of system variable to get)"
                return
            }
        }
        if { $arglen > 1 } {
            puts "extra positional option or options '[lindex $args 1]'"
            return -code error
        }
        set arg0 [lindex $args 0]
        return $::env($arg0)
    }
}
;# end Star 9000193432

;# ****************************************
;# Wrapper commands to allow ucli source
;# DVE session file
;# CLL  26/01/2008
;#*****************************************
proc set_group { args } {
}

array set __Add_xxxARGS {
    -db 1
    -in 0
    -out 0
    -inout 0
    -view 1
    -new 0
    -group 1
    -top 0
    -bottom 0
    -after 1
    -radix 1
    -style 1
    -height 1
    -color 1
    -yrange 1
    -yscaling 1
    -axis 1
    -markstyle 1
    -marksize 1
    -nodefault 0
    -divider 0
}
proc add_wave { args } {
    global __Add_xxxARGS
    if {[llength $args] == 1} {
        set args [lindex $args 0]
    }

    set arglen [llength $args]
    set signalName ""
    set notDivider true
    for { set i 0 } { $i < $arglen } { incr i } {
        set arg [lindex $args $i]
        if {[info exists __Add_xxxARGS($arg)]} {
            incr i $__Add_xxxARGS($arg)
            if {$arg == "-divider"} {
                set notDivider false
                break;
            }
        } else {
            set signalName $arg
        }
    }

    if {$notDivider && $signalName != ""} {
        puts "dump -add $signalName"
        if [catch { dump -add $signalName }] {
            puts "Error: cannot dump $signalName"
        }
    }
}

proc add_group { args } {
    add_wave $args
}
