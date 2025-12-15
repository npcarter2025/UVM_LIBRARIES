#
#    Copyright (c) 2004 Synopsys...
#
#
#    File:    tcheck.tcl
#    Summary: Synopsys tcheck package
#             Routines associated with the runtime control of timingcheck action(s)
#             For example:
#                    tcheck <instance|port> <tcheck_type|tcheck_id> <-msg|-xgen> [-enable|-disable] [-r]
#
#    NOTE: disable/enable timingcheck upon an specified instance/port at runtime
#
#    Author: Jing Yao

package require Tcl 8.3

package provide tcheck 1.0


;#
;#  Extend the 'synopsys' package to support 'tcheck'
;#
namespace eval synopsys {

    proc tcheck { args } {
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "tcheck" ]
        if {$validState != "OK" } {
            return -code error $validState
        }

        if [synUtils::matches "-help" $args] {
            return [help synopsys::tcheck]
        }

        set argCount [ llength $args ]

        if { $argCount < 2 } {
            return -code error [synUtils::ucliMsgReport UCLI-080 two tcheck tcheck]
        }

        # initialize variables to the default value

        set action "enable"
        set attr_msg "off"
        set attr_xgen "off"
        set recur "no"
        set query "no"

        # parse command and options
        set arg0 [ lindex $args 0]
        set arg1 [ lindex $args 1]

        # optFlag is 0 with arg0=-file       and arg1=<filename>
        #            1          =<inst/port>         =-query
        #            2          =<inst/port>         =<tcheck_type>
        set optFlag 2
        if { [synUtils::matches "-file" $arg0] } {
            set filename $arg1
            ;# check file exist
            if { [file exists $filename] == 0} {
                ;#Cannot open file
                return -code error [synUtils::ucliMsgReport UCLI-085 $filename "File does not exist" "tcheck -file"]
            } elseif { [file readable $filename] == 0} {
                ;#File not readable
                return -code error [synUtils::ucliMsgReport UCLI-083 $filename "tcheck -file" ]
            }
            set optFlag 0
        } else {
            set inst $arg0
            if {[string index $inst 0] == "-"} {
                return -code error [synUtils::ucliMsgReport UCLI-081 "the instance or port name" tcheck]
            }
            if { [synUtils::matches "-query" $arg1] } {
                set query "yes"
                set type "all"
                set optFlag 1
            } else {
                set type $arg1
            }
        }

        for { set idx 2 } { $idx < $argCount } { incr idx } {
            set flag [lindex $args $idx]
            switch -glob -- $flag {
                -disable {
                    if { $optFlag < 2 } {
                        return -code error [synUtils::ucliMsgReport UCLI-004 $opt_type $arg$optFlag tcheck]
                    }
                    set action "disable"
                }
                -enable {
                    if { $optFlag < 2 } {
                        return -code error [synUtils::ucliMsgReport UCLI-004 $opt_type $arg$optFlag tcheck]
                    }
                    set action "enable"
                }
                -file {
                    return -code error [synUtils::ucliMsgReport UCLI-060 $flag tcheck]
                }
                -msg {
                    if { $optFlag < 2 } {
                        return -code error [synUtils::ucliMsgReport UCLI-004 $opt_type $arg$optFlag tcheck]
                    }
                    set attr_msg "on"
                }
                -query {
                    return -code error [synUtils::ucliMsgReport UCLI-106 tcheck]
                }
                -r {
                    set recur "yes"
                }
                -xgen {
                    if { $optFlag < 2 } {
                        return -code error [synUtils::ucliMsgReport UCLI-004 $opt_type $arg$optFlag tcheck]
                    }
                    set attr_xgen "on"
                }
                default {
                    return -code error [synUtils::ucliMsgReport UCLI-003 $flag tcheck]
                }
            }
        }

        # check the consistency of option configuration

        if { $optFlag == 2 } {
            if {[string index $type 0] == "-"} {
                ;#Missing tcheck type
                return -code error [synUtils::ucliMsgReport UCLI-081 "the tcheck type for object '$inst'" tcheck]
            }

            if { ![synUtils::matches $query "yes"] && [synUtils::matches "off" $attr_msg] && [synUtils::matches "off" $attr_xgen] } {
                ;#tcheck flag missing
                return -code error [synUtils::ucliMsgReport UCLI-082 tcheck]
            }
        }


        set scope  [ synEnv::getValue scope ]
        set frame  [ synEnv::getValue frame ]
        set thread [ synEnv::getValue thread ]

        # register callbacks
        register::preExists "synopsys::tcheck" [list $args]

        # send ICL to tool and get tool response
        if { [info exists filename] } {
            set rtn [ synUtils::sendTool2 _icl_command_file \
                    $filename $scope $frame $thread tcheck]
        } else {
            set rtn [ synUtils::sendTool2 _icl_tcheck \
                    $inst $type $attr_msg $attr_xgen $action $recur $query $scope $frame $thread ]
        }

        # register post callback
        register::postExists "synopsys::tcheck" $rtn [list $args]

        return  $rtn
    }
}


;# -----------------------------------------------------------
;#  Tcheck namespace
;# -----------------------------------------------------------

namespace eval tcheck {

    variable _ICL

    # Fill ICL supported  -- match cmd options with ICL
    array set _ICL { tcheck    _icl_tcheck }

    # debug variables
    variable _sTrace 0
}

;# -----------------------------------------------------------
;#  Tcheck initialization routines
;# -----------------------------------------------------------

proc tcheck::_init { } { }
namespace eval tcheck { _init }   ;# force initial settings


;# -----------------------------------------------------------
;#  Tcheck procedures
;# -----------------------------------------------------------

;#-------------------------------------------------------------------
;#  Man/help for 'tcheck'
;#-------------------------------------------------------------------

helpdoc set {synopsys::tcheck} {
    brief    [tcheck::_manTcheckText]
    usage    [tcheck::_manTcheckBase]
    options  { subst }
}

;#  Callable from outside
;#  usage: tcheck::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
proc tcheck::help { {type text} } {
    set msg ""
    switch -glob -- $type {
        text { append msg [_manTcheckText ] }
        info { append msg [_manTcheckInfo ] }
        default { append msg [_manTcheckInfo] }
    }
    return $msg
}

proc tcheck::_manTcheckText { } {
    return "Enable/disable timing checks for a specified instance/port"
}

;#
;#  Return the valid options for the command '-info'
;#
proc tcheck::_manTcheckInfo { } {
    set msg "tcheck\t\t"
    append msg "[_manTcheckText]\n"
    append msg "usage:\n"
    append msg "[_manTcheckBase]\n"
    return [string trim $msg]
}

proc tcheck::_manTcheckBase { } {
    variable _ICL

    ;#if { ! [synUtils::checkSupported tcheck  _ICL] } { return }
    set msg "      tcheck <instance|port> <tcheck_type> <-msg|-xgen> \[-disable|-enable\] \[-r\] \n"
    append msg "      tcheck <instance|port> -query \[-r\]\n"
    append msg "             <instance|port> is a hierarchical full path name of an instance or port \n"
    append msg "             <tcheck_type> is one of \[all|HOLD|SETUP|SETUPHOLD|WIDTH|RECOVERY|REMOVAL|RECREM|PERIOD|NOCHANGE|SKEW\], \n"
    append msg "                          which is used to indicate which type of timing check we want to change \n"
    append msg "             <-msg|-xgen> controls simulation behavior when a timing check violation is detected \n"
    append msg "                          -msg disable/enable timing violation warning on the specified instance or port \n"
    append msg "                          -xgen disable/enable notifier toggling on the specified instance or port \n"
    append msg "            \[-disable|-enable\] turn off/on timing check according to the above constraints \n"
    append msg "                          \(by default, all timing checks are enabled\) \n"
    append msg "            \[-r\] change or query all timing checks for specified instance and all sub-instance recursively \n"
    append msg "            \[-query\] get the timing check control status \n"
    append msg "\n"
    append msg "      tcheck -file <filename>\n"
    append msg "            where the file <filename> contains multiple 'tcheck' commands\n"
    return $msg
}
