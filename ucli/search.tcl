#
#    Copyright (c) 2004 Synopsys...
#
#
#    File:    search.tcl
#    Summary: Synopsys search package
#             Routines support the commands
#             For example:
#                    search
#
#    NOTE:
#
#    Author: Guoying Jin

package require Tcl 8.3

package provide search 1.0


;#
;#  Extend the 'synopsys' package to support 'search'
;#
namespace eval synopsys {

    proc search { args } {
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "search" ]
        if {$validState != "OK" } {
            return -code error $validState
        }
        # Ensure that a <cmdName> was specified
        if { $args == "" } {
            ;#At least one argument expected to 'search'
            return -code error [synUtils::ucliMsgReport UCLI-080 one search search]
        }

        if [synUtils::matches "-help" $args] {
            return [help synopsys::search]
        }

        register::preExists "synopsys::search" [list $args]

        # parse command and options
        eval search::_parseOptions $args

        # issue the command
        set rtn [ eval search::_issueICL ]

        register::postExists "synopsys::search" $rtn [list $args]

        return  $rtn
    }
}


;# -----------------------------------------------------------
;#  Search namespace
;# -----------------------------------------------------------

namespace eval search {

    variable Var     ;# array containing args from cmd line
    variable _ICL

    # Fill ICL supported  -- match cmd options with ICL
    array set _ICL { search    _icl_search }

    # debug variables
    variable _fTrace 0
}

;# -----------------------------------------------------------
;#  Search initialization routines
;# -----------------------------------------------------------

proc search::_init { } { }
namespace eval search { _init }   ;# force initial settings


;# -----------------------------------------------------------
;#  Search procedures
;# -----------------------------------------------------------
proc search::_parseOptions { args } {
    variable Var

    array unset Var
    set type ""
    set Var(Objects) {}

    set argCount [ llength $args ]
    for { set idx 0 } { $idx < $argCount } { incr idx } {
        set flag [lindex $args $idx]
        switch -glob -- $flag {
            -d* {
                if { [synUtils::matches "-depth" $flag] } {
                    if { [info exists Var(Depth)] } {
                        ;#Multiple flag useage
                        return -code error [synUtils::ucliMsgReport UCLI-002 "-depth" ]
                    }
                    set Var(Depth) [getNextArg $idx $argCount $args]
                    if { [regexp {^[0-9]+$} $Var(Depth)] == 0 } {
                        set var $Var(Depth)
                        array unset Var Depth
                        return -code error [synUtils::ucliMsgReport UCLI-001 "-depth" $var "a positive integer" search]
                    }
                    incr idx   ;# correctly got next element; ok to advance
                } else {
                    set type Info; break
                }
            }
            -i* {
                if { [synUtils::matches "-in" $flag] } {
                    if { [lsearch -exact $Var(Objects) "PortsIn" ] == -1 && \
                                [lsearch -exact $Var(Objects) "Ports" ] == -1 } {
                        lappend Var(Objects) "PortsIn"
                    }
                } elseif { [synUtils::matches "-inout" $flag] } {
                    if { [lsearch -exact $Var(Objects) "PortsInOut" ] == -1 && \
                                [lsearch -exact $Var(Objects) "Ports" ] == -1 } {
                        lappend Var(Objects) "PortsInOut"
                    }
                } elseif { [synUtils::matches "-instances" $flag] } {
                    if { [lsearch -exact $Var(Objects) "Instances" ] == -1 } {
                        lappend Var(Objects) "Instances"
                    }
                } else {
                set type Info; break }
            }
            -m* {
                if { [synUtils::matches "-module" $flag] } {
                    if { [info exists Var(DefName)] } {
                        ;#Multiple flag useage
                        return -code error [synUtils::ucliMsgReport UCLI-002 "-module" ]
                    }
                    set Var(DefName) [getNextArg $idx $argCount $args]
                    if { $Var(DefName) == "" } {
                        array unset Var DefName
                        return -code error [synUtils::ucliMsgReport UCLI-001 "-module" "" "module name" search]
                    }
                    incr idx   ;# correctly got next element; ok to advance
                } else {
                set type Info; break }
            }
            -o* {
                if { [synUtils::matches "-out" $flag] } {
                    if { [lsearch -exact $Var(Objects) "PortsOut" ] == -1 && \
                                [lsearch -exact $Var(Objects) "Ports" ] == -1 } {
                        lappend Var(Objects) "PortsOut"
                    }
                } else {
                set type Info; break }
            }
            -p* {
                if { [synUtils::matches "-ports" $flag] } {
                    if { [lsearch -exact $Var(Objects) "Ports" ] == -1 } {
                        set ix [lsearch -exact $Var(Objects) "PortsIn" ]
                        if { $ix >= 0 } {
                            set Var(Objects) [lreplace $Var(Objects) $ix $ix]
                        }
                        set ix [lsearch -exact $Var(Objects) "PortsInOut" ]
                        if { $ix >= 0 } {
                            set Var(Objects) [lreplace $Var(Objects) $ix $ix]
                        }
                        set ix [lsearch -exact $Var(Objects) "PortsOut" ]
                        if { $ix >= 0 } {
                            set Var(Objects) [lreplace $Var(Objects) $ix $ix]
                        }
                        lappend Var(Objects) "Ports"
                    }
                } else {
                set type Info; break }
            }
            -s* {
                if { [synUtils::matches "-scope" $flag] } {
                    if { [info exists Var(Scope)] } {
                        ;#Multiple flag useage
                        return -code error [synUtils::ucliMsgReport UCLI-002 "-scope" ]
                    }
                    set Var(Scope) [getNextArg $idx $argCount $args]
                    if { $Var(Scope) == "" } {
                        return -code error [synUtils::ucliMsgReport UCLI-001 "-scope" "" "scope name" search]
                    }
                    incr idx   ;# correctly got next element; ok to advance
                } elseif { [synUtils::matches "-signals" $flag] } {
                    if { [lsearch -exact $Var(Objects) "Signals" ] == -1 } {
                        lappend Var(Objects) "Signals"
                    }
                } else {
                set type Info; break }
            }
            -v* {
                if  { [synUtils::matches "-variables" $flag] } {
                    if { [lsearch -exact $Var(Objects) "Variables" ] == -1 } {
                        lappend Var(Objects) "Variables"
                    }
                } else {
                set type Info; break }
            }
            -l* {
                if  { [synUtils::matches "-limit" $flag] } {
                    if { [info exists Var(resultlimit)] } {
                        ;#Multiple flag useage
                        return -code error [synUtils::ucliMsgReport UCLI-002 "-limit" ]
                    }
                    set Var(resultlimit) [getNextArg $idx $argCount $args]
                    if { [regexp {^[0-9]+$} $Var(resultlimit)] == 0 } {
                        set var $Var(resultlimit)
                        array unset Var resultlimit
                        return -code error [synUtils::ucliMsgReport UCLI-001 "-depth" $var "positive integer" search]
                    }
                    incr idx
                } else {
                    set type Info; break
                }
            }
            -* { set type Info }
            default {
                lappend Var(Nid) $flag ;#multi patterns are allowed
                ;#puts "add $flag in {$Var(Nid)}"
            }
        }
    }

    # test for errors
    if { [string length $type] } {
        ;#Unknown flag or misspelled flag
        return -code error [synUtils::ucliMsgReport UCLI-003 $flag search ]
    }

    if { [info exists Var(Nid)] } {
        ;# remove trailing newline
        regsub {\n$} $Var(Nid) {} Var(Nid)
    } else {
        append Var(Nid) "*"
    }

    # verify legal argument combination
    return [ _verifyArgCombo ]
}

proc search::getNextArg { idx arglen argsList } {
    ;# there isn't another argument specified
    if { $arglen <= [expr $idx + 1] } { return }

    incr idx;
    set element [lindex $argsList $idx]
    # return empty string if next arg starts with das '-'
    if { [string equal -length 1  $element "-"] } {return}

    ;#puts "ELEMENT is '$element'"
    return $element
}

proc search::_verifyArgCombo { } {
    variable Var

    ;#puts "NID is '[array get Var Nid]'"
    ;#puts "length  of NID is '[llength $Var(Nid)]'"
    set Var(Objects) [lsort $Var(Objects)]
    set ix [lsearch -exact $Var(Objects) "PortsIn" ]
    ;#puts "$ix of [llength $Var(Objects)]"
    if { $ix >= 0 && [expr $ix+2] < [llength $Var(Objects)] && \
                [lindex $Var(Objects) [expr $ix+1]] == "PortsInOut" && \
                [lindex $Var(Objects) [expr $ix+2]] == "PortsOut" } {
        ;#puts "$Var(Objects)"
        set Var(Objects) [lreplace $Var(Objects) $ix [expr $ix+2]]
        lappend Var(Objects) "Ports"
    }

    ;#    foreach ob $Var(Objects) {
    ;#puts "$ob"
    ;#    }

    return
}

proc search::_issueICL { } {
    variable Var

    if { [info exists Var(resultlimit)] } {
        set resultlimit $Var(resultlimit)
    } else {
        if {[catch {config::getEntry resultlimit} resultlimit]} { set resultlimit "1024" }
    }

    if { [info exists Var(Depth)] } {
        set depth $Var(Depth)
    } else {
        set depth "0"
    }

    if { [info exists Var(Scope)] } {
        set scope1 $Var(Scope)
    } else { set scope1 ""}

    if { [info exists Var(DefName)] } {
        set defname $Var(DefName)
    } else { set defname ""}

    set iclRtn ""
    set rstnum 0
    foreach pattern $Var(Nid) {

        set limit [ expr $resultlimit - $rstnum ]
        if {$limit <= 0} break;

        ;# call to ucliGUI::checkPPDesignator sets designator in PP mode, which is needed for getting right scope/frame/thread.
        set pattern_nid [ucliGUI::checkPPDesignator $pattern]
        set frame  [synEnv::getValue frame]
        set thread [synEnv::getValue thread]
        set scope [synEnv::getValue scope]


        append iclRtn [synUtils::sendTool2 _icl_search $pattern_nid $scope $frame $thread $scope1 $depth $defname $limit "$Var(Objects)"]
        set rstnum [llength [split $iclRtn \n]]
        if { $rstnum > 0 } { set rstnum [expr $rstnum - 1]}
    }

    ;# remove trailing newline
    regsub {\n$} $iclRtn {} iclRtn
    set resultLimitMsg on
    if {[catch {config::getEntry resultlimitmsg} resultLimitMsg]} { set resultLimitMsg "on" }

    if { ![info exists Var(resultlimit)] && $rstnum==$resultlimit && [string equal $resultLimitMsg "on"] } {
        puts "Warning: The number of results has reached the maximum ($resultlimit). More results are omitted."
    }

    if { $rstnum == 0 } return "";

    set sortedList [lsort -dictionary [split $iclRtn \n]]
    ;#puts "sorted:$sortedList"
    set iclRtn [lindex $sortedList 0]
    set prev "$iclRtn"
    append myIclRtn "{" $iclRtn "}"
    for {set i 1} {$i < $rstnum} {incr i} {
        set curr [lindex $sortedList $i]
        ;#puts "p: $prev\t\t\t\t c: $curr"
        if {[string compare $prev $curr] != 0} {
            append iclRtn "\n" $curr
            append myIclRtn "\n" "{" $curr "}"
            set prev "$curr"
        }
    }
    return $myIclRtn
    #return $iclRtn
}

;#-------------------------------------------------------------------
;#  Man/help for 'search'
;#-------------------------------------------------------------------

helpdoc set {synopsys::search} {
    brief    [search::_manSearchText]
    usage    [search::_manSearchBase]
    examples [search::_manSearchExamples]
    options  { subst }
}

;#  Callable from outside
;#  usage: search::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
;#       'full' gives long  description
proc search::help { {type text} } {
    set msg ""
    switch -glob -- $type {
        text { append msg [_manSearchText ] }
        info { append msg [_manSearchInfo ] }
        full { append msg [_manSearchFull ] }
        examples { append msg [_manSearchExamples ] }
        default { append msg [_manSearchInfo] }
    }
    return $msg
}

proc search::_manSearchText { } {
    return "Search for design objects whose names match pattern specified"
}

;#
;#  Return the valid options for the command '-info'
;#
proc search::_manSearchInfo { } {
    set msg "[_manSearchText]\n"
    append msg "usage:\n"
    append msg "[_manSearchBase]\n"
    return [string trim $msg]
}

proc search::_manSearchBase { } {
    variable _ICL

    ;#if { ! [synUtils::checkSupported search  _ICL] } { return }
    set    msg "    search \[-<filter>\] \[-scope <scope>\] \[-depth <level>\] \[-module <module_pattern>\] \[-limit <limit>\] \[<name_pattern>\]\n"
    append msg "        where <filter> is any of \"in inout out ports instances signals variables\"\n"
    append msg "              <scope> is the starting scope to search, default is current scope\n"
    append msg "              <level> is the number of scope levels to search, default is 0 (search all hierarchies)\n"
    append msg "              <module_pattern> is the module name to search, which can have '*' or '?' for pattern matching\n"
    append msg "              <limit> is the limits for maximum matched items\n"
    append msg "              <name_pattern> is the name to search, which can have '*' or '?' for pattern matching"
    return $msg
}

proc search::_manSearchFull { } {
    set msg "[_manSearchInfo]\n"
    append msg "\nExamples:\n"
    append msg "[_manSearchExamples]"
    return $msg
}

proc search::_manSearchExamples { } {
    set prompt [help::getPrompt]
    append msg "$prompt" "search foo*\n    Search matches for object foo* starting from current scope and finishing until last depth\n"
    append msg "$prompt" "search -depth 0 foo\n    Search object foo starting from current scope and recursing from there till last depth; By default the -depth level is 0, which means search all the way to the end\n"
    append msg "$prompt" "search -depth 1 foo\n    Search object foo in the current scope only\n"
    append msg "$prompt" "search -depth 2 -scope /a/b foo\n    Search object foo starting from /a/b for two levels down\n"
    append msg "$prompt" "search -ports foo*\n    Search objects that match foo* which are ports of any direction\n"
    append msg "$prompt" "search ../foo*\n    Search matches for objects foo* in up scope\n"
    append msg "$prompt" "search sc*/foo*\n    Search matches for objects foo* in scopes sc* which are in current scope\n"
    append msg "$prompt" "search ../* -inout -signals\n    Search matches for all ports with inout direction and all signals in up scope\n"
    append msg "$prompt" "search -variables -instances -depth 1\n    Search matches for all variables and instances in current scope\n"
    return $msg
}
