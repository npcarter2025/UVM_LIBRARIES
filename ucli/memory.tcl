#
#    Copyright (c) 2004 Synopsys...
#
#
#    File:    memory.tcl
#    Summary: Synopsys memory read/write package
#             Routines associated with read or write memory for a variable
#             usage:
#                 synopsys::memory -read <nid> -file fileName [-radix <radix>] [-start start_address] [-end end_address]
#                 synopsys::memory -read <nid> -fill <0|1|x|X|z|Z> [-start start_address] [-end end_address]
#                 synopsys::memory -write <nid> -file fileName [-radix <radix>] [-start start_address] [-end end_address]
#             For example:
#                 synopsys::memory -read foo -file mem.dat
#                 synopsys::memory -write foo -radix [binary | octal | hex | decimal | symbolic]
#                 synopsys::memory -write foo -radix [binary | octal | hex | decimal | symbolic][-start 1] [-end 15]
#
#    Author: Xiaogang Li

package require Tcl 8.3

package provide memory 1.0

;#
;#  Extend the 'synopsys' package to support 'mem read/write'
;#
namespace eval synopsys {

    proc memory { args } {
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "memory" ]
        if {$validState != "OK" } {
            return -code error $validState
        }
        #  Ensure that a <nid> was specified
        if { $args == "" } {
            ;#At least one argument expected to 'memory
            return -code error [synUtils::ucliMsgReport UCLI-080 one memory memory]
        }

        if {[synUtils::matches "-help" $args] } {
            return [help synopsys::memory]
        }

        register::preExists "synopsys::memory" [list $args]

        # parse command and options
        eval readwritemem::_parseOptions $args

        # send ICL to the tool and get a tool response
        set iclRtn [ readwritemem::_issueICL]

        register::postExists "synopsys::memory" $iclRtn [list $args]

        # format output
        return [ readwritemem::_formatOutput $iclRtn ]
    }

}  ;# end of namespace


;# -----------------------------------------------------------
;#  Readmem namespace
;# -----------------------------------------------------------

namespace eval readwritemem {

    variable Var          ;# array containing args from cmd line
    variable File     ;# array containing file name
    variable Fill     ;# array containing memory's initial value
    variable Radix        ;# array containing valid radix
    variable Type          ;# array containing valid type
    variable isWriteMode 0

    set Radix { binary decimal octal hexadecimal symbolic }
    set Type { verilog vhdl }

    # debug variables
    variable _gtTrace    0
}

;# -----------------------------------------------------------
;#  memory initialization routines
;# -----------------------------------------------------------
proc readwritemem::_init { } {

}

namespace eval readwritemem { _init }   ;# force initial settings

;# -----------------------------------------------------------
;#  memory procedures
;# -----------------------------------------------------------


;#
;#  Parse the arguments to 'synopsys::memory'
;#  Store the information in the 'Var' array
;#
proc readwritemem::_parseOptions { args } {
    variable Var
    variable isWriteMode

    array unset Var
    set type ""

    set argCount [ llength $args ]
    for { set idx 0 } {$idx < $argCount} { incr idx } {
        set flag [lindex $args $idx]
        switch -glob -- $flag {
            -re* {
                if { ![synUtils::matches "-read" $flag]} {
                set type read; break }
                set isWriteMode 0
                incr idx; set Var(Nid) [lindex $args $idx]
            }
            -w* {
                if { ![synUtils::matches "-write" $flag]} {
                set type write; break }
                set isWriteMode 1
                incr idx; set Var(Nid) [lindex $args $idx]
            }
            -ra* {
                if { ![synUtils::matches "-radix" $flag]} {
                set type radix; break }
                incr idx; set Var(Radix) [lindex $args $idx]
            }
            -f* {
                if { ![string compare "-file" $flag]} {
                    incr idx; set Var(File) [lindex $args $idx]
                } elseif { ![string compare "-fill" $flag]} {
                    incr idx; set Var(Fill) [lindex $args $idx]
                } else {
                    set type file; break
                }
            }
            -size {
                if [info exists synopsys::env(hasZebu)] {
                    if { $argCount == 2 } {
                        if { $idx == 0 } {
                            set ele [lindex $args [incr idx]]
                            if [string equal -length 1 $ele "-"] {
                                return -code error [synUtils::ucliMsgReport UCLI-021 "memory $flag" memory]
                            } else { set Var(Size) $ele; break }
                        } else {
                            if [info exists Var(Nid)] { set Var(Size) $Var(Nid)
                            } else { return -code error [synUtils::ucliMsgReport UCLI-021 "memory $flag" memory] }
                        }
                    } else {
                        return -code error [synUtils::ucliMsgReport UCLI-060 $flag memory]
                    }
                } else {
                    set type startaddr; break
                }
            }
            -s* {
                if { ![synUtils::matches "-start" $flag]} {
                set type startaddr; break }
                incr idx; set Var(Start) [lindex $args $idx]
            }
            -empty {
                if [info exists synopsys::env(hasZebu)] {
                    if { $argCount == 1 }  {
                        set Var(Empty) 1; break
                    } else {
                        return -code error [synUtils::ucliMsgReport UCLI-060 $flag memory]
                    }
                } else {
                    set type endaddr; break
                }
            }
            -erase {
                if [info exists synopsys::env(hasZebu)] {
                    if { $argCount == 2 } {
                        if { $idx == 0 } {
                            set ele [lindex $args [incr idx]]
                            if [string equal -length 1 $ele "-"] {
                                return -code error [synUtils::ucliMsgReport UCLI-021 "memory $flag" memory]
                            } else { set Var(Erase) $ele; break }
                        } else {
                            if [info exists Var(Nid)] { set Var(Erase) $Var(Nid)
                            } else { return -code error [synUtils::ucliMsgReport UCLI-021 "memory $flag" memory] }

                        }
                    } else {
                        return -code error [synUtils::ucliMsgReport UCLI-060 $flag memory]
                    }
                } else {
                    set type endaddr; break
                }
            }
            -e* {
                if { ![synUtils::matches "-end" $flag]} {
                set type endaddr; break }
                incr idx; set Var(End) [lindex $args $idx]
            }
            -t* {
                if { ![synUtils::matches "-type" $flag]} {
                set type type; break }
                incr idx; set Var(Type) [lindex $args $idx]
            }
            -list {
                if [info exists synopsys::env(hasZebu)] {
                    if { $argCount == 1 }  {
                        set Var(List) 1; break
                    } else {
                        return -code error [synUtils::ucliMsgReport UCLI-060 $flag memory]
                    }
                } else {
                    set type all; break
                }
            }
            -* {
                set type all; break
            }
            default {
                if { [info exists Var(Nid)] } {
                    return -code error [synUtils::ucliMsgReport UCLI-067 memory memory]
                }
                set Var(Nid) $flag
            }
        }
    }

    # test for errors
    if [ string length $type] {
        return -code error [synUtils::ucliMsgReport UCLI-003 $flag memory]
    }

    # verify legal argument combinations
    return [ _verifyArgCombo $isWriteMode ]
}


;#
;#  Verify that if any argument combinations were specified
;#  that they form a legal set
;#
proc readwritemem::_verifyArgCombo { isWriteMode } {
    variable Var

    if [info exists synopsys::env(hasZebu)] {
        if { [info exists Var(Empty)] || [info exists Var(Erase)] || [info exists Var(Size)] || [info exists Var(List)] } { return }
    }
    ;#  a nid must have been passed in
    if { ! [info exists Var(Nid)] } {
        ;#Need nested identifier
        return -code error [synUtils::ucliMsgReport UCLI-068 memory memory]
    }

    if { [info exists Var(Fill)] } {
        ;# only work with -read without -file <filename> and without -radix <radix>
        if { $isWriteMode || [info exists Var(File)] || [info exists Var(Radix)] } {
            return -code error [synUtils::ucliMsgReport UCLI-060 "-fill" memory]
        }
        ;# -fill <0/1/x/X/z/Z>
        if {[string compare $Var(Fill) "0"] &&
            [string compare $Var(Fill) "1"] &&
            [string compare $Var(Fill) "x"] &&
            [string compare $Var(Fill) "X"] &&
            [string compare $Var(Fill) "z"] &&
            [string compare $Var(Fill) "Z"]} {
            return -code error [synUtils::ucliMsgReport UCLI-001 "-fill" $Var(Fill) "0, 1, x, X, z, or Z" memory]
        }
    } elseif { ! [info exists Var(File)] || $Var(File) == "" } {
        ;#  a file name must have been passed in, if no -fill <0/1/x/X/z/Z>
        return -code error [synUtils::ucliMsgReport UCLI-001 "-file" null "<filename>" memory]
    }

    # 'memory -read ... -radix [ binary | octal | hexadecimal | decimal | symbolic]'
    if { [info exists Var(Radix)] } {
        set radix [ _isLegalRadix $Var(Radix) $isWriteMode ]
    }
    if { [info exists Var(Type)] } {
        set type [ _isLegalType $Var(Type) ]
    }
    # Verilog only support hex and binary file format
    if { [info exists Var(Type)] && [info exists Var(Radix)] && ![string compare $type "verilog"] } {
        if { [string compare $Var(Radix) "binary"] && [string compare $Var(Radix) "hexadecimal"] } {
            return -code error [synUtils::ucliMsgReport UCLI-001 "-radix" $Var(Radix) "hex or binary" memory]
        }
    }
    return
}


;#
;#  check that a valid radix was specified
;#
proc readwritemem::_isLegalRadix { radixIn isWriteMode } {
    variable Radix
    variable Var

    set radixIn [ string tolower $radixIn ]
    set radixFull [ _matchRadix $radixIn $isWriteMode ]  ;# expand text

    set Var(Radix) $radixFull   ;# store away full option for ICL
    return
}


;#
;#  Match the string passed in the list of valid radix.
;#  If a match found return the full radix text
;#  else return an error
;#
proc readwritemem::_matchRadix { radixGiven isWriteMode } {
    variable Radix
    foreach legalRadix $Radix {
        if { [synUtils::matches $legalRadix $radixGiven] } {
            return $legalRadix
        }
    }
    return -code error [synUtils::ucliMsgReport UCLI-001 "-radix" $radixGiven "'binary or decimal or octal or hexadecimal or symbolic'" memory]
}

;#
;#  Match the string passed in the list of valid type.
;#
proc readwritemem::_isLegalType { typeIn } {
    variable Var
    variable Type
    set typeIn [ string tolower $typeIn ]
    foreach legalType $Type {
        if {[synUtils::matches $legalType $typeIn]} {
            set Var(Type) $legalType
            return $legalType
        }
    }
    return -code error [synUtils::ucliMsgReport UCLI-001 "-type" $typeIn "'verilog or vhdl'" memory]
}


;#
;#  Issue the correct ICL command given the arguments specified
;#
proc readwritemem::_issueICL { } {
    variable Var
    variable _gtTrace
    variable isWriteMode

    set scope [ synEnv::getValue scope ]

    if [info exists synopsys::env(hasZebu)] {
        if [info exists Var(Size)] { return [synUtils::sendTool2 _icl_simxlzebu_memorySize $Var(Size) $scope] }
        if [info exists Var(Empty)] { return [synUtils::sendTool2 _icl_simxlzebu_memoryEmpty] }
        if [info exists Var(Erase)] { return [synUtils::sendTool2 _icl_simxlzebu_memoryErase $Var(Erase)] }
        if [info exists Var(List)] { return [synUtils::sendTool2 _icl_simxlzebu_memoryList] }
    }

    set startaddr ""
    set endaddr ""
    set type    ""
    set radix "hexadecimal" ;# default radix of read/write mem

    # use the radix specified to this 'memory -read' (if one exists)
    if { [ info exists Var(Radix) ] } { set radix $Var(Radix) }

    set frame [ synEnv::getValue frame ]
    set thread [ synEnv::getValue thread ]

    if { [ info exists Var(File) ] } { set filename  $Var(File) }
    if { [ info exists Var(Start) ] } { set startaddr $Var(Start) }
    if { [ info exists Var(End) ] } { set endaddr $Var(End) }
    if { [ info exists Var(Type)]} { set type $Var(Type) }

    if { 0 == $isWriteMode } {
        if { [ info exists Var(Fill) ] } {
            return [ synUtils::sendTool2 _icl_memoryInit \
                    $Var(Nid) $scope $frame $thread [string toupper $Var(Fill)] $startaddr $endaddr]
        }
        set cmd _icl_memoryRead
    } else {
        set cmd _icl_memoryWrite
    }
    set iclRtn [ synUtils::sendTool2 $cmd \
            $Var(Nid) $scope $frame $thread $filename $radix $startaddr $endaddr $type]

    return $iclRtn
}


;#
;#  Format the output
;#
proc readwritemem::_formatOutput { iclRtn } {

    # check for error and return 'nice' message
    ;#        if {$iclRtn==""} { return [list $iclRtn] }

    return $iclRtn
}


;#-------------------------------------------------------------------
;#  Man/help for 'memory'
;#-------------------------------------------------------------------

helpdoc set {synopsys::memory} {
    brief    [readwritemem::_manMemoryText]
    usage    [readwritemem::_manMemoryUsage]
    examples [readwritemem::_manMemoryExamples]
    options  { subst }
}

;#  Callable from outside
;#  usage: memory::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
;#       'full' gives long  description
proc readwritemem::help { {type text} } {
    set msg ""

    switch -glob -- $type {
        text { append msg  [_manMemoryText ] }
        info { append msg [_manMemoryInfo ] }
        full { append msg [_manMemoryFull ] }
        default { append msg [_manMemoryInfo] }
    }
    return $msg
}

proc readwritemem::_manMemoryText { } {
    return "Load/write memory values from/to files, or initialize memory with given value"
}

;#
;#  Return the valid options for the command '-info'
;#
proc readwritemem::_manMemoryInfo { } {
    set msg "[_manMemoryText]\n"
    append msg "usage: \n"
    append msg "[_manMemoryUsage]"
    return [string trim $msg]
}

proc readwritemem::_manMemoryUsage { } {
    append msg "    memory                  ;# load/write memory values from/to files\n"
    append msg "    memory -read|-write <nid> -file fname \[-radix radix\] \[-start start_address\] \[-end end_address\] \[-type verilog|VHDL\]\n"
    append msg "       -type verilog must be used when reading a Verilog format file into VHDL memory\n"
    append msg "       where <nid> is a nested identifier\n"
    append msg "    memory -read <nid> -fill <0|1|x|X|z|Z> \[-start start_address\] \[-end end_address\]\n"
    if [info exists synopsys::env(hasZebu)] { append msg [_manReadWriteMemSimXL] } 
    return [string trimright $msg]
}

;#
;#  Full help for memory (help -full memory)
;#
proc readwritemem::_manMemoryFull {} {
    set msg "[_manMemoryInfo]\n"
    append msg "\nExamples:\n"
    append msg "[_manMemoryExamples]"
    return $msg
}

;#
;# memory examples
;#
proc readwritemem::_manMemoryExamples {} {
    variable _ICL

    set prompt [help::getPrompt]

    append msg "$prompt" "memory -read signal_mem  -file 1.mem -radix b\n"
    append msg "$prompt" "memory -read signal_mem  -file 1.mem -radix b -start 1 -end 6\n"
    append msg "$prompt" "memory -write signal_mem  -file 1.mem -radix h\n"
    append msg "$prompt" "memory -write signal_mem  -file 1.mem -radix h -start 1 -end 8\n"

    return $msg
}

proc readwritemem::_manReadWriteMemInfo {} {
    set msg "Obtain the value of a memory from a file\n"
    return $msg
}


;#
;#  Man for 'memory -read'
;#
proc readwritemem::_manReadWriteMem { isWriteMode } {

    if { 0 == $isWriteMode } {
        append msg "usage: memory -read <nid> -file fname \[-radix radix\] \[-start start_address\] \[-end end_address\] \[-type verilog|VHDL\]\n"
    } else {
        append msg "usage: memory -write <nid> -file fname \[-radix radix\] \[-start start_address\] \[-end end_address\] \[-type verilog|VHDL\]\n"
    }
    append msg "       where <nid> is a nested identifier\n"
    return $msg
}

;#
;# Man for 'simXL memory command'
;#
proc readwritemem::_manReadWriteMemSimXL { } {
    set msg    "    These options only apply to simXL HW part:\n"
    append msg "        memory -list\n"
    append msg "            Return a list of memories in the design.\n"
    append msg "        memory -erase <memory>\n"
    append msg "            Erases the specified memory.\n"
    append msg "        memory -size <memory>\n"
    append msg "            Returns the size of a memory.\n"
    append msg "        memory -empty\n"
    append msg "            Returns 1 if the design contains memories. Otherwise, it returns 0.\n"
    return $msg
}
