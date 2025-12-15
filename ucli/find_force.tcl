#
#    Copyright (c) 2004 Synopsys...
#
#
#    File:    find_forces.tcl
#    Summary: Synopsys find_forces package
#             Routines associated with find_forces funtion in UCLI
#             For example:
#                    find_forces
#                          [-scope <scope_name> -level<number>] 
#                          [-file <file_name>] [-node <node_name>]
#
#    Author:  Jianda Ge

package require Tcl 8.3

package provide find_forces 1.0


;#
;#  Extend the 'synopsys' package to support 'find_forces'
;#
namespace eval synopsys {

    proc find_forces { args } {
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "find_forces" ]
        if {$validState != "OK" } {
            return -code error $validState
        }
        if { [synUtils::matches "-help" $args] } {
            return [help synopsys::find_forces]
        }

        register::preExists "synopsys::find_forces" $args

        set argLength [llength $args]
        set scope ""
        set level ""
        set file ""
        set firsttime 1
        set name ""
        set argsStr [join $args " "]

        for {set i 0} {$i < $argLength} {incr i 1} {
            switch -glob -- [lindex $args $i] {
                -scope {
                    incr i 1
                    set scope [lindex $args $i]
                    set scope [string trimleft $scope]
                }
                -level {
                    incr i 1
                    set level [lindex $args $i]
                    set level [string trimleft $level]
                }
                -file {
                    incr i 1
                    set file [lindex $args $i]
                    set file [string trimleft $file]
                }
                -* {
                    ;#Unknown flag
                    return -code error [synUtils::ucliMsgReport UCLI-003 [lindex $args $i] find_forces]
                }
                =* {
                    ;#Unknown flag
                    return -code error [synUtils::ucliMsgReport UCLI-003 "=" find_forces]
                }
                default {
                    if {$firsttime == 1} {
                        set firsttime 0;
                    } else {
                        return -code error [synUtils::ucliMsgReport UCLI-161]
                    }
                    set name [lindex $args $i]
                    set name [string trimleft $name]
                }
            }
        }

        set scopename  [ synEnv::getValue scope ]

        set iclRtn [ synUtils::sendTool2 _icl_findForce \
                $scopename $name $scope $level $file]

        register::postExists "synopsys::find_forces" $iclRtn $args

        return $iclRtn
    }

}


;# -----------------------------------------------------------
;#  Find_force namespace
;# -----------------------------------------------------------

namespace eval find_forces {

    variable _ICL

    # Fill ICL supported  -- match cmd options with ICL
    array set _ICL { \
                find_forces     _icl_findForce \
            }

}

;# -----------------------------------------------------------
;#  Find_force initialization routines
;# -----------------------------------------------------------
proc find_forces::_init { } { }

namespace eval find_forces { _init }   ;# force initial settings


;# -----------------------------------------------------------
;#  Force procedures
;# -----------------------------------------------------------

;#-------------------------------------------------------------------
;#  Man/help for 'force'
;#-------------------------------------------------------------------

helpdoc set {synopsys::find_forces} {
    brief [find_forces::_manForceText]
    usage [find_forces::_manForceBase]
    examples [find_forces::_manForceExamples]
    options subst
}

proc find_forces::_manForceText { } {
    return "Print currently active force in design/scope"
}

proc find_forces::_manForceBase { } {
    variable _ICL

    if { ! [synUtils::checkSupported find_forces _ICL] } { return }
    set    msg "    find_forces <nid>\n"
    append msg "    find_forces -scope <scope_name> \[-level <level_number>\]"
    append msg "           \[-file <file_name>\]\n"
    append msg "\n"
    append msg "    where 'nid' is a nested identifier (hierarchical path name)\n"
    append msg "          -scope is the full scope path name to find force\n"
    append msg "          -level is the level of hierarchy to do force search, 0 by default\n"
    append msg "          -file <file_name>\n"
    append msg "              Specify a file to report the result, report in UCLI output by default\n"
    return $msg
}

;#
;#  Find_force examples
;#
proc find_forces::_manForceExamples {} {
    variable _ICL

    if { ! [synUtils::checkSupported find_forces _ICL] } { return }

    set prompt [help::getPrompt]

    append msg "    $prompt" "find_forces top.i1.w\n ;# report if the node is forced"
    append msg "    $prompt" "find_forces -scope top.i1;# report all active forces in top.i1 \n"
    append msg "    $prompt" "find_forces -scope top.i1 -file a.rpt;# report the result to a.rpt\n"
    return $msg
}
