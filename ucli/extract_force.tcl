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
# set extract_force_command 1.4
#***************************************************************************/
set now 0

#-------------------------------------------------------------------------------
# UCLI commands to catch
# Below commands will help in ignoring the command
proc add_wave args {}
proc fsdbDumpvars args {}
proc dump args {}
proc memory args {}
proc onerror args { }
proc quit args { # exit? }
proc release args {}
proc resume args {}
proc stop args {}
proc scope args {}
proc tcheck args {}
proc get args {}
proc alias args {}
proc config args {}

#
# Enable possibility for a user to add UCLI commands to ignore
#
if [info exists ::env(UCLI_COMMANDS_TO_IGNORE)]  {
    if [file exists $::env(UCLI_COMMANDS_TO_IGNORE)] {
        # format to ignore a comand is
        #  proc <ucli_command> args {}
        # ucli_command is ucli command name to ignore
        #
        source $::env(UCLI_COMMANDS_TO_IGNORE)
    }
}

#-------------------------------------------------------------------------------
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


    # List of procedures visible to the namespace import
    namespace export extract_force unknown run echo do force PUTS_DEBUG

    # UCLI if interpretation
    proc if args {
        global env now

        PUTS_DEBUG "--- Called ExtractForceCommand::if"
        set argLength [llength $args]
        # first argument is expression; skip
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

        set ignored_commands {}
        set nb_forces 0
        set nb_force_deposit 0
        set nb_force_freeze  0
    }

    #######################################################################
    # Output management
    proc open_outfile {} {
        variable o_filename
        variable access_mode
        variable o_fileid

        ::if [catch {open $o_filename $access_mode} o_fileid ] {
            ::puts stderr "Cannot open $o_filename for writing: $o_fileid"
            set o_fileid -1
            return -1
        } else {
            return $o_fileid
        }
    }
    #
    proc write_outfile str {
        variable o_fileid
        ::puts $o_fileid $str
    }
    #
    proc close_outfile {} {
        variable o_fileid
        ::if {$o_fileid != -1} { close $o_fileid }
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
            ::puts "Usage: extract_force <uclifile1> \[<uclifile2> .... <uclifilen> \] \[-append/-write\] \[-o <outfilename>\]"
            return 1 ;# HELP
        }
        set o_filename "force_extracted.lst"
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
    proc scan_and_extract_force {} {
        variable i_filenames
        global env now

        PUTS_DEBUG_3 "->CALL scan_and_extract_force"
        foreach file $i_filenames {
            PUTS_DEBUG_3 "\t->source $file"
            source  $file
        }
    }

    ################################################################
    # MAIN FUNCTION
    proc extract_force {args} {
        global env
        global debug_extract_force

        PUTS_DEBUG_3 "->CALL extract_force $args "
        # initialization
        init

        #  Analyze arguments provided, if error stop running
        ::if [eval read_command_line_arguments $args] {
            return 0
        }

        # open output file, if error stop running
        ::if {[open_outfile] == -1} {
            return 0
        }

        # scan all input files and extract force command
        scan_and_extract_force

        # close output file
        close_outfile

        # dump unknown commands
        ::if { [info exists debug_extract_force] && $debug_extract_force & 1} {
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
        eval uplevel 1 {source $args}
    }

    proc force args {

        variable nb_forces
        variable nb_force_deposit
        variable nb_force_freeze
        PUTS_DEBUG "force $args"

        incr nb_forces
        set name_set 0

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

                    # exit for loop
                    #break
                }
            }
        }
        ::if {$name_set == 0} {
            PUTS_DEBUG "No name in force command: $args"
            exit
        }
        ::if {$deposit_freeze == 1} {
            write_outfile "signal \{$name\} {w};"
        } else {
            write_outfile "signal \{$name\} {frc};"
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

    ##############################################################################
    # Fix hierarchy separator for configs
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
            set idx [string first "/" $tmpname $startIndex]
            PUTS_DEBUG_1 "1 -- tmpname === $tmpname"
            PUTS_DEBUG_1 "1 -- startIndex === $startIndex :: idx === $idx"
            ::if {$startIndex == -1} {
                # return $tmpname
                break
            }
            ::if {$idx == -1} {
                # return $tmpname
                # for last token in hierarchy
                # check for () select
                # replace with [] select
                set idx_dot [string last "." $tmpname]
                set sub2 [string range $tmpname [incr idx_dot] end]
                ::if {"[string index $sub2 0]" == "\\"} {
                    # Escaped name
                    # Skip escaped part and replace the rest of the select expression
                    PUTS_DEBUG_1 "back slash met"
                    set endNameIndex [string last " " $sub2]
                    ::if {$endNameIndex == -1} {
                        PUTS_DEBUG_1 "end of escape name not present; bail out"
                        append tmpname " "
                    } else {
                        set startIndex [expr $idx_dot + [incr endNameIndex]]
                        set sub2 [string range $tmpname $startIndex end]
                        set sub2 [string map {( [ ) ]} $sub2]
                        set tmpname [string replace $tmpname $startIndex end $sub2]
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

            set idx_dot [string last "." $before_slash]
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
                ::if {"[string index $sub2 end]" == " "} {
                    set tmpname [string replace $tmpname $idx $idx .]
                    incr idx
                } else {
                    set escTokenEndIndex $idx
                    while {"[string last " " $sub2]" == -1} {
                        # Escaped token without end-delimiter " "
                        # continue tokenizing till delimiter is hit
                        set idx [expr $escTokenEndIndex + 1]
                        PUTS_DEBUG_1 "Tokenizing further from index: $idx"
                        set escTokenEndIndex [string first "/" $tmpname $idx]
                        ::if {$escTokenEndIndex == -1} {
                            break
                        }
                        set sub2 [string range $tmpname $idx $escTokenEndIndex]
                    }
                    ::if {$escTokenEndIndex == -1} {
                        PUTS_DEBUG_1 "end of escape name not present; bail out"
                        append tmpname " "
                        # return $tmpname
                        break
                    }
                    set endNameIndex [string last " " $sub2]
                    set idx [expr $idx + [incr endNameIndex]]
                    PUTS_DEBUG_1 "esc_token_start === $startIndex"
                    PUTS_DEBUG_1 "esc_name_end === $idx"
                    PUTS_DEBUG_1 "esc_token_end === $escTokenEndIndex"

                    set sub2 [string range $tmpname $startIndex $escTokenEndIndex]
                    set sub2 [string map {( [ ) ]} $sub2]
                    set tmpname [string replace $tmpname $startIndex $escTokenEndIndex $sub2]
                    set tmpname [string replace $tmpname $escTokenEndIndex $escTokenEndIndex .]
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
        if { $idx > 1 } {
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
        global debug_extract_force

        ::if { [info exists debug_extract_force] && $debug_extract_force & 1} {
            eval ::puts $args
        }
    }

    proc PUTS_DEBUG_1 args {
        global debug_extract_force

        ::if { [info exists debug_extract_force] && $debug_extract_force & 2} {
            eval ::puts $args
        }
    }

    proc PUTS_DEBUG_2 args {
        global debug_extract_force

        ::if { [info exists debug_extract_force] && $debug_extract_force & 4} {
            eval ::puts $args
        }
    }

    proc PUTS_DEBUG_3 args {
        global debug_extract_force

        ::if { [info exists debug_extract_force] && $debug_extract_force & 8} {
            eval ::puts $args
        }
    }

}

#------------------------------------------------------------------------
# import functions into global scope
namespace import -force ExtractForceCommand::extract_force
namespace import -force ExtractForceCommand::unknown
namespace import -force ExtractForceCommand::run
namespace import -force ExtractForceCommand::echo
namespace import -force ExtractForceCommand::do
namespace import -force ExtractForceCommand::force
namespace import -force ExtractForceCommand::PUTS_DEBUG
if {$::env(EXTRACT_ALL_FORCES) == 0} {
    # disable redefinition of if/elseif/else
    rename ExtractForceCommand::if {}
    rename ExtractForceCommand::elseif {}
    rename ExtractForceCommand::else {}
}
#
#-----------------------------------------------------------------------
# for running manually in debug mode
# add the following three lines at the begining of the file
# #! /bin/sh
# # The next line is executed by /bin/sh, but not Tcl \
# exec tclsh $0 ${1+"$@"}
#
# uncomment the following three lines.
# set debug_extract_force 2 ;# debug mode
# PUTS_DEBUG "extract_force $argv -write"
# extract_force $argv -write
#
# To run manually
# ./extract_force.tcl <UCLI FILE> -write
