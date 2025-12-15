#
#    Copyright (c) 2003 Synopsys...
#
#
#    File:    thread.tcl
#    Summary: Synopsys thread package
#             Routines associated with getting thread information
#             For example:
#                    thread -attach <id>       // attach to thread id
#                    thread                    // display one level thread info
#                    thread <id>               // display thread info for id
#                    thread <id> -all          // display all thread info
#                    thread -active            // reset to tool's active thread
#                    thread -filter            // display one level thread info for
#       [ filter = blocked |running | current  // threads with states matching filter
#                          | waiting ]
#                    thread -filter -all       // display all thread info for -
#                                              // threads with states matching filter
#
#    Author:  Leigh Brady

package require Tcl 8.3

package provide thread 1.0

;#
;#  Extend the 'synopsys' package to support 'thread'
;#
namespace eval synopsys {

    proc thread { args } {
        variable env
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "thread" ]
        if {$validState != "OK" } {
            return -code error $validState
        }

        if [synUtils::matches "-help" $args] {
            return [help synopsys::thread]
        }

        # register callbacks
        register::preExists "synopsys::thread" [list $args]

        # parse command and options
        eval thread::_parseOptions $args

        # send ICL to tool and get tool response
        set iclRtn [thread::_issueICL]

        # register post callback
        register::postExists "synopsys::thread" $iclRtn [list $args]

        # format output
        return $iclRtn
        ;#return [ thread::_formatOutput $iclRtn ]
    }
}


;# -----------------------------------------------------------
;#  Thread namespace
;# -----------------------------------------------------------

namespace eval thread {

    variable Var          ;# array containing args from cmd line
    variable _ICL

    # Fill ICL supported  -- match cmd options with ICL
    array set _ICL { \
                attach    _icl_threadAttach \
                list      _icl_threadList \
            }

    # debug variables
    variable _trTrace 0
}

;# -----------------------------------------------------------
;#  Thread initialization routines
;# -----------------------------------------------------------
proc thread::_init { } { }

namespace eval thread { _init }   ;# force initial settings

;# -----------------------------------------------------------
;#  Thread procedures
;# -----------------------------------------------------------

proc thread::_parseOptions { args } {
    variable Var

    array unset Var
    set type ""

    ;# no args given; list one leve of thread info
    if { $args == "" } { set Var(Tid) "" ; return }

    set argCount [ llength $args ]
    for { set idx 0 } {$idx < $argCount} { incr idx } {
        set flag [lindex $args $idx]
        switch -glob -- $flag {
            -a* {
                switch -glob -- $flag {
                    -at* {
                        if { ! [synUtils::matches "-attach" $flag]} {
                        set type "Attach"; break }
                        set Var(Attach) [_getNextArg $idx $argCount $args]
                        incr idx
                    }
                    -ac* {
                        if { ! [synUtils::matches "-active" $flag]} {
                        set type "Active"; break }
                        set Var(Active) [synEnv::getValue activeThread]
                    }
                    -al* {
                        if { ! [synUtils::matches "-all" $flag]} {
                        set type "All"; break }
                        set Var(All) "all"
                    }
                    default {
                        ;#unknown flag
                        return -code error [synUtils::ucliMsgReport UCLI-003 $flag thread]
                    }
                }
            }
            -blocked {
                set Var(Filter) "BLOCKED"
            }
            -running {
                set Var(Filter) "RUNNING"
            }
            -current {
                set Var(Filter) "CURRENT"
            }
            -waiting {
                set Var(Filter) "WAITING"
            }
            -* { set type Info; break }
            default {
                # ensure only 1 id specified
                if { [info exists Var(Tid)] } {
                    ;#Illegal multiple thread index
                    return -code error [synUtils::ucliMsgReport UCLI-078 thread]
                }
                set Var(Tid) [lindex $args $idx]
            }
        }
    }

    # test for errors
    if { [string length $type] } {
        ;#Unknown flag or misspelled flag
        return -code error [synUtils::ucliMsgReport UCLI-003 $flag thread]
    }

    # verify legal argument combination
    return [ _verifyArgCombo ]
}


;#
;#  Verify an argument accompanies the '-' option (and is legal)
;#
proc thread::_getNextArg { idx argCnt argList } {

    ;# insufficient number of args
    if { $argCnt <= [expr $idx + 1] } {
        set argOp [string trimleft [lindex $argList $idx] "-"]
        ;# Missing argument option
        return -code error [synUtils::ucliMsgReport UCLI-079 $argOp thread]
    }

    # an argument was specified
    return [lindex $argList [incr idx]]
}


;#
;#  Verify that if any argument combinations were specified
;#  that they form a legal set
;#
proc thread::_verifyArgCombo {} {
    variable Var

    set msg ""

    # verify that an integer was give
    if { [info exists Var(Attach)] &&
        ! ( [string is integer $Var(Attach)] != 0 || [string match "C-*" $Var(Attach)] != 0 ) } {
        return -code error [synUtils::ucliMsgReport UCLI-001 "-attach" "" "a positive integer thread" thread]
    }

    # disallow 'thread <tid> -all -attach <id>'
    if { ([info exists Var(Tid)]  || [info exists Var(All)] ) &&
        [info exists Var(Attach)] } {
        set option ""
        if { [info exists Var(Tid)] } { append option "<tid> " }
        if { [info exists Var(All)] } { append option "-all " }
        ;#Illegal flag combination
        return -code error [synUtils::ucliMsgReport UCLI-004 "-attach" $option thread]
    }

    # no ilegal argument combinations
    return
}


;#
;#  Issue the correct ICL command given the arguments specified
;#
proc thread::_issueICL { } {
    variable Var

    set all ""
    set tid ""
    set filter ""

    set scope  [synEnv::getValue scope]
    set frame  [synEnv::getValue frame]
    set thread [synEnv::getValue thread]

    ;# thread -attach <index>
    if { [ info exists Var(Attach) ] } {
        if [ string match "CC-*" $Var(Attach)] {
            set C_attach [ string range $Var(Attach) 2 end ]
            set iclRtn [ synUtils::sendTool2 -cbug _icl_directCmd "thread $C_attach" ]
        } else {
            set iclRtn [ synUtils::sendTool2 _icl_threadAttach \
                    $Var(Attach) $scope $frame $thread ]
        }
        return [ thread::_formatOutput $iclRtn ]
    }

    ;# 'thread [<tid>] [-all] [-filter]'
    if { [info exists Var(Tid)] } { set tid $Var(Tid) }
    if { [info exists Var(All)] } { set all $Var(All) }
    if { [info exists Var(Filter)] } { set filter $Var(Filter) }

    ;# thread [<tid>] [-all]
    if { [info exists Var(Tid)]  || [info exists Var(All)] || [info exists Var(Filter)] } {
        set iclRtn [ synUtils::sendTool2 -cbug_first _icl_threadList \
                $tid $scope $frame $thread $all $filter]








        set iclRtnF [ thread::_formatListOutput $iclRtn ]


        return $iclRtnF
    }

    ;# should never get here
    return
}

proc thread::isValidThread { tid } {
    set retVal 0
    if { $tid == 0 } {
        set retVal 0
    } else {
        if { [catch {thread} iclRtn] == 1 } {
            set retVal 0
        } else {
            foreach line [split [string trim $iclRtn] \n] {
                if { [regexp {^thread \#(\d+) (.*)$} $line match ltid rest] } {
                    if { $ltid == $tid } {
                        set retVal 1
                        break;
                    }
                }
            }
        }
    }
    return $retVal
}


proc thread::_formatOutput { iclRtn } {

    ;# iterate throught the list of items in the form "<name> <value>\n"
    ;#  scope <nid>
    ;#  file <name>
    ;#  line <num>
    ;#  frame <num>
    ;#  thread <num
    foreach line [split [string trim $iclRtn] \n] {
        if { [regexp {^([^\s]+) (.*)$} $line match name value] } {
            synEnv::setValue $name $value
        }
    }

    return [synEnv::getValue thread]
}

proc thread::_formatCthread { active id func {file {}} {line {}}} {
    set res "C-$id"
    if {$active!=""} {append res " -active"}
    if {$func!=""} {append res " -in $func"}
    if {$file!="" && $line!=""} {append res " -file $file -line $line"}
    return $res
}

;#
;#  Format the output into a list of threads
;#
proc thread::_formatListOutput { iclRtn } {

    set result [split $iclRtn \n]
    set n -1

    set rtn ""
    while { 1 } {
        set line [lindex $result [incr n]]

        #
        # CBug threads: format defined by GDB 'info threads'
        #  Id   Target Id         Frame 
        #* 1    Thread 0x5b414400 (LWP 3680) "simv1" test_pthreads () at src.c:94
        #  2    Thread 0x5e178b70 (LWP 4064) "simv1" 0x55575430 in __kernel_vsyscall ()
        #  3    Thread 0x2aaab8781700 (LWP 23260) "simv1" 0x00002aaab45dfc4d in nanosleep () from /lib64/libc.so.6
        #
        if { $n == 0 && [regexp {^[ ]+Id[ \t]+Target[ ]+Id[ ]+Frame} $line]} {
            # GDB list of threads starts with this format line
            continue
        }
        if {[regexp {^(\*)? +([0-9]+)[ \t]+Thread .* in (.*) \(\)} $line match star id func]} {
            if  {$rtn!=""} {append rtn \n}
            append rtn [_formatCthread $star $id $func]
            continue

        } elseif {[regexp {^(\*)? +([0-9]+)[ \t]+Thread .* (.*) \(.*\) at (.*)\:([0-9]+)$} $line match star id func file line]} {
            if  {$rtn!=""} {append rtn \n}
            append rtn [_formatCthread $star $id $func $file $line]
            continue
        }

        #
        # SV threads: Parse response in the form:
        #    thread parent status
        #    frame   \
        #    line     \  one or more stack frames
        #    file     /
        #    caller  /
        #    <end>   - terminator keyword
        #
        if { $line == "" } break

        set thread [lindex $line 0]
        set parent [lindex $line 1]
        set status [lindex $line 2]
        append rtn "thread #$thread : (parent: #$parent) $status\n"
        while { 1 } {
            set frame [lindex $result [incr n]]
            if { $frame == "" } return ""
            if { $frame == "<end>" } break
            set line [lindex $result [incr n]]
            set file [lindex $result [incr n]]
            set scope [list [lindex $result [incr n]]]
            append rtn "     $frame : "
            if { $line  != "" }   {append rtn "-line $line " }
            if { $file  != "" }   {append rtn "-file $file " }
            if { $scope != "" }   {append rtn "-scope $scope " }
            append rtn "\n"
        }
    }
    return $rtn
}


;#-------------------------------------------------------------------
;#  Man/help for 'thread'
;#-------------------------------------------------------------------

helpdoc set {synopsys::thread} {
    brief    [thread::_manThreadText]
    usage    [thread::_manThreadUsage]
    examples [thread::_manThreadExamples]
    options  { subst }
}

;#  Callable from outside
;#  usage: thread::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
;#       'full' gives long  description
proc thread::help { {type text} } {
    set msg ""

    switch -glob -- $type {
        text { append msg  [_manThreadText ] }
        info { append msg [_manThreadInfo ] }
        full { append msg [_manThreadFull ] }
        examples { append msg [_manThreadExamples ] }
        default { append msg [_manThreadInfo] }
    }
    return $msg
}

proc thread::_manThreadText { } {
    return "Display thread information or move the current thread"
}

;#
;#  Return the valid options for the command '-info'
;#
proc thread::_manThreadInfo { } {
    set msg "[_manThreadText]\n"
    append msg "usage: \n"
    append msg "[_manThreadUsage]\n"
    return [string trim $msg]
}

proc thread::_manThreadUsage { } {
    append msg "    thread     ;# list thread information\n"
    append msg [_manThreadAttach]
    append msg [_manThreadActive]
    append msg [_manThreadAll]
    return [string trimright $msg]
}

proc thread::_manThreadAttach { } {
    variable _ICL

    if { ! [synUtils::checkSupported attach _ICL] } { return }
    set    msg "    thread -attach \[<tid>\]\n"
    append msg "             ;# move the current point to be that of 'tid'\n"
    return $msg
}

proc thread::_manThreadActive { } {
    set    msg "    thread -active \n"
    append msg "             ;# reset the current point to be that of active point thread\n"
    return $msg
}

proc thread::_manThreadAll {} {
    variable _ICL

    if { ! [synUtils::checkSupported list _ICL] } { return }
    set msg    "    thread \[<tid>\] \[-all\] \[-blocked | -running | -current | -waiting\]\n"
    append msg "        where <tid> is a valid integer thread ID'\n"
    append msg "              -all instructs all levels to be displayed\n"
    append msg "              -blocked | -running | -current | -waiting\n"
    append msg "               returns only threads matching the specified states.\n"
    return $msg
}

;#
;#  Full help for thread (help -full thread)
;#
proc thread::_manThreadFull {} {
    set msg "[_manThreadInfo]\n"
    append msg "\nExamples:\n"
    append msg "[_manThreadExamples]"
    return $msg
}


;#
;#  Thread examples
;#
proc thread::_manThreadExamples {} {
    variable _ICL

    set prompt [help::getPrompt]

    append msg "$prompt" "thread \n"
    append msg " thread #1 : (parent: #<root>) RUNNING\n"
    append msg "	0 : -line 18 -file thread1.v -scope P.P\n"
    append msg " thread #2 : (parent: #1) CURRENT\n"
    append msg "	2 : -line 28 -file thread1.v -scope P.hw_task1\n"
    append msg " thread #3 : (parent: #1) RUNNING\n"
    append msg "	1 : -line 19 -file thread1.v -scope P.hw_task2\n"

    # check if '-attach' supported
    if { [synUtils::checkSupported attach _ICL] } {
        append msg "$prompt" "thread -attach 4\n"
        append msg "4 \n"
        append msg "$prompt" "show -variables -type -full -value\n"
        append msg "i  {BASE {} integer} P.hw_task3.i 6 \n"
    }
    append msg "$prompt" "thread -active \n"
    append msg "1 \n"

    append msg "$prompt" "thread -all\n"
    append msg " thread #1 : (parent: #<root>) RUNNING\n"
    append msg "	0 : -line 9 -file thread1.v -scope P.hw_task1\n"
    append msg " thread #2 : (parent: #1) CURRENT\n"
    append msg "	0 : -line 10 -file thread1.v -scope P.hw_task1\n"
    append msg "	1 : -line 20 -file thread1.v -scope P.hw_task2\n"
    append msg "	2 : -line 28 -file thread1.v -scope P.hw_task3\n"
    append msg " thread #3 : (parent: #1) RUNNING\n"
    append msg "	0 : -line 11 -file thread1.v -scope P.hw_task1\n"
    append msg "	1 : -line 19 -file thread1.v -scope P.hw_task2\n"

    append msg "$prompt" "thread -running\n"
    append msg " thread #1 : (parent: #<root>) RUNNING\n"
    append msg "	0 : -line 9 -file thread1.v -scope P.hw_task1\n"
    append msg " thread #3 : (parent: #1) RUNNING\n"
    append msg "	1 : -line 19 -file thread1.v -scope P.hw_task2\n"

    append msg "$prompt" "thread -all -current\n"
    append msg " thread #2 : (parent: #1) CURRENT\n"
    append msg "	0 : -line 10 -file thread1.v -scope P.hw_task1\n"
    append msg "	1 : -line 20 -file thread1.v -scope P.hw_task2\n"
    append msg "	2 : -line 28 -file thread1.v -scope P.hw_task3\n"

    append msg "$prompt" "thread 2\n"
    append msg " thread #2 : (parent: #1) CURRENT\n"
    append msg "	0 : -line 10 -file thread1.v -scope P.hw_task1\n"
    append msg "	1 : -line 20 -file thread1.v -scope P.hw_task2\n"
    append msg "	2 : -line 28 -file thread1.v -scope P.hw_task3\n"

    return $msg
}
