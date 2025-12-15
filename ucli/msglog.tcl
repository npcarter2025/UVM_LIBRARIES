#
#    Copyright (c) 2009 Synopsys...
#
#
#    File:    msglog.tcl
#    Summary: Synopsys msglog package
#             Routines associated with msglog
#             usage:
#                 synopsys::msglog [-l[evel] <-1 | 0(default) | 1 | N> ] [-s[tream] <stream> [-s[cope] <stream_scope>]] \
#                               -type <_MSG_T> [-n[ame] <msg_name>] -sev[erity] <_MSG_S> \
#                               [-h[eader] <msg_header>] [-b[ody] <msg_body>] \
#                               -r[elation] <_MSG_R> \
#                               [-relname <relation> [-target <target>]]
#
#    Author:  Brooks Song

package require Tcl 8.3

package provide msglog 1.0

;#
;#  Extend the 'synopsys' package to support 'msglog'
;#
namespace eval synopsys {

    proc msglog { args } {
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "msglog" ]
        if {$validState != "OK" } {
            return -code error $validState
        }

        if { $args == "" } {
            return -code error [synUtils::ucliMsgReport UCLI-021 msglog msglog]
        }

        if [synUtils::matches "-help" $args] {
            return [help synopsys::msglog]
        }

        register::preExists "synopsys::msglog" [list $args]

        # parse command and options
        eval msglog::_parseOptions $args

        # send ICL to the tool and msglog a tool response
        set iclRtn [ msglog::_issueICL ]

        register::postExists "synopsys::msglog" $iclRtn [list $args]

        # format output
        return [ msglog::_formatOutput $iclRtn ]
    }

}  ;# end of namespace


;# -----------------------------------------------------------
;#  msglog namespace
;# -----------------------------------------------------------

namespace eval msglog {

    variable Var          ;# array containing args from cmd line
    ;# variable defaultLevel        ;# default value of Level
    ;# variable defaultMessage        ;# default value of Message
    variable _ICL         ;# store ICL with command options

    ;# set defaultLevel 1
    ;#set defaultMessage "\"\""

    # Fill ICL supported  -- match cmd options with ICL
    #array set _ICL { \
    #    msglog      _icl_msgLog \
    #}

    # debug variables
    variable _msglogTrace    0
}

;# -----------------------------------------------------------
;#  Get initialization routines
;# -----------------------------------------------------------
proc msglog::_init { } { }

namespace eval msglog { _init }   ;# force initial settings



;# -----------------------------------------------------------
;#  msglog procedures
;# -----------------------------------------------------------


;#
;#  Parse the arguments to 'synopsys::msglog'
;#  Store the information in the 'Var' array
;#
proc msglog::_parseOptions { args } {
    variable Var

    array unset Var
    set type ""

    set Var(nid_count) 0

    set Var(level) 0
    set argCount [ llength $args ]
    for { set idx 0 } {$idx < $argCount} { incr idx } {
        set flag [lindex $args $idx]
        switch -glob -- $flag {
            -st* { ;# stream_name
                if { ![synUtils::matches "-stream" $flag]} {
                set type Info; break }
                incr idx; set Var(stream_name) [lindex $args $idx]
                ;
            }
            -sc* { ;# stream_scope
                if { ![synUtils::matches "-scope" $flag]} {
                set type Info; break}
                incr idx; set Var(stream_scope) [lindex $args $idx]
            }
            -type { ;# msg_type
                ;# if { ![synUtils::matches "-type" $flag]} {
                ;#     set type Info; break}
                incr idx; set Var(msg_type) [lindex $args $idx]
            }
            -n* { ;# msg_name
                if { ![synUtils::matches "-name" $flag]} {
                set type Info; break}
                incr idx; set Var(msg_name) [lindex $args $idx]
            }
            -sev* { ;# msg_severity
                if { ![synUtils::matches "-severity" $flag]} {
                set type Info; break}
                incr idx; set Var(msg_severity) [lindex $args $idx]
            }
            -h* { ;# msg_header
                if { ![synUtils::matches "-header" $flag]} {
                set type Info; break}
                incr idx; set Var(msg_header) [lindex $args $idx]
            }
            -b* { ;# msg_body
                if { ![synUtils::matches "-body" $flag]} {
                set type Info; break}
                incr idx; set Var(msg_body) [lindex $args $idx]
            }
            -relname { ;# user_relation_name
                incr idx; set Var(user_relation_name) [lindex $args $idx]
            }
            -r* { ;# relation
                if { ![synUtils::matches "-relation" $flag]} {
                set type Info; break}
                incr idx; set Var(relation) [lindex $args $idx]
            }
            -target { ;# relation_target
                ;# if { ![synUtils::matches "-target" $flag]} {
                ;#     set type Info; break}
                incr idx; set Var(relation_target) [lindex $args $idx]
            }
            -l* { ;# level
                if { ![synUtils::matches "-level" $flag]} {
                    set type info;
                    break
                }
                incr idx; set Var(level) [lindex $args $idx]
            }
            -* {
                set type Info; break
            }
            default {
                append Var(Nid) " {$flag}"
                incr Var(nid_count)
            }
        }
    }

    # test for errors
    if [ string length $type] {
        return -code error [synUtils::ucliMsgReport UCLI-003 $flag msglog]
    }

    # verify legal argument combinations
    return [ _verifyArgCombo ]
}


;# msglog::_issueErrorMsg
proc msglog::_issueErrorMsg {args} {
    switch -glob -- $args {
        1 {
            return -code error [synUtils::ucliMsgReport UCLI-080 three "-type -severity -relation" msglog]
        }
        default {
            return
        }
    }
}
;#
;#  Verify that if any argument combinations were specified
;#  that they form a legal set
;#
proc msglog::_verifyArgCombo {} {
    variable Var

    ;# stream_spec := stream_name [, stream_scope]
    ;# optional.
    if {  [info exists Var(stream_scope)] } {
        if { ! [info exists Var(stream_name)] } {
            ;# issue error: if specify stream_scope, must have a stream_name
            return -code error [synUtils::ucliMsgReport UCLI-005 "-scope" "-stream" msglog]
        }
    }

    ;# msg_typ, must have
    if { ! [info exists Var(msg_type)] } {
        ;# issue error
        return [msglog::_issueErrorMsg 1]
    } elseif { ! [string is integer -strict $Var(msg_type)] } {
        ;# flag value incorrect
        return -code error [synUtils::ucliMsgReport UCLI-001 "-type" $Var(msg_type) "a integer" msglog]
    }

    ;# msg_name, optional
    ;# Don't need any process

    ;# msg_severity, must have
    if { ! [info exists Var(msg_severity)] } {
        ;# issue error
        return [msglog::_issueErrorMsg 1]
    } elseif { ! [string is integer -strict $Var(msg_severity)] } {
        ;# flag value incorrect
        return -code error [synUtils::ucliMsgReport UCLI-001 "-severity" $Var(msg_severity) "a integer" msglog]
    }


    ;# message := msg_header [, msg_body]
    ;# optional.
    if {  [info exists Var(msg_body)] } {
        if { ! [info exists Var(msg_header)] } {
            ;# issue error: if specify msg_body, must have a msg_header
            return -code error [synUtils::ucliMsgReport UCLI-005 "-body" "-header" msglog]
        }
    }

    ;# relation_spec := [relation] [user_relation_name] [,relation_target]
    ;# (1.1) relatoin: must have
    ;# user_relation_name, optional
    ;# relation_target, optional
    if { ! [info exists Var(relation)] } {
        ;# issue error: relation is must have
        return [msglog::_issueErrorMsg 1]
    }
    ;# (1.2) if relation is START/FINISH, no relation_target needed.
    ;# (1.3) if relation is USER, then require user_relation_name
    if { $Var(relation) == 256 } {
        ;# need check if relation target is specified
        if { ! [ info exists Var(target) ] } {
            return -code error [synUtils::ucliMsgReport UCLI-005 "-target" "-relation \'h0100" msglog]
        }
    }

    return
}



;#
;#  Issue the correct ICL command given teh arguments specified
;#
proc msglog::_issueICL { } {
    variable Var
    variable _msglogTrace

    ;# call to ucliGUI::checkPPDesignator sets designator in PP mode, which is needed for getting right scope/frame/thread.
    #set nid [ucliGUI::checkPPDesignator $Var(Nid)]

    set scope [ synEnv::getValue scope ]
    set frame [ synEnv::getValue frame ]
    set thread [ synEnv::getValue thread ]

    set argStr ""
    set cnt 0
    append argStr " {$Var(level)}";
    incr cnt;

    if { [info exists Var(stream_name)] } {
        append argStr " {\"$Var(stream_name)\"}";
        incr cnt;
    }

    if { [info exists Var(stream_scope)] } {
        append argStr " {\"$Var(stream_scope)\"}";
        incr cnt;
    }
    if { [info exists Var(msg_type)] } {
        append argStr " {$Var(msg_type)}";
        incr cnt
    }
    if { [info exists Var(msg_name)] } {
        append argStr " {\"$Var(msg_name)\"}";
        incr cnt;
    }
    if { [info exists Var(msg_severity)] } {
        append argStr " {$Var(msg_severity)}";
        incr cnt;
    }
    if { [info exists Var(msg_header)] } {
        append argStr " {\"$Var(msg_header)\"}";
        incr cnt;
    }
    if { [info exists Var(msg_body)] } {
        append argStr " {\"$Var(msg_body)\"}";
        incr cnt;
    }
    if { [info exists Var(relation)] } {
        append argStr " {$Var(relation)}";
        incr cnt;
    }

    if { [info exists Var(user_relation_name)] } {
        append argStr " {\"$Var(user_relation_name)\"}";
        incr cnt;
    }
    if { [info exists Var(relation_target)] } {
        append argStr " {\"$Var(relation_target)\"}";
        incr cnt;
    }

    set nid "";
    if { [info exists Var(Nid)] } {
        set nid $Var(Nid);
    }

    set iclCmd [list synUtils::sendTool2 _icl_msgLog $scope $frame $thread $cnt $Var(nid_count)]
    append iclCmd $argStr $nid
    set iclRtn [eval $iclCmd]

    return $iclRtn
}

;#
;#  Format the output
;#
proc msglog::_formatOutput { iclRtn } {

    # check for error and return 'nice' message
    ;#        if {$iclRtn==""} { return [list $iclRtn] }

    return $iclRtn
}




;#-------------------------------------------------------------------
;#  Man/help for 'msglog'
;#-------------------------------------------------------------------

helpdoc set {synopsys::msglog} {
    brief    [msglog::_manMsgLogText]
    usage    [msglog::_manMsgLogUsage]
    examples [msglog::_manMsgLogExamples]
    options  { subst }
}

;#  Callable from outside
;#  usage: msglog::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
;#       'full' gives long  description
proc msglog::help { {type text} } {
    set msg ""

    switch -glob -- $type {
        text { append msg  [_manMsgLogText ] }
        info { append msg [_manMsgLogInfo ] }
        full { append msg [_manMsgLogFull ] }
        examples { append msg [_manMsgLogExamples ] }
        default { append msg [_manMsgLogInfo] }
    }

    return $msg
}

proc msglog::_manMsgLogText { } {
    return "Design and testbench static and dynamic data recording"
}

;#
;#  Return the valid options for the command '-info'
;#
proc msglog::_manMsgLogInfo { } {
    set msg "[_manMsgLogText]\n"
    append msg "usage: \n"
    append msg "[_manMsgLogUsage]\n"
    return [string trim $msg]
}

proc msglog::_manMsgLogUsage { } {
    append msg "msglog \[-l\[evel\] <-1 | 0(default) | 1 | N> \] \[-st\[ream\] <stream> \[-sc\[ope\] <stream_scope>\]\] \n"
    append msg "-type <_MSG_T> \[-n\[ame\] <msg_name>/{\"msg_name\"}\] -sev\[erity\] <_MSG_S> \n"
    append msg "\[-h\[eader\] <msg_header>/{\"msg_header\"} \[-b\[ody\] <msg_body>/{\"msg_body\"}\]\] \n"
    append msg "-r\[elation\] <_MSG_R> \[-relname <relation>\] \[-target <target>\]\n"
    append msg "\[{var1} {var2} ...\]\n"
    # append msg [_manMsgLogFormat]
    return [string trimright $msg]
}


;#
;#  Full help for msglog (help -full msglog)
;#
proc msglog::_manMsgLogFull {} {
    set msg "[_manMsgLogInfo]\n"
    append msg "\nExamples:\n"
    append msg "[_manMsgLogExamples]"
    return $msg
}


;#
;#  msglog examples
;#
proc msglog::_manMsgLogExamples {} {
    variable _ICL

    set prompt [help::getPrompt]

    append msg "$prompt" "msglog -type 1 -name {\"read\"} -sev 1 -head {\"READ\"} -b {\"Read\"} -r 1 {sample}\n"

    return $msg
}
