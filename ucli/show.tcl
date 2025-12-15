#
#    Copyright (c) 2003 Synopsys...
#
#
#    File:    show.tcl
#    Summary: Synopsys show package
#             Routines associated with getting show information
#             For example:
#    Usage:
#
#        Objects:     -signals -variables -ports -instances -scopes -virtual -downnet -upnet
#        Attributes:  -fullname -doman -parent -type -where -value -strength
#
#        Other:       -event
#                     -assert
#                     -mailbox
#                     -semaphore
#                     -current
#
#    Author:  Leigh Brady

package require Tcl 8.3

package provide show 1.0

;#
;#  Extend the 'synopsys' package to support 'show'
;#
namespace eval synopsys {

    proc show { args } {
        variable env
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "show" ]
        if {$validState != "OK" } {
            return -code error $validState
        }

        if [synUtils::matches "-help" $args] {
            return [help synopsys::show]
        }

        # register callbacks
        register::preExists "synopsys::show" $args

        # parse command and options
        eval show::_parseOptions $args

        # send ICL to tool and get tool response
        set iclRtn [show::_issueICL]

        # register post callback
        register::postExists "synopsys::show" $iclRtn $args

        # format output
        return [ show::_formatOutput $iclRtn ]
    }
}


;# -----------------------------------------------------------
;#  Show namespace
;# -----------------------------------------------------------

namespace eval show {

    variable Var          ;# array containing args from cmd line
    variable Radix        ;# array containing valid radix
    variable ShowOptions {instances scope signals variables ports virtual fullname domain parent type where events assert frame}

    set Radix { binary decimal octal hexadecimal symbolic }

    variable Object {instances scopes signals variables ports virtual downnet upnet}
    variable FrameObject {variables}
    variable Attribute {Domain FullName Parent Type value Where strength}

    variable resultLimit 1024
    variable DescribeSort {name type value declaration}
    variable DescribeCfg ;# array containing the format config for 'show -describe_all'
    array set DescribeCfg { \
                more    0 \
            }

    variable _ICL

    # Fill ICL supported  -- match cmd options with ICL
    array set _ICL { \
                object    _icl_showObject \
                fullname  _icl_showFullName \
                parent    _icl_showParent \
                type      _icl_showType \
                value     _icl_valueGet \
                where     _icl_showWhere \
                mailbox   _icl_showMailbox \
                semaphore _icl_showSemaphore \
                locals    _icl_showLocals \
            }


    # debug variables
    variable _shTrace 0
}

;# -----------------------------------------------------------
;#  Show initialization routines
;# -----------------------------------------------------------
proc show::_init { } { }

namespace eval show { _init }   ;# force initial settings

;# -----------------------------------------------------------
;#  Show procedures
;# -----------------------------------------------------------

# no arguments specified; default to showing everything
proc show::getAll { } {
    variable Object
    ;#variable Attribute
    variable Var

    set Var(Object) "all"
    return
}


proc show::_parseOptions { args } {
    variable Var
    variable _shTrace

    array unset Var

    ;#        set Var(Nid) ""
    ;#        set Var(Object) ""
    ;#        set Var(Attributes) ""

    if { $args == "" } { show::getAll }

    set type ""

    set argCount [ llength $args ]
    for { set idx 0 } { $idx < $argCount } { incr idx } {
        set flag [lindex $args $idx]
        switch -glob -- $flag {
            -a* {
                if { ! [synUtils::matches "-assert" $flag]} {
                    set type Info; break
                }
                set Var(Assert) [getNextArg $idx $argCount $args]
                if { $Var(Assert) == "" } {
                    array unset Var Assert
                    return -code error [synUtils::ucliMsgReport UCLI-001 "-assert" "" "assert id" show]
                }
                incr idx   ;# correctly got next element; ok to advance
            }
            -rand* {
                if { ! [synUtils::matches "-randomize" $flag]} {
                    set type Object; break
                }
                set Var(Rand) "randomize"
            }
            -re_rand* {
                if { ! [synUtils::matches "-re_randomize" $flag]} {
                    set type Object; break
                }
                set Var(ReRand) "re_randomize"
            }

            -cu* {
                if { ! [synUtils::matches "-current" $flag]} {
                    set type Current; break
                }
                set Var(Current) "1"
            }
            -d* {
                switch -glob -- $flag {
                    -dow* {
                        if { ! [synUtils::matches "-downnet" $flag]} {
                            set type Object; break
                        }
                        set ele [getNextArg $idx $argCount $args]
                        if { $ele != "" } { append Var(Nid) $ele \n; incr idx }
                        lappend Var(Object) "downnet"
                    }
                    -dom* {
                        if { ! [synUtils::matches "-domain" $flag]} {
                            set type Object; break
                        }
                        set ele [getNextArg $idx $argCount $args]
                        if { $ele != "" } { append Var(Nid) $ele \n; incr idx }
                        lappend Var(Attributes) "Domain"
                    }
                    -des* {
                        if { ! [synUtils::matches "-describe_all" $flag]} {
                            set type Describe; break
                        }
                        set Var(DescribeAll) ""
                    }
                    -depositable {
                        if { [info exists synopsys::env(hasZebu)] } {
                            if { $argCount == 2 } {
                                set ele [getNextArg $idx $argCount $args]
                                if { $ele == "" } {
                                    if [info exists Var(Nid)] { set Var(Depositable) $Var(Nid)
                                    } else { return -code error [synUtils::ucliMsgReport UCLI-021 "show $flag" show] }
                                } else {
                                    set Var(Depositable) $ele
                                    incr idx
                                }
                            } else {
                                return -code error [synUtils::ucliMsgReport UCLI-060 $flag show]
                            }
                        } else {
                            return -code error [synUtils::ucliMsgReport UCLI-059 $flag "'-downnet' or '-domain'" show]
                        }
                    }
                    default {
                        return -code error [synUtils::ucliMsgReport UCLI-059 $flag "'-downnet' or '-domain'" show]
                    }
                }   ;# end switch
            }
            -e* {
                if { ! [synUtils::matches "-events" $flag]} {
                    set type Object; break
                }
                set Var(Event) [getNextArg $idx $argCount $args]
                incr idx   ;# correctly got next element; ok to advance
            }
            -f* {
                switch -glob -- $flag {
                    -fu* {
                        if { ! [synUtils::matches "-fullname" $flag]} {
                            set type Object; break
                        }
                        set ele [getNextArg $idx $argCount $args]
                        if { $ele != "" } { append Var(Nid) $ele \n; incr idx }
                        lappend Var(Attributes) "FullName"
                    }
                    -fra* {
                        if { ! [string compare "-frameID" $flag]} {
                            ;# DVE internal call like "show -value auto_tt -frameID frame(10:1:79)"
                            set Var(FrameID) "[getNextArg $idx $argCount $args]"
                            ;# Verify must be "frame(xxx)"
                            if { [regexp {^frame(.*$)} $Var(FrameID)] == 0 } {
                                array unset Var FrameID
                                return -code error ""
                            }
                            incr idx
                        } else {
                            if { ! [synUtils::matches "-frame" $flag]} {
                                set type Frame; break
                            }
                            if { [info exists Var(Frame)] } {
                                ;#duplicate flag
                                return -code error [synUtils::ucliMsgReport UCLI-002 "-frame"]
                            }
                            set Var(Frame) [getNextArg $idx $argCount $args]
                            if { $Var(Frame) == "" } {
                                set Var(Frame) [synEnv::getValue frame]
                            } else {
                                if { [regexp {^[0-9]+$} $Var(Frame)] == 0} {
                                    set val $Var(Frame)
                                    array unset Var Frame
                                    return -code error [synUtils::ucliMsgReport UCLI-001 "-frame" $val "positive integer" show]
                                } else {
                                    incr idx
                                }
                            }
                        }
                    }
                    -freezable {
                        if { [info exists synopsys::env(hasZebu)] } {
                            if { $argCount == 2} {
                                set ele [getNextArg $idx $argCount $args]
                                if { $ele == "" } {
                                    if [info exists Var(Nid)] { set Var(Freezable) $Var(Nid)
                                    } else { return -code error [synUtils::ucliMsgReport UCLI-021 "show $flag" show] }
                                } else {
                                    set Var(Freezable) $ele
                                    incr idx
                                }
                            } else {
                                return -code error [synUtils::ucliMsgReport UCLI-060 $flag show]
                            }
                        } else {
                            return -code error [synUtils::ucliMsgReport UCLI-059 $flag "'-frame' or '-fullname'" show]
                        }
                    }
                    default {
                        return -code error [synUtils::ucliMsgReport UCLI-059 $flag "'-frame' or '-fullname'" show]
                    }
                } ;# end swtich
            }
            -i* {
                if { ! [synUtils::matches "-instances" $flag]} {
                set type Object; break }
                set ele [getNextArg $idx $argCount $args]

                # an empty string was pass in 'show -instance ""'
                if { ($ele == "") } {
                    # use current scope if
                    # the next arg has none zero length or
                    # '-instance' is last arg
                    if { ([string length [lindex $args [expr $idx + 1]]]) ||
                        ( [expr $argCount - 1] == $idx ) } {
                        ;#
                        ;# Note  lappend for Var(Nid) is not supported anymore -- whenever following
                        ;# code is uncommented, we need to make sure _issueICL handles it
                        ;#
                        ;# lappend Var(Nid) [synEnv::getValue scope]
                    } else {
                        # special case '-instance "."' e.g. request root inst
                        append Var(Nid) "." \n; incr idx
                    }
                } else { append Var(Nid) $ele \n; incr idx }
                lappend Var(Object) "instances"
            }
            -l* {
                if  { [synUtils::matches "-limit" $flag] } {
                    if { [info exists Var(resultlimit)] } {
                        ;#duplicate
                        return -code error [synUtils::ucliMsgReport UCLI-002 "-limit"]
                    }
                    set Var(resultlimit) [getNextArg $idx $argCount $args]
                    if { [regexp {^[0-9]+$} $Var(resultlimit)] == 0 || [set Var(resultlimit)] == 0} {
                        set val $Var(resultlimit)
                        array unset Var resultlimit
                        return -code error [synUtils::ucliMsgReport UCLI-001 "-limit" $val "integer > 0" show]
                    }
                    incr idx
                } else {
                    set type Info;
                    break
                }
            }
            -more {
                set Var(DescribeMore) "true"
            }
            -m* {
                if { ! [synUtils::matches "-mailboxes" $flag]} {
                set type Mailbox; break }
                set ele [getNextArg $idx $argCount $args]
                if { $ele != "" } { incr idx }  ;# <id> specified
                set Var(Mailbox) $ele; incr idx
            }
            -nowrap {
                set Var(DescribeNoWrap) "true"
            }
            -object* {
                set Var(showObjectID) "true"
            }
            -p* {
                switch -glob -- $flag {
                    -pa* {
                        if { ! [synUtils::matches "-parent" $flag]} {
                        set type Object; break }
                        set ele [getNextArg $idx $argCount $args]
                        if { $ele != "" } { append Var(Nid) $ele \n; incr idx }
                        lappend Var(Attributes) "Parent"
                    }
                    -po* {
                        if { ! [synUtils::matches "-ports" $flag]} {
                        set type Object; break }
                        set ele [getNextArg $idx $argCount $args]
                        if { $ele != "" } { append Var(Nid) $ele \n; incr idx }
                        lappend Var(Object) "ports"
                    }
                    default {
                        return -code error [synUtils::ucliMsgReport UCLI-059 $flag "'-parent' or '-ports'" show]
                    }
                }   ;# end switch
            }
            -r* {
                if { ! [synUtils::matches "-radix" $flag]} {
                set type ValueRadix; break }
                set ele [getNextArg $idx $argCount $args]
                if { $ele != "" } { set Var(Radix) $ele; incr idx
                } else { set Var(Radix) "" }

            }
            -s* {
                switch -glob -- $flag {
                    -sc* {
                        if { ! [synUtils::matches "-scopes" $flag]} {
                        set type Object; break }
                        set ele [getNextArg $idx $argCount $args]
                        if { $ele != "" } { append Var(Nid) $ele \n; incr idx }
                        lappend Var(Object) "scopes"
                    }
                    -si* {
                        if { ! [synUtils::matches "-signals" $flag]} {
                        set type Object; break }
                        set ele [getNextArg $idx $argCount $args]
                        if { $ele != "" } { append Var(Nid) $ele \n; incr idx }
                        lappend Var(Object) "signals"
                    }
                    -se* {
                        if { ! [synUtils::matches "-semaphores" $flag]} {
                        set type Semaphore; break }
                        set ele [getNextArg $idx $argCount $args]
                        if { $ele != "" } { incr idx }  ;# <id> specified
                        set Var(Semaphore) $ele; incr idx
                    }
                    -st* {
                        if { ! [synUtils::matches "-strength" $flag]} {
                        set type Strength; break }
                        set ele [getNextArg $idx $argCount $args]
                        if { $ele != "" } { append Var(Nid) $ele \n; incr idx }
                        lappend Var(Attributes) "strength"
                    }
                    -so* {
                        if { ! [synUtils::matches "-sort" $flag]} {
                        set type Describe; break }
                        set ele [getNextArg $idx $argCount $args]
                        if { $ele != "" } { set Var(DescribeSort) $ele; incr idx }
                    }
                    default {
                        return -code error [synUtils::ucliMsgReport UCLI-059 $flag "'-scopes' or '-signals'" show]
                    }
                } ;# end swtich
            }
            -t* {
                if { ! [synUtils::matches "-types" $flag]} {
                set type Object; break }
                set ele [getNextArg $idx $argCount $args]
                if { $ele != "" } { append Var(Nid) $ele \n; incr idx }
                lappend Var(Attributes) "Type"
            }
            -u* {
                if { ! [synUtils::matches "-upnet" $flag]} {
                set type Object; break }
                set ele [getNextArg $idx $argCount $args]
                if { $ele != "" } { append Var(Nid) $ele \n; incr idx }
                lappend Var(Object) "upnet"
            }
            -v* {
                switch -glob -- $flag {
                    -var* {
                        if { ! [synUtils::matches "-variables" $flag]} {
                        set type Object; break }
                        set ele [getNextArg $idx $argCount $args]
                        if { $ele != "" } { append Var(Nid) $ele \n; incr idx }
                        lappend Var(Object) "variables"
                    }
                    -val* {
                        if { ! [synUtils::matches "-value" $flag]} {
                        set type ValueRadix; break }
                        set ele [getNextArg $idx $argCount $args]
                        if { $ele != "" } { append Var(Nid) $ele \n; incr idx }
                        lappend Var(Attributes) "value"
                    }
                    -ver* {
                        if { ! [synUtils::matches "-verbatim" $flag]} {
                        ;# internal-use-only
                        set type Object; break }
                        set ele [getNextArg $idx $argCount $args]
                        if { $ele != "" } { append Var(Nid) $ele \n; incr idx }
                        lappend Var(Verbatim) "verbatim"
                    }
                    -vir* {
                        if { ! [synUtils::matches "-virtual" $flag]} {
                        set type Object; break }
                        set ele [getNextArg $idx $argCount $args]
                        if { $ele != "" } { append Var(Nid) $ele \n; incr idx }
                        lappend Var(Object) "virtual"
                    }
                    default {
                        return -code error [synUtils::ucliMsgReport UCLI-059 $flag "'-variable', '-value', '-verbatim' or '-virtual'" show]
                    }
                }   ;# end switch
            }
            -width {
                if [info exists synopsys::env(hasZebu)] {
                    if { $argCount == 2 } {
                        set ele [getNextArg $idx $argCount $args]
                        if { $ele == "" } {
                            if [info exists Var(Nid)] { set Var(Width) $Var(Nid)
                            } else { return -code error [synUtils::ucliMsgReport UCLI-021 "show $flag" show] }
                        } else {
                            set Var(Width) $ele
                            incr idx
                        }
                    } else {
                        return -code error [synUtils::ucliMsgReport UCLI-060 $flag show]
                    }
                } else {
                    return -code error [synUtils::ucliMsgReport UCLI-059 $flag "-where" show]
                }
            }
            -w* {
                if { ! [synUtils::matches "-where" $flag]} {
                    set type Object;
                    break
                }
                set ele [getNextArg $idx $argCount $args]
                if { $ele != "" } { append Var(Nid) $ele \n; incr idx }
                lappend Var(Attributes) "Where"
            }

            -* { set type Info }
            default {
                append Var(Nid) $flag \n
            }
        }
    }

    # test for errors
    if { [string length $type] } {
        return -code error [synUtils::ucliMsgReport UCLI-003 $flag show]
    }

    if [info exists Var(Nid)] {
        ;# remove trailing newline
        regsub {\n$} $Var(Nid) {} Var(Nid)
    }

    # verify legal argument combination
    return [ _verifyArgCombo ]
}


;#
;#  Check if the next argument starts with a dash '-'
;#    if yes then return
;#    else place the 'argument' in item array
;#
proc show::getNextArg { idx arglen argsList } {
    variable ShowOptions

    ;# there isn't another argument specified
    if { $arglen <= [expr $idx + 1] } { return }

    incr idx;
    set element [lindex $argsList $idx]
    # return empty string if next arg starts with dash '-'
    if { [string equal -length 1  $element "-"] } {return}

    ;#puts "ELEMENT is '$element'"
    return $element
}


;#
;#  Verify that if any argument combinations were specified
;#  that they form a legal set
;#
proc show::_verifyArgCombo {} {
    variable Var
    variable Object
    variable FrameObject
    variable DescribeCfg

    if { [info exists synopsys::env(hasZebu)] } {
        if { [info exists Var(Depositable)] || [info exists Var(Freezable)] || [info exists Var(Width)] } { return }
    }

    # 'radix' specified; 'value' must also exist
    if { [info exists Var(Radix)] } {

        # ensure that 'value' was also given
        if {![info exists Var(Attributes)] || [string first value  $Var(Attributes)] < 0} {
            ;#illegal flag useage
            return -code error [synUtils::ucliMsgReport UCLI-060 "-radix" show]
        }
        _isLegalRadix $Var(Radix)
    }

    # 'frame' specified; no <object> from $OBJECT which is not in
    # $FrameObject must exist.
    if { [info exists Var(Frame)] && [info exists Var(Object)] } {
        foreach obj $Object {
            if { [lsearch -exact $FrameObject $obj] == -1 } {
                if { [lsearch -exact $Var(Object) $obj] != -1 } {
                    return -code error [synUtils::ucliMsgReport UCLI-060 "-frame" show]
                }
            }
        }
        if { [info exist Var(Nid)] } {
            return -code error [synUtils::ucliMsgReport UCLI-060 "-frame" show]
        }
    }

    if { [info exists Var(DescribeAll)] } {
        if { [info exists Var(DescribeMore)] } {
            ;# use the last options of "show -describe_all"
            if { [info exists DescribeCfg(scope)] } {
                set Var(DescribeAll) $DescribeCfg(scope)
                set Var(DescribeNoWrap) $DescribeCfg(nowrap)
            } else {
                return -code error "Please input 'show -describe_all \[<option>\]' before using '-more' to get more results. "
            }
            return
        }
        if { [info exists Var(Nid)] } {
            switch [llength [split $Var(Nid) \n]] {
                0 {}
                1 { set Var(DescribeAll)  $Var(Nid) }
                default {
                    return -code error [synUtils::ucliMsgReport UCLI-067 "show -describe_all" show]
                }
            }
        }
        if { [info exists Var(DescribeSort)] } {
            set Var(DescribeSort) [_matchSort [string tolower $Var(DescribeSort)]]
        } else {
            set Var(DescribeSort) ""
        }
        if { ![info exists Var(DescribeNoWrap)] } {
            set Var(DescribeNoWrap) ""
        }
        set DescribeCfg(scope) $Var(DescribeAll) 
        set DescribeCfg(nowrap) $Var(DescribeNoWrap) 
    } elseif { [info exists Var(DescribeSort)] } {
        return -code error [synUtils::ucliMsgReport UCLI-060 "-sort" show]
    } elseif { [info exists Var(DescribeNoWrap)] } {
        return -code error [synUtils::ucliMsgReport UCLI-060 "-nowrap" show]
    } elseif { [info exists Var(DescribeMore)] } {
        return -code error [synUtils::ucliMsgReport UCLI-060 "-more" show]
    }
    # if 'Nid' specified with out 'Objects' or 'Attributes' it is an error
    return
}


;#
;#  check that a valid radix was specified
;#
proc show::_isLegalRadix { radixIn } {
    variable Radix
    variable Var

    # '-radix' specified but no associating 'radix'
    if { ! [llength $radixIn] } {
        return -code error [synUtils::ucliMsgReport UCLI-001 "-radix" "" "'binary or decimal or octal or hexadecimal or symbolic'" show]
    }

    set radixIn [ string tolower $radixIn ]
    set radixFull [ _matchRadix $radixIn ]  ;# expand text

    set Var(Radix) $radixFull   ;# store away full option for ICL
    return
}


;#
;#  Match the string passed in the list of valid radix.
;#  If a match found return the full radix text
;#  else return an error
;#
proc show::_matchRadix { radixGiven } {
    variable Radix

    foreach legalRadix $Radix {
        if { [synUtils::matches $legalRadix $radixGiven] } {
            return $legalRadix
        }
    }
    return -code error [synUtils::ucliMsgReport UCLI-001 "-radix" $radixGiven "'binary or decimal or octal or hexadecimal or symbolic'" show]
}

proc show::_matchSort {sortGiven} {
    variable DescribeSort

    foreach legalSort $DescribeSort {
        if { [synUtils::matches $legalSort $sortGiven] } {
            return $legalSort
        }
    }
    return -code error [synUtils::ucliMsgReport UCLI-001 "-sort" $sortGiven "'name or kind or declaration'" show]
}

;#
;#  Issue the correct ICL command given the arguments specified
;#   (only one 'if' should be true by this point)
;#
proc show::_issueICL {} {
    variable Var
    variable _shTrace
    variable resultLimit
    variable DescribeCfg

    if { [info exists synopsys::env(hasZebu)] } {
        if { [info exists Var(Depositable)] } {
            return "$Var(Depositable) isDepositable: [synUtils::sendTool2 _icl_simxlzebu_show depositable $Var(Depositable)]"
        }
        if { [info exists Var(Freezable)] } {
            return "$Var(Freezable) isForceable: [synUtils::sendTool2 _icl_simxlzebu_show freezable $Var(Freezable)]"
        }
        if { [info exists Var(Width)] } {
            return [synUtils::sendTool2 _icl_simxlzebu_show width $Var(Width)]
        }
    }
    if { [info exists Var(DescribeAll)] } {
        if { [info exists Var(DescribeMore)] } {
            if !$DescribeCfg(more) { return "" }
            set iclRtn [synUtils::sendTool2 _icl_showDescribeAll]
        } else {
            set DescribeCfg(more) 0
            set iclRtn [synUtils::sendTool2 _icl_showDescribeAll $Var(DescribeAll) \
                    [synEnv::getValue scope] [synEnv::getValue frame] \
                    [synEnv::getValue thread] $Var(DescribeSort) $Var(DescribeNoWrap)]
        }
        return $iclRtn
    }

    if { [info exists Var(resultlimit)] } {
        set resultLimit $Var(resultlimit)
    } else {
        if {[catch {config::getEntry resultlimit} resultLimit]} { set resultLimit 1024 }
    }
    set _limit $resultLimit

    set iclRtn ""   ;# ensure variable has a value

    if {[info exists Var(Nid)] && [string length $Var(Nid)]} {
        if { $show::_shTrace > 0 } {
            puts "show::_issueICL Var(Nid) = $Var(Nid)"
        }
        ;#Var(Nid) is multiple nid's separate by '\n' -- see 'append Var(Nid) $ele \n' stmt's in parsing section
        foreach nid [split $Var(Nid) \n] {
            append iclRtn [show::_issueICL_foreach_nid $nid] \n
            if {$resultLimit <= 0} { break }
        }
    } else {
        if { $show::_shTrace > 0 } {
            puts "show::_issueICL Var(Nid) is empty"
        }
        set iclRtn [show::_issueICL_foreach_nid {}]
    }
    if { $resultLimit <= 0 } {
        set resultLimitMsg on
        if {[catch {config::getEntry resultlimitmsg} resultLimitMsg]} { set resultLimitMsg "on" }

        if { [string equal $resultLimitMsg "on"] } {
            if { [info exists Var(resultlimit)] && [info exists synUtils::Code(msg)] && $synUtils::Code(msg) != "" } {
                puts $synUtils::Code(msg)
            } else {
                puts "Warning: The number of results has reached the maximum ($_limit). More results are omitted."
            }
        }
    }
    regsub {\n$} $iclRtn {} iclRtn  ;# remove trailing newline
    return $iclRtn
}

proc show::_issueICL_foreach_nid { primaryNid } {
    variable Var
    variable _shTrace
    variable resultLimit

    set iclRtn ""   ;# ensure variable has a value

    if { $show::_shTrace > 0 } {
        puts "show::_issueICL_foreach_nid primaryNid = $primaryNid"
    }

    ;#  OVA extension
    ;# show -assert <nid>
    if { [info exists Var(Assert)] } {
        ;# call to ucliGUI::checkPPDesignator sets designator in PP mode, which is needed for getting right scope/frame/thread.
        set assert_nid [ucliGUI::checkPPDesignator $Var(Assert)]
        set scope  [synEnv::getValue scope]
        set iclRtn [ synUtils::sendTool2 _icl_showAssertions $assert_nid $scope ]
    }

    ;#  OVA extension
    ;# show -events <nid>
    if { [info exists Var(Event)] } {
        ;# call to ucliGUI::checkPPDesignator sets designator in PP mode, which is needed for getting right scope/frame/thread.
        set event_nid [ucliGUI::checkPPDesignator $Var(Event)]
        set scope  [synEnv::getValue scope]
        set iclRtn [ synUtils::sendTool2 _icl_showEvent $event_nid $scope ]
    }

    ;#  NTB extension
    ;# show -mailbox [<nid>]
    if { [info exists Var(Mailbox)] } {
        ;# call to ucliGUI::checkPPDesignator sets designator in PP mode, which is needed for getting right scope/frame/thread.
        set mb_nid [ucliGUI::checkPPDesignator $Var(Mailbox)]
        set scope  [synEnv::getValue scope]
        set thread [synEnv::getValue thread]
        if { [info exists Var(Frame)] } {
            set frame $Var(Frame)
        } else {
            set frame  [synEnv::getValue frame]
        }
        set iclRtn [ synUtils::sendTool2 _icl_showMailbox \
                $mb_nid $scope $frame $thread ]
        return $iclRtn
    }

    ;# Constraint extension
    ;# show -randomize
    if { [info exists Var(Rand)] } {
        set iclRtn [ synUtils::sendTool2 _icl_constraintsWhere -1 1 ]
        return $iclRtn
    }
    ;# Constraint extension
    ;# show -re-randomize
    if { [info exists Var(ReRand)] } {
        set iclRtn [ synUtils::sendTool2 _icl_constraintsWhere -2 1 ]
        return $iclRtn
    }


    ;#  NTB extension
    ;# show -semaphore [<nid>]
    if { [info exists Var(Semaphore)] } {
        ;# call to ucliGUI::checkPPDesignator sets designator in PP mode, which is needed for getting right scope/frame/thread.
        set sema_nid [ucliGUI::checkPPDesignator $Var(Semaphore)]
        set scope  [synEnv::getValue scope]
        set thread [synEnv::getValue thread]
        if { [info exists Var(Frame)] } {
            set frame $Var(Frame)
        } else {
            set frame  [synEnv::getValue frame]
        }
        set iclRtn [ synUtils::sendTool2 _icl_showSemaphore \
                $sema_nid $scope $frame $thread ]
        return $iclRtn
    }

    ;#  NTB extension
    ;# show -thread [<tid>]
    ;#        if { [info exists Var(Thread)] } {
    ;#            set all ""
    ;#            set options "{$Var(Thread)} {$scope} {$frame} {$thread} {$all}"
    ;#            set iclRtn [ synUtils::sendTool2 _icl_threadList $options]
    ;#            return $iclRtn
    ;#        }

    ;#  establish the 'radix'
    # was one specified to 'show'?
    if {[info exists Var(Radix)]} { set radix $Var(Radix)
    } else {
        # get default 'radix' set using 'config -rad <radix>'
        if {[catch {config::getEntry radix} radix]} { set radix "decimal" }
    }
    ;#
    ;#  a 'nid' was specified but no 'objects' or 'attributes'
    ;#    assume the 'nid' is a 'scope' and add all 'objects'
    ;#

    ;# expand wildcard first
    set primaryDesignator {}
    if {[string length $primaryNid]} {
        ;# call to ucliGUI::checkPPDesignator sets designator in PP mode, which is needed for getting right scope/frame/thread.
        ;#
        ;# TODO
        ;#      Var(NId) is list of nid's e.g, "show test.i1 test.risc1 ..."
        ;#      Following mixed sceanrios would fail
        ;#            e.g, "show V1:test.i1 V1:test.risc1 ..."
        ;#                 "show    test.i1 V1:test.risc1 ..."
        ;#                 "show V1:test.i1 V2:test.risc1 ..."
        ;#                 "show V1:test.i* V2:test.r*    ..."
        ;#
        ;#
        if { $show::_shTrace > 0 } {
            puts "show::_issueICL (before ...): primaryNid = '$primaryNid'"
        }
        set primaryNid [ucliGUI::checkPPDesignator $primaryNid]
        if { $show::_shTrace > 0 } {
            puts "show::_issueICL (after checkPPDesignator) : primaryNid = '$primaryNid'"
        }
        set primaryDesignator [ucliGUI::getCurCmdDesignator]
    }
    set primaryScope  [synEnv::getValue scope]
    set primaryThread [synEnv::getValue thread]
    if { [info exists Var(FrameID)] } {
        set primaryFrame $Var(FrameID)
    } else {
        if { [info exists Var(Frame)] } {
            set primaryFrame $Var(Frame)
        } else {
            set primaryFrame  [synEnv::getValue frame]
        }
    }

    if { $show::_shTrace > 0 } {
        puts "show::_issueICL primaryNid = '$primaryNid' (string len = [string length $primaryNid])"
    }
    ;# Any _icl_ command call resets PP mode/designator
    ;# set it to primaryDesignator before calling new _icl_ command
    ucliGUI::setCurCmdDesignator $primaryDesignator
    if {! [info exists Var(Verbatim)] } {
        if {[string length $primaryNid] && [synUtils::sendTool2 _icl_hasWildCard $primaryNid $primaryScope $primaryFrame $primaryThread]} {
            if { [info exists Var(Object)] } {
                set objType [join $Var(Object) " "]
            } else {
                set objType ""
            }
            ;# Any _icl_ command call resets PP mode/designator
            ;# set it to primaryDesignator before calling new _icl_ command
            ucliGUI::setCurCmdDesignator $primaryDesignator
            if [catch {synUtils::sendTool2  _icl_showWildcard $primaryNid $primaryScope $primaryFrame $primaryThread $objType} expandNidList] {
                if {[catch {config::getEntry wildcardinescext} wee]==0 && $wee == "on"} {
                    unset expandNidList
                } else {
                    return -code error $expandNidList
                }
            }
        }
    }

    ;# No object or attribute but a nid
    if {(![info exists Var(Object)] && ![info exists Var(Attributes)]) \
                && ([string length $primaryNid]) } {
        if {![info exists expandNidList]} {
            ;# see if this is a "scope-able" object... if so we'll
            ;# list the contents of the object.
            ;# (a better way to do this is create a is-this-obj-scopable cmd)

            ;# Any _icl_ command call resets PP mode/designator
            ;# set it to primaryDesignator before calling new _icl_ command
            ucliGUI::setCurCmdDesignator $primaryDesignator
            set rtn [synUtils::sendTool2 _icl_showType \
                    $primaryNid $primaryScope $primaryFrame $primaryThread]

            if { [string match "INSTANCE *" $rtn] ||
                [string match "CLASS *" $rtn] ||
                [string match "MODPORT *" $rtn] ||
                [string match "*PROCEDURE*" $rtn] ||
                [string match "*PROCESS STATEMENT*" $rtn] ||
                [string match "*COMPONENT INSTANTIATION STATEMENT*" $rtn] } {

                set Var(Object) "all"
            }
        } else {
            ;# assume all specified nid's are scope-able
            set Var(Object) "all"
        }
    }

    ;#
    ;# no 'object' or 'nid' was specified
    ;#

    if { ! [info exists Var(Object)] && ! [string length $primaryNid] } {
        ;#No object but a nid
        set Var(Object) "all"
    }

    if { [info exists Var(showObjectID)] } {
        set object_id $Var(showObjectID)
    } else {
        set object_id ""
    }

    ;#
    ;# show -[instances | scopes  | signals | variables | ports | virtual | downnet | upnet ] <nid>
    ;#
    if { [info exists Var(Object)] && [llength $Var(Object)] } {
        ;# iterate over each 'object' specified
        if { [info exists expandNidList] } {
            set exList [split [string trimright $expandNidList \n] \n]

            foreach expandedNid $exList {

                if {[lindex $expandedNid 0] == "y" && [llength $exList] == 1} {
                    ;# only one scope id
                    set localNid [string replace $expandedNid 0 1]

                    foreach item $Var(Object) {
                        ;# Any _icl_ command call resets PP mode/designator
                        ;#
                        ;# Since expandNidList is created from primaryNid, set designator
                        ;# to primaryDesignator
                        ucliGUI::setCurCmdDesignator $primaryDesignator

                        if { $item == "virtual" } {
                            set tempFid "-1"
                            set tempTid "0"
                        } else {
                            set tempFid $primaryFrame
                            set tempTid $primaryThread
                        }

                        set rtn [_handleResultLimit [ synUtils::sendTool2 _icl_showObject \
                                $item $localNid $primaryScope $tempFid $tempTid $resultLimit $object_id]] ;# JHD
                    }
                } else {
                    set localNid [string replace $expandedNid 0 1]
                    set rtn $localNid
                }
                # don't add empty returns
                if { ($rtn != "{}") && ($rtn != "") } {
                    append iclRtn $rtn "\n"
                    incr resultLimit -[llength [split $rtn \n]]
                    if {$resultLimit <= 0} { break }
                }
            }
        } else {
            foreach item $Var(Object) {
                if { $show::_shTrace > 0 } {
                    puts "show::_issueICL: -object = '$item'"
                }
                if { [string length $primaryNid] } {
                    ;# Any _icl_ command call resets PP mode/designator
                    ;#
                    ;# Following is not needed but harmless since primaryNid is not provided
                    ;# Setting current designator since we are operating on primaryScope, Frame .. etc
                    ucliGUI::setCurCmdDesignator $primaryDesignator

                    if { $item == "virtual" } {
                        set tempFid "-1"
                        set tempTid "0"
                    } else {
                        set tempFid $primaryFrame
                        set tempTid $primaryThread
                    }

                    set rtn [_handleResultLimit [ synUtils::sendTool2 _icl_showObject \
                            $item $primaryNid $primaryScope $tempFid $tempTid $resultLimit $object_id]] ;# JHD
                    ;# don't add empty returns
                    if { ($rtn != "{}") && ($rtn != "") } {
                        append iclRtn $rtn "\n"
                        incr resultLimit -[llength [split $rtn \n]]
                        if {$resultLimit <= 0} { break }
                    }
                } else {
                    ;# Any _icl_ command call resets PP mode/designator
                    ;#
                    ;# Following is not needed but harmless since primaryNid is not provided
                    ;# Setting current designator since we are operating on primaryScope, Frame .. etc
                    ucliGUI::setCurCmdDesignator $primaryDesignator
                    ;# No nid
                    if { ![info exists Var(Frame)] } {

                        if { $item == "virtual" } {
                            set tempFid "-1"
                            set tempTid "0"
                        } else {
                            set tempFid $primaryFrame
                            set tempTid $primaryThread
                        }

                        set rtn [_handleResultLimit [ synUtils::sendTool2 _icl_showObject \
                                $item {} $primaryScope $tempFid $tempTid $resultLimit $object_id]] ;# JHD
                    } else {
                        set rtn [_handleResultLimit [ synUtils::sendTool2 _icl_showLocals \
                                $item {} $primaryScope $primaryFrame $primaryThread $resultLimit]]
                    }

                    if { ($rtn != "{}") && ($rtn != "") } {
                        append iclRtn $rtn "\n"
                        incr resultLimit -[llength [split $rtn \n]]
                        if {$resultLimit <= 0} { break }
                    }

                }
            }
        }

    } else {
        # no 'objects' (e.g. sig/var/inst/scope/port) specified;
        # use current scope

        if { [string length $primaryNid] } {
            if { $show::_shTrace > 0 } {
                puts "adding nid to iclRtn: primaryNid = '$primaryNid'"
            }
            ;# primaryNid is Var(Nid) without any PP designator
            append iclRtn $primaryNid
            incr resultLimit -1
        } ;#else { append iclRtn [synopsys::env scope] }
        # should be 'scope' not 'synopsys::env scope'
    }
    set result ""

    # given the list of 'objects' iterate over the 'attributes'
    # except, if we have -frame
    if { [info exists Var(Attributes)] } {

        # if 'NID' specified use it as the 'scope'
        if { ([string length $primaryNid]) &&
            ([info exists Var(Object)] && ($Var(Object) != "")) &&
            ![info exists expandNidList] } {
            set primaryScope [string trim $primaryNid]
        }

        if { [info exists expandNidList]  } {
            foreach expandedNid [split $expandNidList \n] {
                if { [lindex $expandedNid 1] == "" } { continue }
                ;#
                ;# Note: nid_new does not contain designator
                set nid_new [string replace $expandedNid 0 1]
                set ires [list $nid_new]
                foreach item $Var(Attributes) {
                    ;# Any _icl_ command call resets PP mode/designator
                    ;#
                    ;# Since expandNidList is created from primaryNid, set designator
                    ;# to primaryDesignator
                    ucliGUI::setCurCmdDesignator $primaryDesignator
                    set flow 0
                    if { [info exists Var(Current)] } {
                        set flow 1
                    }
                    if {[string match $item "value"]} {
                        set rtn [synUtils::sendTool2 _icl_valueGet \
                                $nid_new $primaryScope $primaryFrame $primaryThread $radix "0" $flow]
                    } elseif {[string match $item "strength"]} {
                        set rtn ""
                        if { [ucliCore::getActive] == "tool" } {
                            set rtn [synUtils::sendTool2 _icl_valueGet \
                                    $nid_new $primaryScope $primaryFrame $primaryThread strength "0" $flow]
                        }
                    } else {
                        set rtn [synUtils::sendTool2 _icl_show$item \
                                $nid_new $primaryScope $primaryFrame $primaryThread]
                    }
                    append ires " " [list $rtn]
                }
                append result $ires "\n"
            }
        } else {
            foreach line [split $iclRtn \n] {
                if { $line == "No symbol table info available." } { continue }

                regsub " =.*" "$line" "" localNid
                ## puts "line = '$line' => '$localNid'"
                if { $localNid == "" } { continue }

                set value {}
                ## if { [regexp "=" $line] } {
                ##     regsub ".*= *" "$line" "" value
                ## }
                set type ""

                set ires [list $localNid]
                foreach item $Var(Attributes) {
                    set flow 0
                    if { [info exists Var(Current)] } {
                        set flow 1
                    }
                    if {[string match $item "value"]} {
                        ## if { [string length $value] && [string length $type] == -1 } { }
                        ## if { [string length $value] } {
                        ##     set rtn $value
                        ## } else {
                        ;# Any _icl_ command call resets PP mode/designator
                        ;# set it to primaryDesignator before calling new _icl_ command
                        ucliGUI::setCurCmdDesignator $primaryDesignator
                        set rtn [synUtils::sendTool2 _icl_valueGet \
                                $localNid $primaryScope $primaryFrame $primaryThread $radix "0" $flow]
                        ## }
                        # "length $value" is an indication for CBug:
                        # in CBug, remove type description in
                        # GDB value response
                        ## puts "rtn = '$rtn'"
                        if { [string equal -length 1  $rtn "("] } {
                            # in the case of a response like
                            #    this = (sc_int*) 0xdeadbeef
                            # we separate type and value
                            if { [regexp {\(([^)]*)\) *0x[0-9a-fA-F]*$} "$rtn"] } {
                                regsub {\(([^)]*)\) *0x[0-9a-fA-F]*$} "$rtn" {\1} type
                                regsub {\([^)]*\) *(0x[0-9a-fA-F]*)$} "$rtn" {\1} rtn
                            }
                        }
                        ## puts "rtn = '$rtn', type = '$type'"
                    } elseif {[string match $item "strength"]} {
                        set rtn ""
                        if { [ucliCore::getActive] == "tool" } {
                            set rtn [synUtils::sendTool2 _icl_valueGet \
                                    $localNid $primaryScope $primaryFrame $primaryThread strength "0" $flow]
                        }
                    } else {
                        if { [string length $type] && [string match $item "Type"] } {
                            set rtn $type
                        } else {
                            ;# Any _icl_ command call resets PP mode/designator
                            ;# set it to primaryDesignator before calling new _icl_ command
                            ucliGUI::setCurCmdDesignator $primaryDesignator
                            set rtn [synUtils::sendTool2 _icl_show$item \
                                    $localNid $primaryScope $primaryFrame $primaryThread]
                        }
                    }
                    append ires " " [list $rtn]
                }
                append result $ires "\n"
            }
        }
        ;# No attributes specified return list of 'objects'
    } else {
        foreach nid [split $iclRtn \n] {
            if { $nid == "" } { continue }
            append result [list $nid] \n
        }
    }
    regsub {\n$} $result {} result  ;# remove trailing newline
    return $result
}

proc show::_handleResultLimit { iclRtn } {
    variable resultLimit
    regsub {\n$} $iclRtn {} iclRtn  ;# remove trailing newline
    if { [llength [split $iclRtn \n]] > $resultLimit && \
                [info exists synUtils::Code(msg)] && $synUtils::Code(msg) != "" && \
                [string first $synUtils::Code(msg) $iclRtn ] == 0 } {
        set result [string range $iclRtn [string length $synUtils::Code(msg)] end]
        regsub -all {^\n} $result {} result  ;# remove leading newline
        return $result
    }
    return $iclRtn
}

;#
;#  Format the output into a user readable form
;#    Object one of signals | instances | ports | variables | virtual
;#    Var(Object) contains the type of request [instance|signal...]
;#    Var(Nid)    contains the name of nested id (for Var(Object))
;#
;#    Var(Fullname) contains nid
;#    Var(Parent)   contains nid
;#    Var(Domain)   language VERILOG | VHDL | VERA
;#    Var(Where)    location file/line
;#
proc show::_formatOutput { iclRtn } {
    variable Var

    set outStr ""

    ;#        puts $iclRtn

    ;# format 'show -mailbox' output
    if { [info exists Var(Mailbox)] } {
    return [_formatMailbox $iclRtn  ] }

    ;# format 'show -semaphore' output
    if { [info exists Var(Semaphore)] } {
    return [_formatSemaphore $iclRtn  ] }

    if { [info exists Var(DescribeAll)] } {
    return [_formatDescribeAll $iclRtn  ] }

    return $iclRtn

    ;#puts "array Var contains '[array get Var]'"
    # outpu for 'show -signalsi | variabls | ports | instance'
    if { [info exists Var(Object)] && [info exists Var(Nid)] } {
        append outStr "$iclRtn"
    }

    if { [info exists Var(Parent)] }   { append outStr "$iclRtn" }
    if { [info exists Var(Fullname)] } { append outStr "$iclRtn" }
    if { [info exists Var(Domain)] }   { append outStr "$iclRtn" }

    if { [info exists Var(Where)] } {
        if { [llength $iclRtn] } {
            set file [lindex $iclRtn 0]
            set line [lindex $iclRtn 1]
            set text [listing::showLines $file $line 0]
            append outStr "$file $text"
        } else  { append outStr "$iclRtn" }
    }

    ;# more work needed to parse 'show -type <nid>' output
    if { [info exists Var(Type)] }   { append outStr "$iclRtn" }

    ;# an attributes was specified
    if { [info exists Var(Attributes)] }   { append outStr "$iclRtn" }

    ;#        append outStr "$iclRtn"
    return $outStr
}


;#  Format the ICL response into user readable text
;#
;#  ICL response format
;#    {{{<id> <number> { <data_list> }
;#        { {<threadID> <task/func> <file> <line> }* }} * }
;#
proc show::_formatMailbox { rtn } {

    # check for empty result and return text message
    ;#if {$rtn == "{}"} {return "no mailboxes allocated"}
    ;#if {$rtn == "{}"} {return "{}"}

    set text ""
    set textRtn ""
    foreach ele $rtn {
        set mbox       [lindex $ele 0]
        set nbr        [lindex $ele 1]
        set data       [lindex $ele 2]
        set threadInfo [lindex $ele 3]

        ;# append '#' to mailbox id, but not labels
        if { [string is integer -strict $mbox] } {
            set mbox "#$mbox"
        }
        if {$nbr == 0} {
            ;# no data on mailbox
            if {$threadInfo == ""} {
                set text "mailbox $mbox: data(0)"
            } else {
                ;# show waiting processes
                set first 1
                set text "mailbox $mbox: blocked threads:"
                foreach tlist $threadInfo {
                    foreach {tid name tfile tline} $tlist {
                        if {$first} {
                            append text " $tid"
                            set first 0
                        } else {
                            append text ", $tid"
                        }
                    }
                }
            }
        } else {
            set text "mailbox $mbox: data($nbr):"
            foreach d $data { append text " -->$d" }
        }
        ;# there could be multiple mailboxes
        if {$textRtn == ""} {
            set textRtn $text
        } else {
            append textRtn "\n$text"
        }
    }
    return [string trimright $textRtn]
}


;#  Format the ICL response into user readable text
;#
;#  ICL response format
;#  {{{<id> <keys> {{ <threadID> <func/task> <file> <line> } * }} * }
;#     {{} {{} {} {<tool>} {}} {} {}}}
proc show::_formatSemaphore { rtn } {

    # check for empty result and return text message
    if {$rtn == "{}"} {return "no semaphores allocated"}
    ;#if {$rtn == "{}"} {return "{}" }

    set text ""
    set textRtn ""
    foreach ele $rtn {
        set id         [lindex $ele 0]
        set key        [lindex $ele 1]
        set threadInfo [lindex $ele 2]

        ;# append '#' to semaphore id, but not labels
        if { [string is integer -strict $id] } {
            set id "#$id"
        }

        set text "semaphore $id: keys($key) "

        ;# add 'thread' information
        if { $threadInfo != "" } {
            append text "blocked threads:"
            set first 1
            foreach tlist $threadInfo {
                foreach {tid name tfile tline} $tlist {
                    if {$first} {
                        append text " $tid"
                        set first 0
                    } else {
                        append text ", $tid"
                    }
                }
            }
        }
        ;# there could be multiple semaphores
        if {$textRtn == ""} {
            set textRtn $text
        } else {
            append textRtn "\n$text"
        }
    }
    return [string trimright $textRtn]
}

proc show::_formatDescribeAll { rtn } {
    variable Var
    variable DescribeCfg

    set idx [string last "\n" $rtn]
    ;# the last line is for warning
    array set warnidx [string range $rtn $idx+1 end]
    if {[info exists warnidx(more)] && [set DescribeCfg(more) $warnidx(more)]} {
        puts "Warning: Returned result limit exceeded. Please use 'show -describe_all -more' to see more results."
    }
    if [info exists warnidx(warnDomain)] {
        if { $Var(DescribeAll) == "" } {
            synUtils::ucliMsgReportWarn "UCLI-SHOW-DESCRIBE-ALL-NYS" "" "the domain of current scope" ". The current supported domain is Verilog or SPICE" "Please use 'show -domain \[scope\]' to check the domain of current scope."
        } else {
            synUtils::ucliMsgReportWarn "UCLI-SHOW-DESCRIBE-ALL-NYS" " <object>" "the domain of object '$Var(DescribeAll)'" ". The current supported domain is Verilog or SPICE" "Please use 'show -domain <object>' to check the object's domain."
        }
    }
    if [info exists warnidx(warnSort)] {
        synUtils::ucliMsgReportWarn "UCLI-SHOW-DESCRIBE-ALL-NYS" " -sort <sort_type>" "the sort type 'declaration'" " and will be ignored. The current supported sort type is name, type or value" ""
    }
    if $idx==-1 { return "" }
    return [string range $rtn 0 $idx-1]
}

#-----------------------------------------------------------------
#  Man/help for 'show'
#-----------------------------------------------------------------

helpdoc set {synopsys::show} {
    brief    [show::_manShowText]
    usage    [show::_manShowUsage]
    examples [show::_manShowExamples]
    options  { subst }
}

;#  Callable from outside
;#  usage: show::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
;#       'full' gives long  description
proc show::help { {type text} } {
    set msg ""

    switch -glob -- $type {
        text { append msg  [_manShowText ] }
        info { append msg [_manShowInfo ] }
        full { append msg [_manShowFull ] }
        examples { append msg [_manShowExamples ] }
        default { append msg [_manShowInfo] }
    }
    return $msg
}

proc show::_manShowText { } {
    return "Display static/dynamic design information for a scope or object"
}

;#
;#  Return the valid options for the command '-info'
;#
proc show::_manShowInfo { } {

    set msg "[_manShowText]\n"
    append msg "usage: \n"
    append msg "[_manShowUsage]\n"
    return [string trim $msg]
}

proc show::_manShowUsage { } {
    append msg [_manShowObject]
    append msg [_manShowMailbox]
    append msg [_manShowSemaphore]
    append msg [_manShowRandomize]
    if [info exists synopsys::env(hasZebu)] { append msg [_manShowSimXL] }
    return [string trimright $msg]
}


;#
;#  Full help for show (help -full show)
;#
proc show::_manShowFull {} {
    set msg "[_manShowInfo]\n"
    append msg "\nExamples:\n"
    append msg "[_manShowExamples]"
    return $msg
}

;#
;#  Man for 'show -<object> -<atrribute> <mid>'
;#
proc show::_manShowObject {} {
    variable Object
    variable Attribute
    append msg "    show \[<nid>\] \[-<id>\] \[-<attribute>\] \[-radix <radix>\] \[-object_id\] \[-limit <limit>\] \[-frame <fid>\] \[-frameID\]\n"
    append msg "        where <nid> is a nested identifier (or hierarchical path name)\n"
    append msg "              <id> is any of '$Object'\n"
    append msg "              <attribute> is any of '[string tolower $Attribute]'\n"
    append msg "              <radix> is one of  \[ binary | decimal | octal | hexadecimal | symbolic \] \n"
    append msg "              <limit> is the number of objects displayed. Overrides 'config resultlimit'\n"
    append msg "              -object_id shows the object ID for each class variable.\n"
    append msg "              <fid> is the frame ID seen in the results of the UCLI 'stack' command\n"
    append msg "              -frameID lists the <fid> for every dynamic scope listed in the results of the 'show' command\n"
    return $msg
}

;#
;#  Man for 'show -mailbox <mid>'
;#
proc show::_manShowMailbox {} {
    variable _ICL

    if { ! [synUtils::checkSupported mailbox _ICL] } { return }
    set msg "    show -mailbox \[<mid>\] \n"
    append msg "        where 'mid' is a mailbox ID\n"
    return $msg
}


;#
;#  Man for 'show -semaphore <sid>'
;#
proc show::_manShowSemaphore {} {
    variable _ICL

    if { ! [synUtils::checkSupported semaphore _ICL] } { return }
    set msg "    show -semaphore \[<sid>\] \n"
    append msg "        where 'sid' is a semaphore ID\n"
    return $msg
}

;#
;#  Man for 'show -randomize'
;#
proc show::_manShowRandomize {} {

    set msg "    show -randomize\n"
    append msg "        Return the current serial number of randomize call\n"
    set msg "    show -re_randomize\n"
    append msg "        Equivalent to 'step -solver -re_randomize -dist_num 1'\n"
    return $msg
}

proc show::_manShowSimXL {} {

    set msg    "    These options only apply to simXL HW part:\n"
    append msg "        show -depositable\n"
    append msg "            Return a list of objects supporting 'force -deposit'\n"
    append msg "        show -freezable\n"
    append msg "            Return a list of objects supporting 'force -freeze'\n"
    append msg "        show -width\n"
    append msg "            Return the width of the signal\n"
    return $msg
}

;#
;#  Show examples
;#
proc show::_manShowExamples {} {
    variable Object

    set prompt [help::getPrompt]

    foreach item $Object { append objList "-$item " }
    append msg "$prompt" "show  ;# equal to 'show $objList \[scope\]'\n"
    append msg "mac_func\n"
    append msg "clock0\n"
    append msg "loops\n"
    append msg "$prompt" "show -scopes -type  ;# show declared scopes\n"
    append msg "mac_func  {INSTANCE mac_func function} \n"
    append msg "coefs_begin  {INSTANCE coefs_begin named_block} \n"

    append msg [_manShowExamplesMailbox]
    append msg [_manShowExamplesSemaphore]

    return $msg
}


;#
;#  Show Mailbox examples
;#
proc show::_manShowExamplesMailbox { {prompt "ucli% " } } {
    variable _ICL

    if { ! [synUtils::checkSupported mailbox _ICL] } { return }
    append msg "$prompt" "show -mailbox \n"
    append msg "mailbox 1 :  data available: 0 \n"
    append msg "  data: NONE \n"
    append msg "  blocked threads: \n"
    append msg "    3: P.t2.unnamed\$\$_10 thread_mbox.vr, 32 \n"
    append msg "    4: P.t3.unnamed\$\$_11 thread_mbox.vr, 39 \n"

    return $msg
}

;#
;#  Show Semaphore examples
;#
proc show::_manShowExamplesSemaphore { {prompt  "ucli% " } } {
    variable _ICL

    if { ! [synUtils::checkSupported semaphore _ICL] } { return }
    append msg "$prompt" "show -semaphore \n"
    append msg "semaphore 1 :  keys available: 5 \n"
    append msg "  blocked threads: \n"
    append msg "    3: P.t2.unnamed\$\$_10 thread_sem.vr, 27 \n"
    append msg "    4: P.t3.unnamed\$\$_11 thread_sem.vr, 33 \n"
    return $msg
}

;#
;#  Man for 'show -value [<nid>] [-radix <radix>]'
;#
proc show::_manShowValueRadix { } {
    variable Radix

    set msg    "usage: show -value \[<id>\] \[-radix <radix>\] \[-current\]\n"
    append msg "       return the value of a nested identifier\n"
    append msg "       using the specified radix (one of $Radix)\n"
    append msg "       -current works only for AMS node, not present shows voltage value\n"
    return $msg
}

;#-----------------------------------------------------------------
;# Depricated below here
;#-----------------------------------------------------------------
;#  Man for 'show' Info
proc show::_manShowInfoFull {} {
    set msg "Show information for an instances or variable\n"
    append msg "Possible information to display is:\n"
    append msg "show -instances <nid>\n"
    append msg "show -scopes <nid>\n"
    append msg "show -signals <nid>\n"
    append msg "show -variables <nid>\n"
    append msg "show -ports <nid>\n"
    append msg "show -fullname <nid>\n"
    append msg "show -parent <nid>\n"
    append msg "show -type <nid>\n"
    append msg "show -where <nid>\n"
    append msg "show -domain <nid>\n"
    append msg "show -value <nid> -radix <radix> \[-current\]\n"
    if [info exists synopsys::env(hasZebu)] {
        append msg "show -depositable\n"
        append msg "show -freezable\n"
    }

    return $msg
}

;#
;#  Man for 'show' command
;#  type = [ <object> all ]
;#
proc show::_manShow { { type all } } {
    set msg ""

    switch -glob -- $type {
        assert   { set msg [_manShowAssert]}
        domain   { set msg [_manShowDomain]}
        event   { set msg [_manShowEvent]}
        full* { set msg [_manShowFullname]}
        instances { set msg [_manShowObject instances]}
        parent { set msg [_manShowParent]}
        po* { set msg [_manShowObject ports]}
        s* { set msg [_manShowObject signals]}
        type { set msg [_manShowType ] }
        variables { set msg [_manShowObject variables]}
        where { set msg [_manShowWhere ] }
        value { set msg [_manShowValueRadix]}
        radix { set msg [_manShowValueRadix]}
        all -
        default {
            append msg [_manShowInfo]
        }
    }
    return $msg
}


;#
;#  Return one line description of command
;#
proc show::_manShowInfoDepricated {} {
    variable ShowOptions

    set str ""
    foreach i $ShowOptions {
        append str "$i | "
    }
    set str [string trimrigh $str " | "]
    set msg "show -\[ $str  \] <nid>\n"
    append msg "    Obtain detailed information for a nested identifer\n"
    return $msg
}

;#
;#  Man for 'show  -<OBJECT> <nid>'
;#
;#    proc show::_manShowObject { type } {
;#        set type [string trimright $type "s"]
;#        set msg    "usage: show -$type <nid>\n"
;#        append msg "       return $type information for the nested identifier\n"
;#        return $msg
;#    }


;#  OVA extension
;#
;#  Man for 'show -assert <nid>'
;#
proc show::_manShowAssert { } {
    set msg    "usage: show -assert <nid>\n"
    append msg "       returns the list of all assertions in the given instance\n"
    return $msg
}


;#  OVA extension
;#
;#  Man for 'show -events <nid>'
;#
proc show::_manShowEvent { } {
    set msg    "usage: show -events <assertion>\n"
    append msg "       returns all the events/properties/sequences used by an assertion\n"
    return $msg
}



;#
;#
;#  Man for 'show -fullname <nid>'
;#
proc show::_manShowFullname { } {
    set msg    "usage: show -fullname <nid>\n"
    append msg "       returns the full hierarchical path name\n"
    return $msg
}

;#
;#  Man for 'show -domain <nid>'
;#
proc show::_manShowDomain { } {
    set msg    "usage: show -domain <nid>\n"
    append msg "       return the language domain of the nested identifier\n"
    return $msg
}

;#
;#  Man for 'show -parent <nid>'
;#
proc show::_manShowParent { } {
    set msg    "usage: show -parent <nid>\n"
    append msg "       return the parent of the nested identifier\n"
    return $msg
}

;#
;#  Man for 'show -type <nid>'
;#
proc show::_manShowType { } {
    set msg    "usage: show -type <nid>\n"
    append msg "       return the type of the nested identifier\n"
    return $msg
}

;#
;#  Man for 'show -where <nid>'
;#
proc show::_manShowWhere { } {
    set msg    "usage: show -where <nid>\n"
    append msg "       return the file and line for the instantiation/declaration of the nested identifier\n"
    return $msg
}


;#
;#  Man for 'show'
;#
proc show::_manShowAll { } {
    variable ShowOptions
    set msg ""

    foreach type $ShowOptions {
        append msg [_manShowObject $type]
    }
    append msg [_manShowFullname]
    append msg [_manShowDomain]
    append msg [_manShowParent]
    append msg [_manShowWhere]
    append msg [_manShowType]

    return $msg
}
