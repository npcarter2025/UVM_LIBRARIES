#
#    Copyright (c) 2003 Synopsys...
#
#
#    File:    assertion.tcl
#    Summary: Synopsys UCLI assertion command details
#    Examples:
#    assertion count -fails -r /
#    assertion count -failattempts -r /
#    assertion count -fails /a1/a2/a3
#    assertion count -failattempts /a1/a2/a3
#
#    assertion report -r /
#    assertion report -v -file report.xml -xml -r /
#    assertion report -file report.xml -xml -r /
#    assertion report -file report.xml -r /
#    assertion report -v -file report.xml -r /
#
#    assertion report /a1/a2/a3
#    assertion report -v -file report.xml -xml /a1/a2/a3
#    assertion report -file report.xml -xml /a1/a2/a3
#    assertion report -file report.xml /a1/a2/a3
#    assertion report -v -file report.xml /a1/a2/a3
#
#    assertion pass -disable /foo1/foo2/foo3/*_foo_*
#    assertion pass -enable /foo1/foo2/foo3/*_foo_*
#    assertion fail -disable /foo1/foo2/foo3/*_foo_*
#    assertion fail -enable /foo1/foo2/foo3/*_foo_*
#
#    assertion pass -disable -r /
#    assertion pass -enable -r /
#    assertion fail -disable -r /
#    assertion fail -enable -r /
#
#    assertion fail -limit 1 -r /
#    assertion pass -limit 100 /foo1/foo2/foo3/*_foo_*
#    assertion fail -log off -r /
#    assertion pass -log on /foo1/foo2/foo3/*_foo_*
#
#    assertion fail -action break /foo1/foo2/foo3/assert_foo
#    assertion fail -action continue /foo1/foo2/foo3/assert_foo
#    assertion fail -action exit /foo1/foo2/foo3/assert_foo
#    assertion fail -action break -r /
#    assertion fail -action continue -r /
#    assertion fail -action exit -r /
#
#    assertion <on|off> [-force] [-r] ScopeName
#    assertion <on|off> [-force] [-r] <-module ModuleName>
#    assertion <on|off> [-force] <-assert assertion>
#
#    assertion name -r /
#    assertion name -r /foo1/foo2/foo3/assert_foo
#    assertion name /
#    assertion name /foo1/foo2/foo3/assert_foo
#
#    Author:  Zhihui huang

package require Tcl 8.3

package provide assertion 1.0

;#
;#  Extend the 'synopsys' package to support 'assertion'
;#
namespace eval synopsys {

    proc assertion { args } {
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "assertion" ]
        if {$validState != "OK" } {
            return -code error $validState
        }
        if [synUtils::matches "-help" $args] {
            return [help synopsys::assertion]
        }

        ;# register callbacks
        register::preExists "synopsys::assertion" $args


        ;# parse command and options
        ;# send ICL to tool and get tool response
        set iclRtn [ eval assertion::_parseOptions $args ]

        ;# register post callback
        register::postExists "synopsys::assertion" $iclRtn [list $args]

        ;# format output
        return  $iclRtn
    }
}
;# -----------------------------------------------------------
;#  Assertion namespace
;# -----------------------------------------------------------
namespace eval assertion {
    ;#usage example,  "assertion pass -disable /foo1/foo2/foo3/_foo_"   option = pass, attribute = -disable, value = /foo1/foo2/foo3/_foo_
    variable Var
    variable _shTrace 0

    ;# flag for Attributes_cout
    ;# flag for Attributes_report
    ;# flag for Attributes_passfail
}

;# -----------------------------------------------------------
;#  assertion initialization routines
;# -----------------------------------------------------------
proc assertion::_init { } { }

namespace eval assertion { _init }


;#
;#  parse command and options
;#
proc assertion::_parseOptions { args } {
    variable Var
    variable _shTrace

    #save all parsed options and attributes into array Var
    if { $_shTrace > 0}     {
        puts "assertion::_parseOptions input = $args"
    }
    array unset Var

    ;# rule 1, args count must >= 2
    set argCount [ llength $args ]
    if { $argCount < 2} {
        return -code error [synUtils::ucliMsgReport UCLI-112 assertion {"<count/report/pass/fail/name/on/off>"} assertion]
    }

    ;# rule 2, first arg must inside {count report pass fail on off}
    set idx 0
    set opt [lindex $args $idx]
    set idx 1
    if { $_shTrace > 0}     {
        puts "assertion::_parseOptions opt = $opt"
    }

    switch -exact -- $opt {
        count  { set Var(count) "count";   getOptionsValues_count $idx $argCount $args }
        report { set Var(report) "report"; getOptionsValues_report $idx $argCount $args }
        pass   { set Var(passfail) "pass"; getOptionsValues_passfail "pass" $idx $argCount $args }
        fail   { set Var(pathfail) "fail"; getOptionsValues_passfail "fail" $idx $argCount $args }
        on     { set Var(on) "on"; getOptionsValues_onoff "on" $idx $argCount $args }
        off    { set Var(off) "off"; getOptionsValues_onoff "off" $idx $argCount $args }
        name   { set Var(name) "name";     getOptionsValues_name $idx $argCount $args }
        default {
            ;# here should give a warning message
            return -code error [synUtils::ucliMsgReport UCLI-100 "$opt"]
        }
    }
}

;#
;#  get Options and values from arg list (assertion on/off xxxx)
;#
proc assertion::getOptionsValues_onoff { onoff idx arglen argsList } {
    variable Var
    variable _shTrace

    ;# flag for Attributes_cout
    set arg_onoff  $onoff ;# arg string of on or off
    set arg_force ""
    set arg_r ""
    set arg_action ""
    set arg_scopename ""
    set validAction 0
    ;# actually no need for scope variable Var

    if { $_shTrace > 0}     {
        puts "inside assertion::getOptionsValues_onoff idx($idx), arglen($arglen), argsList($argsList)"
    }

    for { } { $idx < $arglen } { incr idx } {
        set atr [lindex $argsList $idx]
        if { $_shTrace > 0}     {
            puts "inside assertion::getOptionsValues_onoff idx = $idx, atr = $atr"
        }
        switch -exact -- $atr {
            -force  {
                set arg_force "-force"
            }
            -module {
                set validAction 1
                ;# get next arg as the value of attribute "-r"
                set idx [expr $idx+1]
                if { $idx >= $arglen } {
                    return -code error [synUtils::ucliMsgReport UCLI-098 "-r" "scopename"]
                }
                set val [lindex $argsList $idx]
                set Var("scopename") $val
                set arg_action "-module"
                set arg_scopename "$val"

                if { [expr $idx+1] < $arglen } {
                    return -code error [synUtils::ucliMsgReport UCLI-099 "$val"]
                }
            }
            -scope {
                set validAction 1
                ;# get next arg as the value of attribute "-r"
                set idx [expr $idx+1]
                if { $idx >= $arglen } {
                    return -code error [synUtils::ucliMsgReport UCLI-098 "-r" "scopename"]
                }
                set val [lindex $argsList $idx]
                set Var("scopename") $val
                set arg_action "-scope"
                set arg_scopename "$val"

                if { [expr $idx+1] < $arglen } {
                    return -code error [synUtils::ucliMsgReport UCLI-099 "$val"]
                }
            }
            -assert {
                set validAction 1
                ;# get next arg as the value of attribute "-r"
                set idx [expr $idx+1]
                if { $idx >= $arglen } {
                    return -code error [synUtils::ucliMsgReport UCLI-098 "-r" "scopename"]
                }
                set val [lindex $argsList $idx]
                set Var("scopename") $val
                set arg_action "-assert"
                set arg_scopename "$val"

                if { [expr $idx+1] < $arglen } {
                    return -code error [synUtils::ucliMsgReport UCLI-099 "$val"]
                }
            }
            -r {
                ;# get next arg as the value of attribute "-r"
                if { $idx >= $arglen } {
                    return -code error [synUtils::ucliMsgReport UCLI-098 "-r" "scopename"]
                }
                set arg_r "-r"
            }
            default {
                return -code error [synUtils::ucliMsgReport UCLI-IARG "$atr"]
            }
        }
    }

    ;#check validity of args combination
    if { $_shTrace > 0}     {
        puts "assertion::getOptionsValues_onoff check validity of args combination"
        foreach i [array names Var] {
            puts "Var($i)=$Var($i)"
        }
    }
    if { $arg_action == "-assert" && $arg_r == "-r" } {
        return -code error [synUtils::ucliMsgReport UCLI-IARG "-r"]
    }
    set rtn [ _issueICL $arg_onoff $arg_force $arg_r $arg_action $arg_scopename ]

    ;# remove trailing newline
    regsub {\n$} $rtn {} rtn

    return $rtn
}
;#
;#  get Options and values from arg list (assertion name xxxx)
;#
proc assertion::getOptionsValues_name { idx arglen argsList } {
    variable Var
    variable _shTrace

    ;# flag for Attributes_cout
    set arg_r ""
    set arg_scopename ""
    ;# actually no need for scope variable Var

    if { $_shTrace > 0}     {
        puts "inside assertion::getOptionsValues_name idx($idx), arglen($arglen), argsList($argsList)"
    }

    for { } { $idx < $arglen } { incr idx } {
        set atr [lindex $argsList $idx]
        if { $_shTrace > 0}     {
            puts "inside assertion::getOptionsValues_name idx = $idx, atr = $atr"
        }
        switch -exact -- $atr {
            -r {
                ;# get next arg as the value of attribute "-r"
                set idx [expr $idx+1]
                if { $idx >= $arglen } {
                    return -code error [synUtils::ucliMsgReport UCLI-098 "-r" "scopename"]
                }
                set val [lindex $argsList $idx]
                set Var("-r") "-r"
                set Var("scopename") $val
                set arg_r "-r"
                set arg_scopename "$val"

                if { [expr $idx+1] < $arglen } {
                    return -code error [synUtils::ucliMsgReport UCLI-099 "$val"]
                }
            }
            default {
                set Var("scopename") $atr
                set arg_scopename "$atr"
                if { [expr $idx+1] < $arglen } {
                    return -code error [synUtils::ucliMsgReport UCLI-099 "$atr"]
                }
            }
        }
    }

    ;#check validity of args combination
    if { $_shTrace > 0}     {
        puts "assertion::getOptionsValues_name check validity of args combination"
        foreach i [array names Var] {
            puts "Var($i)=$Var($i)"
        }
    }
    set rtn [ _issueICL "name" $arg_r $arg_scopename "arg4" "arg5" ]

    ;# remove trailing newline
    regsub {\n$} $rtn {} rtn

    return $rtn
}

;#
;#  get Options and values from arg list (assertion count xxxx)
;#
proc assertion::getOptionsValues_count { idx arglen argsList } {
    variable Var
    variable _shTrace

    ;# flag for Attributes_cout
    set AtrCount_fail 0
    set AtrCount_failattempts 0
    set AtrCount_r 0
    set AtrCount_pathname 0

    if { $_shTrace > 0}     {
        puts "inside assertion::getOptionsValues_count idx($idx), arglen($arglen), argsList($argsList)"
    }
    ;#possible usage samples:
    ;#assertion count -fails -r /
    ;#assertion count -failattempts -r /
    ;#assertion count -fails a1/a2/a3
    ;#assertion count -failattempts a1/a2/a3

    set arg_fft ""   ;# arg string of -fails or -failattempts
    set arg_rp ""   ;# arg string of -r / or pathassertion
    ;# actually no need for scope variable Var

    for { } { $idx < $arglen } { incr idx } {
        set atr [lindex $argsList $idx]
        if { $_shTrace > 0}     {
            puts "inside assertion::getOptionsValues_count idx = $idx, atr = $atr"
        }
        switch -exact -- $atr {
            -fails { set AtrCount_fail 1; set Var($atr) $atr ; set arg_fft "-fails" }
            -failattempts { set AtrCount_failattempts 1; set Var($atr) $atr ; set arg_fft "-failattempts"  }
            -r {
                ;# get next arg as the value of attribute "-r"
                set idx [expr $idx+1]
                if { $idx >= $arglen } {
                    return -code error [synUtils::ucliMsgReport UCLI-098 "-r" "scopename"]
                }
                set val [lindex $argsList $idx]
                set Var($atr) $val
                set AtrCount_r 1
                set arg_rp "-r $val"
                if { [expr $idx+1] < $arglen } {
                    return -code error [synUtils::ucliMsgReport UCLI-099 "$val"]
                }
            }
            default {
                set Var("pathassertion") $atr
                set AtrCount_pathname 1
                set arg_rp "$atr"
                if { [expr $idx+1] < $arglen } {
                    return -code error [synUtils::ucliMsgReport UCLI-099 "$atr"]
                }
            }
        }
    }
    ;#check validity of args combination
    if { $_shTrace > 0}     {
        puts "assertion::getOptionsValues_count check validity of args combination"
        foreach i [array names Var] {
            puts "Var($i)=$Var($i)"
        }
    }
    ;# -fails and -failattempts appear one and only one
    if { $AtrCount_fail == $AtrCount_failattempts } {
        return -code error [synUtils::ucliMsgReport UCLI-089]
    }
    ;# -r and pathassertion appear one and only one
    if { $AtrCount_r == $AtrCount_pathname } {
        return -code error [synUtils::ucliMsgReport UCLI-090]
    }
    if { $_shTrace > 0}     {
        puts "assertion::getOptionsValues_count exit normally"
    }
    _issueICL "count" $arg_fft $arg_rp "arg4" "arg5"
}

;#
;#  a trace proc to print all element of Var
;#
proc assertion::showallVar { } {
    variable Var
    set msg ""
    foreach i [array names Var] {
        append msg "Var($i)=$Var($i)" \n
    }
    return $msg
}

;#
;#  get Options and values from arg list (assertion report xxxx)
;#
proc assertion::getOptionsValues_report { idx arglen argsList } {
    variable Var
    variable _shTrace

    ;# flag for Attributes_report
    set AtrReport_r 0
    set AtrReport_pathname 0
    set AtrReport_v 0
    set AtrReport_xml 0
    set AtrReport_file 0


    if { $_shTrace > 0}     {
        puts "inside assertion::getOptionsValues_report idx($idx), arglen($arglen), argsList($argsList)"
    }
    ;#possible usage samples: three attributes [-v] [-xml] [-file report.xml]  are optional
    ;#assertion report -r /
    ;#assertion report -v -file report.xml -xml -r /
    ;#assertion report -file report.xml -xml -r /
    ;#assertion report -file report.xml -r /
    ;#assertion report -v -file report.xml -r /

    ;#assertion report /a1/a2/a3
    ;#assertion report -v -file report.xml -xml /a1/a2/a3
    ;#assertion report -file report.xml -xml /a1/a2/a3
    ;#assertion report -file report.xml /a1/a2/a3
    ;#assertion report -v -file report.xml /a1/a2/a3

    set arg_rp ""       ;# arg string of -r / or pathassertion
    set arg_file ""     ;# arg string of -file report.xml
    set arg_v ""        ;# arg string of -v
    set arg_xml ""     ;# arg string of -file report.xml
    ;# actually no need for scope variable Var


    for { } { $idx < $arglen } { incr idx } {
        set atr [lindex $argsList $idx]
        if { $_shTrace > 0}     {
            puts "inside assertion::getOptionsValues_report idx = $idx, atr = $atr"
        }
        switch -exact -- $atr {
            -r {
                ;# get next arg as the value of attribute "-r"
                set idx [expr $idx+1]
                if { $idx >= $arglen } {
                    return -code error [synUtils::ucliMsgReport UCLI-098 "-r" "scopename"]
                }
                set val [lindex $argsList $idx]
                set Var($atr) $val
                set AtrReport_r 1
                set arg_rp "-r $val"
                if { [expr $idx+1] < $arglen } {
                    return -code error [synUtils::ucliMsgReport UCLI-099 "$val"]
                }
            }
            -v { set AtrReport_v 1; set Var($atr) $atr ; set arg_v "-v"  }
            -xml { set AtrReport_xml 1; set Var($atr) $atr ; set arg_xml "-xml"  }
            -file {
                ;# get next arg as the value of attribute "-f"
                set idx [expr $idx+1]
                if { $idx >= $arglen } {
                    return -code error [synUtils::ucliMsgReport UCLI-098 "-file" "filename"]
                }
                set val [lindex $argsList $idx]
                set Var($atr) $val
                set AtrReport_file 1
                set arg_file "-file $val"
            }
            default {
                set Var("pathassertion") $atr
                set AtrReport_pathname 1
                set arg_rp "$atr"
                if { [expr $idx+1] < $arglen } {
                    return -code error [synUtils::ucliMsgReport UCLI-099 "$atr"]
                }
            }
        }
    }
    ;#check validity of args combination
    if { $_shTrace > 0}     {
        puts "assertion::getOptionsValues_report check validity of args combination"
        foreach i [array names Var] {
            puts "Var($i)=$Var($i)"
        }
    }
    ;# rule 1, [-r] [pathname] appear one and only one
    if { $AtrReport_r ==  $AtrReport_pathname } {
        return -code error [synUtils::ucliMsgReport UCLI-090]
    }
    ;# rule 2, if -xml exists, -f must exists
    if { $AtrReport_xml == 1 && $AtrReport_file == 0 } {
        return -code error [synUtils::ucliMsgReport UCLI-091]
    }
    ;# rule 3, -xml does not support right now 2007-11-20
    if { $AtrReport_xml == 1 } {
        return -code error [synUtils::ucliMsgReport UCLI-092 "-xml"]
    }

    if { $_shTrace > 0}     {
        puts "assertion::getOptionsValues_report exit normally"
    }

    _issueICL "report" $arg_rp $arg_file $arg_v $arg_xml
}
;#
;#  get Options and values from arg list (assertion pass/fail xxxx)
;#
proc assertion::getOptionsValues_passfail {passfail idx arglen argsList } {
    variable Var
    variable _shTrace

    ;# flag for Attributes_passfail
    set AtrPassFail_disable 0
    set AtrPassFail_enable 0
    set AtrPassFail_r 0
    set AtrPassFail_pathname 0
    set AtrPassFail_limit 0
    set AtrPassFail_log 0
    set AtrPassFail_action 0

    if { $_shTrace > 0}     {
        puts "inside assertion::getOptionsValues_passfail idx($idx), arglen($arglen), argsList($argsList)"
    }
    ;#possible usage samples:
    ;# rule 1, -disable | -enable can not happen together
    ;#assertion pass -disable /foo1/foo2/foo3/*_foo_*
    ;#assertion pass -enable /foo1/foo2/foo3/*_foo_*
    ;#assertion fail -disable /foo1/foo2/foo3/*_foo_*
    ;#assertion fail -enable /foo1/foo2/foo3/*_foo_*

    ;#assertion pass -disable -r /
    ;#assertion pass -enable -r /
    ;#assertion fail -disable -r /
    ;#assertion fail -enable -r /

    ;#[-limit] [-log], [-disable|-enable] can not appear together
    ;#assertion fail -limit 1 -r /
    ;#assertion pass -limit 100 /foo1/foo2/foo3/*_foo_*
    ;#assertion fail -log off r /
    ;#assertion pass -log on /foo1/foo2/foo3/*_foo_*

    ;# rule 2, [-limit] [-log], [-disable|-enable], [-action] appear one and only one
    ;#assertion fail -action break /foo1/foo2/foo3/assert_foo
    ;#assertion fail -action continue /foo1/foo2/foo3/assert_foo
    ;#assertion fail -action exit /foo1/foo2/foo3/assert_foo
    ;#assertion fail -action break -r /
    ;#assertion fail -action continue -r /
    ;#assertion fail -action exit -r /

    ;# rule 3, [-r] [pathname] appear one and only one

    set arg_passfail $passfail     ;# arg string of pass or fail
    set arg_rp ""                  ;# arg string of -r / or pathassertion
    set arg_rp_scopename ""        ;# arg string of -r scopename
    set arg_ablelimitlogaction ""  ;# arg string of enable / disable / limit / log / actoin


    ;# actually no need for scope variable Var

    for { } { $idx < $arglen } { incr idx } {
        set atr [lindex $argsList $idx]
        if { $_shTrace > 0}     {
            puts "inside assertion::getOptionsValues_passfail idx = $idx, atr = $atr"
        }
        switch -exact -- $atr {
            -disable { set AtrPassFail_disable 1; set Var($atr) $atr ; set arg_ablelimitlogaction "-disable" }
            -enable  { set AtrPassFail_enable 1; set Var($atr) $atr ; set arg_ablelimitlogaction "-enable" }
            -r {
                ;# get next arg as the value of attribute "-r"
                set idx [expr $idx+1]
                if { $idx >= $arglen } {
                    return -code error [synUtils::ucliMsgReport UCLI-098 "-r" "scopename"]
                }
                set val [lindex $argsList $idx]
                set Var($atr) $val
                set AtrPassFail_r 1
                set arg_rp "-r $val"
                set arg_rp_scopename "$val"
                if { [expr $idx+1] < $arglen } {
                    return -code error [synUtils::ucliMsgReport UCLI-099 "$val"]
                }
            }
            -limit {
                ;# get next arg as the value of attribute "-limit", must be interger > 0
                set idx [expr $idx+1]
                if { $idx >= $arglen } {
                    return -code error [synUtils::ucliMsgReport UCLI-098 "-limit" "integer number"]
                }
                set val [lindex $argsList $idx]
                ;#must be interger > 0
                if {![string is integer -strict $val]} {
                    return -code error [synUtils::ucliMsgReport UCLI-093]
                }
                if { [expr $val] < 1 } {
                    return -code error [synUtils::ucliMsgReport UCLI-093]
                }
                set Var($atr) $val
                set AtrPassFail_limit 1
                set arg_ablelimitlogaction "-limit $val"
            }
            -log  {
                ;# get next arg as the value of attribute "-log", must be "on/off"
                set idx [expr $idx+1]
                if { $idx >= $arglen } {
                    return -code error [synUtils::ucliMsgReport UCLI-098 "-log" "on/off"]
                }
                set val [lindex $argsList $idx]
                ;#must be "on/off"
                if { $val != "on" && $val != "off"  } {
                    return -code error [synUtils::ucliMsgReport UCLI-094]
                }
                set Var($atr) $val
                set AtrPassFail_log 1
                set arg_ablelimitlogaction "-log $val"
            }
            -action {
                ;# get next arg as the value of attribute "-action", must be "break/continue/exit"
                set idx [expr $idx+1]
                if { $idx >= $arglen } {
                    return -code error [synUtils::ucliMsgReport UCLI-098 "-action" "break/continue/exit"]
                }
                set val [lindex $argsList $idx]
                ;#must be "break/continue/exit"
                if { $val != "break" && $val != "continue" && $val != "exit" } {
                    return -code error [synUtils::ucliMsgReport UCLI-095]
                }
                if { $val == "exit" } {
                    return -code error [synUtils::ucliMsgReport UCLI-092 "-exit"]
                }
                set Var($atr) $val
                set AtrPassFail_action 1
                set arg_ablelimitlogaction "-action $val"
            }
            default {
                ;# must be the pathassertion
                set Var("pathassertion") $atr
                set AtrPassFail_pathname 1
                set arg_rp "$atr"
                if { [expr $idx+1] < $arglen } {
                    return -code error [synUtils::ucliMsgReport UCLI-099 "$atr"]
                }
            }
        }
    }
    ;#check validity of args combination
    if { $_shTrace > 0}     {
        puts "assertion::getOptionsValues_passfail check validity of args combination"
        foreach i [array names Var] {
            puts "Var($i)=$Var($i)"
        }
    }

    ;# rule 1, -disable | -enable can not happen together
    if { $AtrPassFail_disable == 1 && $AtrPassFail_enable == 1 } {
        return -code error [synUtils::ucliMsgReport UCLI-096]
    }
    ;# rule 2, [-limit] [-log], [-disable|-enable], [-action] appear one and only one
    set cmbval [expr $AtrPassFail_limit + $AtrPassFail_log + $AtrPassFail_disable + $AtrPassFail_enable + $AtrPassFail_action ]
    if { $cmbval != 1 } {
        return -code error [synUtils::ucliMsgReport UCLI-097]
    }
    ;# rule 3, [-r] [pathname] appear one and only one
    if { $AtrPassFail_r == $AtrPassFail_pathname } {
        return -code error [synUtils::ucliMsgReport UCLI-090]
    }
    if { $_shTrace > 0}     {
        puts "assertion::getOptionsValues_passfail exit normally"
    }

    ;# 2007-11-27, try to call "stop -assert xxx" to implement "assertion -action xxx"
    ;# Var("-action") is the value of "break/continue"
    if { $AtrPassFail_action > 0 } {
        if { $Var(-action) == "break" } {
            if { $AtrPassFail_r > 0 } {
                ;# First need to call asstion [ _issueICL "name" $arg_r $arg_scopename "arg4" "arg5" ]
                ;#   to get all assertion names under the given scope name
                set rtn [ _issueICL "name" "-r" $arg_rp_scopename "arg4" "arg5" ]

                ;# remove trailing newline
                regsub {\n$} $rtn {} rtn

                ;# split to list by "\n"
                set rtnlist [ split $rtn \n ]
                if { $_shTrace > 0} {
                    puts $rtnlist
                    puts "loop to do stop -assert onename -failure"
                }
                foreach onename $rtnlist {
                    if { $_shTrace > 0} { puts "stop -assert $onename -failure" }
                    stop -assert $onename -failure
                }
                return
            } else {
                ;# call "stop -assert assertID -failure"
                return [ stop -assert $arg_rp -failure ]
            }
        } elseif { $Var(-action) == "continue" } {

            set rtnlist ""

            if { $AtrPassFail_r > 0 } {
                if { $arg_rp_scopename == "/" } {
                    ;#call stop -delete all
                    if { $_shTrace > 0} { puts "stop -delete all" }
                    return [ stop -delete all ]
                }

                ;# First need to call asstion [ _issueICL "name" $arg_r $arg_scopename "arg4" "arg5" ]
                ;#   to get all assertion names under the given scope name
                set rtn [ _issueICL "name" "-r" $arg_rp_scopename "arg4" "arg5" ]

                ;# remove trailing newline
                regsub {\n$} $rtn {} rtn

                ;# split to list by "\n"
                set rtnlist [ split $rtn \n ]

                if { $_shTrace > 0} { puts $rtnlist }
            }

            ;# call "stop -raw"
            set watchlist [ stop -raw ]
            if { $_shTrace > 0} { puts $watchlist }
            ;# scan each item in the watchlist , one item like "{1: -assert /tb/G_MUTEX/a_one_green -+failure}"
            foreach watchpoint $watchlist {
                if { $_shTrace > 0} {
                    puts $watchpoint
                    puts "start scan xxx"
                }
                scan $watchpoint "%d: -%s %s -+%s" a1 a2 a3 a4
                if { $_shTrace > 0} {
                    puts "finish scan xxx"
                    puts "a1 = $a1; a2 = $a2; a3 = $a3; a4 = $a4"
                }

                if { $AtrPassFail_r > 0 } {
                    if { $_shTrace > 0} {
                        puts "verify $a3 inside list $rtnlist ..."
                    }
                    ;# need verfiy each element of rtnlist
                    if { $a2 == "assert" && [lsearch -exact $rtnlist $a3 ] != -1 } {
                        ;# call "stop -delete 2"
                        if { $_shTrace > 0} { puts "stop -delete $a1" }
                        stop -delete $a1
                    }
                } else {
                    if { $a2 == "assert" && $a3 == $arg_rp } {
                        ;# call "stop -delete 2"
                        if { $_shTrace > 0} { puts "stop -delete $a1" }
                        stop -delete $a1
                    }
                }
            }
            return;
        }
    } else {
        _issueICL $arg_passfail $arg_ablelimitlogaction $arg_rp "arg4" "arg5"
    }
}

;#
;#  Issue the correct ICL command given the arguments specified
;#   (only one 'if' should be true by this point)
;#
proc assertion::_issueICL {arg1 arg2 arg3 arg4 arg5} {
    variable Var
    variable _shTrace

    if { $_shTrace > 0}     {
        puts "inside assertion::_issueICL"
    }

    ;# get necessary info to determine location
    set curscope  [synEnv::getValue scope]
    set frame  [synEnv::getValue frame]
    set thread [synEnv::getValue thread]

    set iclRtn [ synUtils::sendTool2 _icl_assertion $arg1 $arg2 $arg3 $arg4 $arg5 $curscope $frame $thread ]

    ;# maybe need post processing of the return msg, consider it later.
    if { $_shTrace > 0}     {
        puts "result of assertion::_isiueICL is: $iclRtn"
    }
    return $iclRtn
}

;#
;#  Format the output into a user readable form
;#
proc assertion::_formatOutput { iclRtn } {
    variable Var
    variable _shTrace
    if { $_shTrace > 0}     {
        puts "inside assertion::_formatOutput iclRtn = $iclRtn"
    }
    set outStr ""
    append $outStr $iclRtn
    return $outStr
}


;#-------------------------------------------------------------------
;#  Man/help for 'assertion'
;#-------------------------------------------------------------------

helpdoc set {synopsys::assertion} {
    brief    [assertion::_manAssertionText]
    usage    [assertion::_manAssertionBase]
    examples [assertion::_manAssertionExamples]
    options  { subst }
}

proc assertion::help { {type text} } {
    variable _shTrace
    if { $_shTrace > 0}     {
        puts "inside assertion::_help text = $type"
    }
    set msg ""
    switch -glob -- $type {
        text { append msg [ _manAssertionText ] }
        info { append msg [ _manAssertionInfo ] }
        full { append msg [ _manAssertionFull ] }
        examples { append msg [ _manAssertionExamples ] }
        default { append msg [ _manAssertionInfo] }
    }
    return $msg
}

;#       'text' gives one line description used by 'help'
proc assertion::_manAssertionText { } {
    return "Assertion(SVA/PSL) related commands"
}

;#
;#  Return the valid options for the command '-info'
;#
proc assertion::_manAssertionInfo { } {
    set msg "[ _manAssertionText ]\n"
    append msg "usage:\n"
    append msg "[ _manAssertionBase ]\n"
    return [ string trim $msg ]
}
proc assertion::_manAssertionFull { } {
    set msg "[ _manAssertionInfo ]\n"
    append msg "\nExamples:\n"
    append msg "[ _manAssertionExamples ]"
    return $msg
}

proc assertion::_manAssertionBase { } {
    set    msg "    assertion count \[-fails|-failattempts\] \[-r <path> | <path>/<assertion>\]\n"
    append msg "    assertion report \[-v\] \[-file <filename>\] \[-r <path>| <path>/<assertion>\]\n"
    append msg "    assertion \[-limit \[<count>\]|-log \[on|off\] \] \[-r <path>|<path>/<assertion>\]\n"
    append msg "    assertion fail -action \[continue|break\] \[-r <path>|<path>/<assertion>\]\n"
    append msg "    assertion name \{-r\} ScopeName\n"
    append msg "    assertion \[on|off\] \{-force\} \{-r\} \[-module/-scope/-assert\] \[<pattern>\] \n\n"
    append msg "    where\n"
    append msg "        <path>/<assertion> Full hierarchy path (absolute/relative) to assertion\n"
    append msg "        \[-v\] to enable verbose output\n"
    append msg "        \[-file\] File to write statistics report; Must be followed by a filename\n"
    append msg "        \[-log \[on|off\]\] To enable/disable dumping of assertions into stdout\n"
    append msg "        <break> To set a breakpoint on the assertion\n"
    append msg "        <continue> Remove the breakpoint from the assertion\n\n"
    append msg "    Notes\n"
    append msg "        The \[-r <path>|<path>/<assertion>\] are mandatory arguments and should always appear as the last set of arguments in the command\n"
    append msg "        Wildcard support inside <path>/<assertion> is NYI\n"
    append msg "        If \"-log off\" is set, only a brief summary of assertion status is dumped\n"
    append msg "        Option  \[on|off\] are mandatory argument allows to either turn the assertions on or off.\n"
    append msg "        Option  \{-r\} is an optional argument applies the command hierarchically to a scope or a module.\n"
    append msg "        Option  \[-module|-scope|-assert\] \[<pattern>\] are mandatory arguments applies pattern to module/instance/assertion.\n"
    append msg "        Option  \{-force\} is an optional arguements default precedence is 3. Option \{-force\} sets the precedence level to 2.\n"
    return $msg
}


proc assertion::_manAssertionExamples { } {
    set prompt [ help::getPrompt ]
    append msg "$prompt" "assertion count -fails -r /\n    returns the number of all assertions fails in the whole design\n"
    append msg "$prompt" "assertion count -failattempts -r /\n    returns the total number of fail attempts in the whold design\n"
    append msg "$prompt" "assertion count -fails /a1/a2/a3\n    returns the number of fails in assertion \"/a1/a2/a3\"\n"
    append msg "$prompt" "assertion report -r /\n    dumps a list with pass/fail counts for all assertions\n"
    append msg "$prompt" "assertion report -v -file report.xml -xml -r /\n    Dumps a comprehensive list (passes, fails, activations, control status) for all assertions into file \"report.xml\" in xml format\n"
    append msg "$prompt" "assertion pass -disable /foo1/foo2/foo3/*_foo_*\n    Disable assertion pass for all assertions in /foo1/foo2/foo3/ which contain \"foo\" in their names\n"
    append msg "$prompt" "assertion fail -disable /foo1/foo2/foo3/*_foo_*\n    Disable assertion fail for all assertions in /foo1/foo2/foo3/ which contain \"foo\" in their names\n"
    append msg "$prompt" "assertion fail -limit 1 -r /\n    assertion tracking is disabled after first fail of any assertion\n"
    append msg "$prompt" "assertion pass -limit 100 /foo1/foo2/foo3/*_foo_*\n    assertion tracking is disabled after 100 passes of assertions in /foo1/foo2/foo3/ which contain \"foo\" in their name\n"
    append msg "$prompt" "assertion fail -log off -r /\n    disables assertion fail log for all assertions. Still need output only the minimum of information\n"
    append msg "$prompt" "assertion pass -log on /foo1/foo2/foo3/*_foo_*\n    Enable assertion pass log for all assertions in /foo1/foo2/foo3/ which contain \"foo\" in their name\n"
    append msg "$prompt" "assertion fail -action break /foo1/foo2/foo3/assert_foo\n    sets a breakpoint on assertion \"assert_foo\", simulation stops, when assertions fails\n"
    append msg "$prompt" "assertion fail -action continue /foo1/foo2/foo3/assert_foo\n    removes the breakpoint from assertion \"assert_foo\"\n"
    append msg "$prompt" "assertion name /foo1/foo2/foo3\n    Return all assertion names under scope /foo1/foo2/foo3 (non-recursive)\n"
    append msg "$prompt" "assertion name -r /foo1/foo2/foo3\n    Return all assertion names under scope /foo1/foo2/foo3 (recursive)\n"
    return $msg
}
