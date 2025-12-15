#***************************************************************************
# SYNOPSYS CONFIDENTIAL -- This is an unpublished, proprietary work of
# Synopsys, Inc., and is fully protected under copyright and trade secret
# laws. You may not view, use, disclose, copy, or distribute this file or
# any information contained herein except pursuant to a valid written
# license from Synopsys.
#***************************************************************************

#***************************************************************************
# Author: Rajnish Kumar
# Purpose: UCLI force design configuration
# Detailed Description: This file extracts ucli force and creates config
#         to enable debug properties on the required design signals.
# set extract_force_stmts_command 1.4
#***************************************************************************/

set now 0

#
# UCLI commands to ignore are redefined as empty here
#
proc add_wave args {}
proc fsdbDumpvars args {}
proc dump args {}
proc memory args {}
proc onerror args { }
proc quit args { # exit? }
proc release args {}
proc resume args {}
proc tcheck args {}
proc xprop args {}
proc report_violations args {}
proc get args {}
proc sniffer args {}
proc uip args {}

if $u2cOnerror==2 {
    proc source_ignore_error {args} {
        eval uplevel 1 CCIsource -continue_on_error $args
    }
    ::tcl::spw::rename source CCIsource; ::tcl::spw::rename source_ignore_error source
}

#
# Enable users to add UCLI commands to ignore using environment variable
# The format to ignore a comand is:
#     proc <ucli_command> args {}
# where <ucli_command> is the name of the UCLI command name to ignore
#
if [info exists ::env(UCLI_COMMANDS_TO_IGNORE)]  {
    if [file exists $::env(UCLI_COMMANDS_TO_IGNORE)] {
        source $::env(UCLI_COMMANDS_TO_IGNORE)
    }
}

#
# Force extraction engine
#
namespace eval ExtractForceCommand {
    variable o_fileid
    variable o_filename
    variable i_filenames
    variable access_mode
    variable ignored_commands
    # for debug purpose
    variable nb_forces
    variable nb_force_deposit
    variable nb_force_freeze
    variable force_files_executed

    # List of procedures visible to the namespace import
    namespace export extract_force_stmts unknown run echo do force PUTS_DEBUG

    # UCLI if interpretation
    proc if args {
        global env now

        PUTS_DEBUG "--- Called ExtractForceCommand::if"
        set argLength [llength $args]
        # Skip the condition (first argument) and then execute the body
        # of the if stmt
        for {set i 1} {$i < $argLength} {incr i 1} {
            # skip "then" if present
            switch [lindex $args $i] {
                then {
                    continue
                }
                default {
                }
            }
            PUTS_DEBUG_2 "<if Stmt> index: $i"
            PUTS_DEBUG_2 [lindex $args $i]
            uplevel 1 [lindex $args $i]
        }
        # Once our self execution has gone through, execute the
        # if statement for real.
        # FIXME: We should take care of side-effects here
        uplevel 1 ::if $args
    }

    # UCLI elseif interpretation
    proc elseif args {
        global env now

        PUTS_DEBUG "--- Called ExtractForceCommand::elseif"
        set argLength [llength $args]
        # first argument is expression; skip
        ::if ([lindex $args 1] == "then") {
            set j = 2
        }
        else {
            set j = 1
        }
        for {set i 1} {$i < $argLength} {incr i 1} {
            PUTS_DEBUG_2 "<if Stmt> index: $i"
            PUTS_DEBUG_2 [lindex $args $i]
            uplevel 1 [lindex $args $i]
        }
    }

    # UCLI else interpretation
    proc else args {
        global env now

        PUTS_DEBUG "--- Called ExtractForceCommand::else"
        set argLength [llength $args]
        for {set i 0} {$i < $argLength} {incr i 1} {
            PUTS_DEBUG_2 "<else Stmt> index: $i"
            PUTS_DEBUG_2 [lindex $args $i]
            uplevel 1 [lindex $args $i]
        }
    }

    # initialization
    proc init {} {
        variable ignored_commands
        variable nb_forces
        variable nb_force_deposit
        variable nb_force_freeze
        variable force_files_executed

        set ignored_commands {}
        set nb_forces 0
        set nb_force_deposit 0
        set nb_force_freeze  0
        set force_files_executed {}
    }


    #################################################################################
    # Command line management
    # Extract from arguments the input files and output file
    # return 0 if OK, > 0 otherwise
    proc read_command_line_arguments {args} {
        variable i_filenames
        variable o_filename
        variable access_mode

        set argLength [llength $args]
        ::if {$argLength == 1} {
            set myargs [lindex $args 0]
            set argLength [llength $myargs]
        } else {
            set myargs $args
        }
        PUTS_DEBUG "->CALL read_command_line_arguments $myargs length=$argLength"

        ::if {($argLength == 0) || (($argLength == 1) && [lsearch -exact $myargs "-h"] == 0)} {
            ::puts "Usage: extract_force_stmts <uclifile1> \[<uclifile2> .... <uclifilen> \] \[-append/-write\] \[-o <outfilename>\]"
            return 1 ;# HELP
        }
        set o_filename "ucli2config.lst"
        set access_mode "w+"
        set i_filenames {}

        for {set i 0} {$i < $argLength} {incr i 1} {
            switch -glob -- [lindex $myargs $i] {
                -o* {
                    incr i 1
                    set o_filename "[lindex $myargs $i]"
                }
                -write {
                    set access_mode "w+"
                }
                -append {
                    set access_mode "a+"
                }
                default {
                    set file "[lindex $myargs $i]"

                    PUTS_DEBUG "\t->read_command_line_arguments file=$file"
                    # if file not exists, exit?
                    ::if ![file exists $file] {
                        ::puts "File $file doesn't exist. End execution"
                        return 2 ;# FILE_NOT_FOUND
                    }
                    ::if {[lsearch -exact $i_filenames $file] == -1} {
                        # add if file is not already added
                        lappend i_filenames $file
                    }
                }
            }
        }

        ::if {[llength $i_filenames] == 0} {
            ::puts "No input files provided. End execution"
            return 3 ;# NO_FILE
        }
        return 0 ;# OK
    }

    # scan all input files and extract force commands
    proc scan_and_extract_force_stmts {} {
        variable i_filenames
        global env now

        PUTS_DEBUG_3 "->CALL scan_and_extract_force_stmts"
        foreach file $i_filenames {
            PUTS_DEBUG_3 "\t->source $file"
            eval uplevel 1 { source  $file}
        }
    }

    ################################################################
    # MAIN FUNCTION
    proc extract_force_stmts {args} {
        global env
        global now
        global debug_extract_force_stmts

        PUTS_DEBUG_3 "->CALL extract_force_stmts $args "
        # initialization
        init

        #  Analyze arguments provided, if error stop running
        ::if [eval read_command_line_arguments $args] {
            return 0
        }

        ::if [info exists ::env(UCLI2FORCE_GLOBAL_VARS)]  {
            ::if [file exists $::env(UCLI2FORCE_GLOBAL_VARS)] {
                source $::env(UCLI2FORCE_GLOBAL_VARS)
            }
        }

        # scan all input files and extract force command
        scan_and_extract_force_stmts

        # dump unknown commands
        ::if { [info exists debug_extract_force_stmts] && $debug_extract_force_stmts & 1} {
            ::puts "dump unknown commands"
            dump_unknown_cmds
        }
    }

    #########################################################################
    # redefine some UCLI commands, the rest of UCLI commands to be igonored
    # will be captured by proc unknown
    #
    proc run  args { global now}
    proc echo args { eval puts $args }
    proc puts args {
        # intercept puts commands from scripts to avoid display message
        #eval ::puts $args
    }
    proc do args {
        global env now

        PUTS_DEBUG "do $args"
        #eval uplevel #0 {source $args}
        eval uplevel 1 {source $args}
    }

    proc force args {
        global env now

        variable nb_forces
        variable nb_force_deposit
        variable nb_force_freeze
        variable force_files_executed
        PUTS_DEBUG "force $args"

        incr nb_forces
        set name_set 0
        set force_file 0

        set deposit_freeze 0
        set argLength [llength $args]
        for {set i 0} {$i < $argLength} {incr i 1} {
            PUTS_DEBUG [lindex $args $i]
            switch -glob -- [lindex $args $i] {
                -deposit { incr nb_force_deposit
                    set deposit_freeze  1
                }
                -freeze  { incr nb_force_freeze
                    set deposit_freeze  2
                }
                -drive   {}
                -cancel  {incr i 1}
                -repeat  {incr i 1}
                -file {
                    incr i 1
                    set filename "[lindex $args $i]"
                    ;# check file exist
                    ::if { [file exists $filename] == 0} {
                        ;#Cannot open file
                        continue
                    } elseif { [file readable $filename] == 0} {
                        ;#File not readable
                        continue
                    }
                    ;# what to do now???
                    ::if {[lsearch $force_files_executed $filename] == -1} {
                        lappend force_files_executed $filename
                        # NOTE: Be aware that this can slowdown considerably UCLI2CONFIG when <-file> is huge
                        source $filename
                    }
                    set force_file 1
                }
                -* {
                    ;#Unknown flag
                }
                default {

                    ::if {$name_set == 1} {
                        continue
                    }
                    set name_set 1
                    set name "[lindex $args $i]"
                    PUTS_DEBUG "forced signal \"$name\""
                    #remove leading white space
                    set name [string trimleft $name]
                    # donot remove ending white space
                    # can be associated with escaped identifier
                    # set name [string trimright $name]

                    # write_outfile "signal \{$name\} {frc};"
                    # parse hierarchy to change separator from '/' to '.'
                    set name [formalize_name $name]
                    PUTS_DEBUG "forced signal \"$name\""
                }
            }
        }
        ::if {$force_file == 1} {
            return
        }
        ::if {$name_set == 0} {
            PUTS_DEBUG "No name in force command: $args"
            ::if !$::u2cOnerror {
                exit
            } else {
                return -code error "No name in force command: $args"
            }
        }
        ::if {$deposit_freeze == 1} {
            ::_force {w} "$name"
        } else {
            ::_force {frc} "$name"
        }
    }

    # extract -command option and execute it
    proc stop args {
        PUTS_DEBUG "stop $args"

        set argLength [llength $args]
        for {set i 0} {$i < $argLength} {incr i 1} {
            PUTS_DEBUG [lindex $args $i]
            switch -glob -- [lindex $args $i] {
                -command -
                -execute {
                    incr i 1
                    set cmd "[lindex $args $i]"
                    ::if [catch {eval $cmd} result ] {
                        #::puts "Error:$result"
                    }
                }
                default {
                }
            }
        }
    }

    # this function is to catch all unkown commands
    proc unknown args {
        variable ignored_commands

        ::if {[llength $args] == 0} {
            return
        }
        set cmd [lindex $args 0]
        ::if {[lsearch -exact $ignored_commands $cmd] == -1} {
            PUTS_DEBUG "-> ignore: $cmd"
            lappend ignored_commands $cmd
        }
    }

    # dump all unknow commands
    proc dump_unknown_cmds {} {
        variable ignored_commands
        variable o_filename
        variable nb_forces
        variable nb_force_deposit
        variable nb_force_freeze

        set u_file "$o_filename.unknown"
        ::if [catch {open $u_file w+} fptr ] {
            ::puts stderr "Cannot open $u_file for writing: $fptr"
            return -1
        }
        ::puts $fptr $ignored_commands
        ::puts $fptr "forces=$nb_forces deposit=$nb_force_deposit freeze=$nb_force_freeze"

        close $fptr
    }

    proc getEscExtendedIDEnd {name startIndex} {
        PUTS_DEBUG_1 "getEscExtendedIDEnd name $name"
        set idx_space [string first " " $name [incr startIndex]]
        ::if {$idx_space == -1} {
            set end [string length $name]
            set start $startIndex
            while {$start < $end} {
                set idx_space [string first "\\" $name  $start]
                ::if {$idx_space == -1} break
                ::if {$idx_space == [expr $end - 1]} {
                    return $idx_space
                }
                ::if {[string index $name $idx_space+1] == "\\"} {
                    set start [expr $idx_space + 2]
                } else {
                    return $idx_space
                }
            } 
            return -1
        }
        return $idx_space
    }

    proc getLastDotNotInEscapedID {strname start end} {
        upvar $strname name
        set idx_dot  [expr $start - 1]
        while {$start < $end} {
            set tmpname [string range $name $start $end]
            set bslash [string first "\\" $tmpname]
            ::if {$bslash == -1} {
                set dot [string last "." $tmpname]
                ::if {$dot >= 0} {
                    set idx_dot [expr $start + $dot]
                }
                ::if {$start < $idx_dot} {
                    set sub [string range $name $start $idx_dot]
                    set sub [string map {( [ ) ]} $sub]
                    set name [string replace $name $start $idx_dot $sub]
                }
                return $idx_dot
            } else {
                incr bslash $start
                set sub [string range $name $start $bslash] 
                set sub [string map {( [ ) ]} $sub ]
                set name [string replace $name $start $bslash $sub]
                set idx_dot [expr $bslash - 1]
                set idx_end [getEscExtendedIDEnd $name [expr $bslash]]
                ::if {$idx_end == -1} {
                    return $idx_dot
                } 
                ::if {$idx_end > $end} {
                    ########
                    #name vtop.named_9.\named./10/ .genblk1.m[1].a
                    #tmpname vtop.named_9.\named., idx_end > end
                    ########
                    return $idx_dot
                }
                set name [string replace $name $idx_end $idx_end " "]
                set start [incr idx_end]
            }
        }
        return $idx_dot
    }
    ##############################################################################
    # Fix hierarchy separator for configs
    # support simple escaped/extended ID, not support " " in escaped/extended name 
    proc formalize_name {name} {
        set result ""
        set tmpname $name
        PUTS_DEBUG_1 "formalize_name: forced signal \"$name\""

        # get rid of '/' if it is the first character
        set idx [string first "/" $tmpname]
        ::if {$idx == 0} {
            set tmpname [string range $tmpname [incr idx] end]
        }

        set startIndex 0
        set endIndex [string length $tmpname]
        while {$startIndex < $endIndex} {
            ::if {$startIndex == -1} {
                # return $tmpname
                break
            }
            set idx [string first "/" $tmpname $startIndex]
            PUTS_DEBUG_1 "1 -- tmpname === $tmpname"
            PUTS_DEBUG_1 "1 -- startIndex === $startIndex :: idx === $idx"
            ::if {$idx == -1} {
                # return $tmpname
                # for last token in hierarchy
                # check for () select
                # replace with [] select
                set idx_dot [getLastDotNotInEscapedID tmpname $startIndex $endIndex]
                #set idx_dot [string last "." $tmpname]
                set sub2 [string range $tmpname [incr idx_dot] end]
                ::if {"[string index $sub2 0]" == "\\"} {
                    # Escaped name
                    # Skip escaped part and replace the rest of the select expression
                    PUTS_DEBUG_1 "back slash met"
                    set endNameIndex [string last " " $sub2]
                    ::if {$endNameIndex == -1} {
                        set endNameIndex [string last "\\" $sub2]
                        ::if {$endNameIndex == 0} {set endNameIndex -1}
                    }
                    ::if {$endNameIndex == -1} {
                        PUTS_DEBUG_1 "end of escape name not present; bail out"
                        append tmpname " "
                    } else {
                        set startIndex [expr $idx_dot + $endNameIndex]
                        set sub2 [string range $tmpname [expr $startIndex + 1] end]
                        set sub2 [string map {( [ ) ]} $sub2]
                        set tmpname [string replace $tmpname $startIndex end " $sub2"]
                    }
                } else {
                    PUTS_DEBUG_1 "back slash NOT met"
                    # not a escaped identifier; check for select
                    # check for () select
                    # replace with [] select
                    set sub2 [string map {( [ ) ]} $sub2]
                    set tmpname [string replace $tmpname $idx_dot end $sub2]
                }
                break
            }
            ::if {$idx == 0} {
                set before_slash ""
            } else {
                set before_slash [string range $tmpname 0 [expr $idx - 1]]
            }
            set after_slash  [string range $tmpname [expr $idx + 1] end]
            PUTS_DEBUG_1 "--- before_slash=$before_slash"
            PUTS_DEBUG_1 "--- after_slash=$after_slash"

            set idx_dot [getLastDotNotInEscapedID tmpname $startIndex $idx]
            PUTS_DEBUG_1 "--- idx_dot=$idx_dot"
            ::if {$idx_dot == -1} {
                set sub1 ""
                set sub2 "$before_slash"
            } else {
                set sub1 [string range $before_slash 0 $idx_dot]
                set sub2 [string range $before_slash [incr idx_dot] end]
            }
            PUTS_DEBUG_1 "--- sub1=$sub1 sub2=$sub2"
            ::if {"[string index $sub2 0]" == "\\"} {
                PUTS_DEBUG_1 "back slash met"
                ::if {"[string index $sub2 end]" == "\\"} {
                    set tmpname [string replace $tmpname [expr $idx - 1] $idx " ."]
                    incr idx
                } elseif {"[string index $sub2 end]" == " "} {
                    set tmpname [string replace $tmpname $idx $idx .]
                    incr idx
                } else {
                    set endNameIndex [string last " " $sub2]
                    ::if {$endNameIndex == -1} {
                        set endNameIndex [string last "\\" $sub2]
                        ::if {$endNameIndex == 0} {set endNameIndex -1}
                    }
                    set escTokenEndIndex $idx
                    while {$endNameIndex == -1 && $escTokenEndIndex != -1} {
                        # Escaped token without end-delimiter " "
                        # continue tokenizing till delimiter is hit
                        set idx [expr $escTokenEndIndex + 1]
                        PUTS_DEBUG_1 "Tokenizing further from index: $idx"

                        set escTokenEndIndex [string first "/" $tmpname $idx]
                        ::if {$escTokenEndIndex == -1} {
                            set sub2 [string range $tmpname $idx end]
                        } else {
                            set sub2 [string range $tmpname $idx $escTokenEndIndex]
                        }
                        set endNameIndex [string last " " $sub2]
                        ::if {$endNameIndex == -1} {
                            set endNameIndex [string last "\\" $sub2]
                        }
                    }
                    ::if {$endNameIndex == -1} {
                        PUTS_DEBUG_1 "end of escape name not present; bail out"
                        append tmpname " "
                        # return $tmpname
                        break
                    }
                    set idx [expr $idx + [incr endNameIndex]]
                    PUTS_DEBUG_1 "esc_token_start === $startIndex"
                    PUTS_DEBUG_1 "esc_name_end === $idx"
                    PUTS_DEBUG_1 "esc_token_end === $escTokenEndIndex"

                    ::if {$escTokenEndIndex == -1} {
                        # last token
                        set escTokenEndIndex $endIndex
                    }
                    set sub2 [string range $tmpname $idx [expr $escTokenEndIndex - 1]]
                    set sub2 [string map {( [ ) ]} $sub2]
                    set tmpname [string replace $tmpname [expr $idx - 1] [expr $escTokenEndIndex -1] " $sub2"]
                    ::if {$escTokenEndIndex < $endIndex} {
                        set tmpname [string replace $tmpname $escTokenEndIndex $escTokenEndIndex .]
                    }
                    set idx [incr escTokenEndIndex]
                }
            } else {
                PUTS_DEBUG_1 "back slash NOT met"
                # not a escaped identifier; check for select
                # check for () select
                # replace with [] select
                set sub2 [string map {( [ ) ]} $sub2]
                set tmpname [string replace $tmpname $startIndex [expr $idx - 1] $sub2]
                set tmpname [string replace $tmpname $idx $idx .]
                incr idx
            }
            set startIndex $idx
        }
        # TRIM extra white-space at the end of the name
        # Verilog escaped name can only have one white-space
        # VHDL escaped name can have multiple white space;
        # but configs ignore VHDL targets
        # Hence, trimming of extra white spaces is fine.
        set idx 0
        while { "[string index $tmpname end-$idx]" == " " } {
            incr idx
        }
        ::if { $idx > 1 } {
            set length [string length $tmpname]
            PUTS_DEBUG_1 "trimming extra white spaces at the end"
            set length [expr ($length - $idx)]
            set tmpname [string range $tmpname 0 $length]
        }
        PUTS_DEBUG_1 "hier is \"$tmpname\""
        return $tmpname
    }

    ##############################################################################
    # Debug facility
    proc PUTS_DEBUG args {
        global debug_extract_force_stmts

        ::if { [info exists debug_extract_force_stmts] && $debug_extract_force_stmts & 1} {
            eval ::puts $args
        }
    }

    proc PUTS_DEBUG_1 args {
        global debug_extract_force_stmts

        ::if { [info exists debug_extract_force_stmts] && $debug_extract_force_stmts & 2} {
            eval ::puts $args
        }
    }

    proc PUTS_DEBUG_2 args {
        global debug_extract_force_stmts

        ::if { [info exists debug_extract_force_stmts] && $debug_extract_force_stmts & 4} {
            eval ::puts $args
        }
    }

    proc PUTS_DEBUG_3 args {
        global debug_extract_force_stmts

        ::if { [info exists debug_extract_force_stmts] && $debug_extract_force_stmts & 8} {
            eval ::puts $args
        }
    }

}

#------------------------------------------------------------------------
# import functions into global scope
namespace import -force ExtractForceCommand::extract_force_stmts
namespace import -force ExtractForceCommand::unknown
namespace import -force ExtractForceCommand::run
namespace import -force ExtractForceCommand::echo
namespace import -force ExtractForceCommand::do
namespace import -force ExtractForceCommand::force
namespace import -force ExtractForceCommand::PUTS_DEBUG

# I strongly believe we should extract all forces by default
# In addition, the mechanism below is buggy. I am commenting
# it out for now until I fix it.
#
#if {[info exists ::env(EXTRACT_ALL_FORCES)]} {
#    if {$::env(EXTRACT_ALL_FORCES) == 0} {
#        # disable redefinition of if/elseif/else
#        rename ExtractForceCommand::if {}
#        rename ExtractForceCommand::elseif {}
#        rename ExtractForceCommand::else {}
#    }
#}

ExtractForceCommand::init

#
#-----------------------------------------------------------------------
# for running manually in debug mode
# add the following three lines at the begining of the file
# #! /bin/sh
# # The next line is executed by /bin/sh, but not Tcl \
# # exec tclsh $0 ${1+"$@"}
#
# uncomment the following three lines.
# set debug_extract_force_stmts 2 ;# debug mode
# PUTS_DEBUG "extract_force_stmts $argv -write"
# extract_force_stmts $argv -write
#
# To run manually
# ./extract_force_stmts.tcl <UCLI FILE> -write

## support alias synopsys::force force
namespace eval synopsys {
}

eval [list interp alias {} synopsys::force {}] force
eval [list interp alias {} synopsys::scope {}] scope
eval [list interp alias {} synopsys::search {}] search
