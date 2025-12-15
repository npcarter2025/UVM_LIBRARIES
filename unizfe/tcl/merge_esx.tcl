#!/usr/bin/env ztclsh
#-------------------------------------------------------------------------------
# Copyright (c) 2014 Synopsys Emulation and Verification
#-------------------------------------------------------------------------------


#-------------------------------------------------------------------------------
# get_instance_key
#-------------------------------------------------------------------------------

proc get_instance_key {module_name arguments} {
    # Instance <reference> ?<library>? <name> ?-<type> ...?
    set arg0 [lindex $arguments 0]
    set arg1 [lindex $arguments 1]
    set c [string index $arg1 0]
    if {($c == "-") || ($c == "")} {
        set library ""
        set name $arg0
    } else {
        set library $arg0
        set name $arg1
    }

    return [list $module_name $library $name]
}


#-------------------------------------------------------------------------------
# ZfastPre
#-------------------------------------------------------------------------------
# Read all 'Instance' in Zfast file and store the reference name.
#-------------------------------------------------------------------------------

namespace eval ZfastPre {

    variable map
    variable module_name ""

    proc Instance {reference args} {
        # Store the references in an array.
        set key [get_instance_key $::ZfastPre::module_name $args]
        set ::ZfastPre::map($key) $reference
    }

    foreach name {
        Module Arch Udp Interface
    } {
        # Process the module content.
        proc $name {module_name args} {
            set ::ZfastPre::module_name $module_name
            eval [lindex $args end]
        }
    }

    foreach name {
        Augment Prop Port Block Scope Function Task VScope Label Ifb Badd Gblock
        DveInstanceName DvePortName DveRegName Gate Vent Net Var Const Struct
        Union Record Field ArrayType Typedef RangeType Uncar Enum Enm2 VEnm
        Leaf n2e e2n ChunkRoot ModCopy Remaster Option Include
    } {
        # Ignore those commands.
        proc $name {args} {}
    }

}


#-------------------------------------------------------------------------------
# Vcs
#-------------------------------------------------------------------------------

namespace eval Vcs {

    variable orig_names
    variable module_names
    variable module_name ""
    variable indent 0

    proc Instance {reference args} {
        # Print the instance (replace the reference name if availaible in Zfast).
        set key [get_instance_key $::Vcs::module_name $args]
        if {[info exists ::ZfastPre::map($key)]} {
            set reference $::ZfastPre::map($key)
        }

        set indent [string repeat "\t" $::Vcs::indent]
        puts $::Fid "${indent}Instance [list $reference] $args"
    }

    foreach name {
        Module Arch Udp Interface
    } {
        proc $name {module_name args} [regsub -all "@command@" {
            # Store the original name of the module if present.
            set i [lsearch -exact $args "-origname"]
            if {$i != -1} {
                set ::Vcs::orig_names($module_name) [lindex $args [expr {$i + 1}]]
            }

            # Print the module content.
            set ::Vcs::module_name $module_name
            incr ::Vcs::indent 1
            puts $::Fid "@command@ [list $module_name] [lrange $args 0 end-1] {"
                eval [lindex $args end]
                incr ::Vcs::indent -1
            puts $::Fid "}"

            # This module has been printed (store its name).
            set ::Vcs::module_names($module_name) 1
        } $name]
    }

    foreach name {
        Augment Prop Port Block Scope Function Task VScope Label Ifb Badd Gblock
        DveInstanceName DvePortName DveRegName Gate Vent Net Var Const Struct
        Union Record Field ArrayType Typedef RangeType Uncar Enum Enm2 VEnm
        Leaf n2e e2n ChunkRoot ModCopy Remaster Option Include
    } {
        # Simply print those commands.
        proc $name {args} [regsub -all "@command@" {
            set indent [string repeat "\t" $::Vcs::indent]
            puts $::Fid "${indent}@command@ $args"
        } $name]
    }

}


#-------------------------------------------------------------------------------
# ZfastPost
#-------------------------------------------------------------------------------

namespace eval ZfastPost {

    foreach name {
        Module Arch Udp Interface
    } {
        proc $name {module_name args} [regsub -all "@command@" {
            # Skip modules that are dumped from VCS file.
            if {[info exists ::Vcs::module_names($module_name)]} {
                return
            }

            # Substitute original module name if necessary.
            set i [lsearch -exact $args "-origname"]
            if {$i != -1} {
                set j [expr {$i + 1}]
                set orig_name [lindex $args $j]
                set args [lreplace $args $i $j]
            } else {
                set orig_name $module_name
            }

            if {[info exists ::Vcs::orig_names($orig_name)]} {
                set orig_name $::Vcs::orig_names($orig_name)
            }

            # Print the module.
            if {$module_name == $orig_name} {
                puts $::Fid "@command@ [list $module_name] $args"
            } else {
                puts $::Fid "@command@ [list $module_name] -origname [list $orig_name] $args"
            }
        } $name]
    }

    foreach name {
        Instance
        Augment Prop Port Block Scope Function Task VScope Label Ifb Badd Gblock
        DveInstanceName DvePortName DveRegName Gate Vent Net Var Const Struct
        Union Record Field ArrayType Typedef RangeType Uncar Enum Enm2 VEnm
        Leaf n2e e2n ChunkRoot ModCopy Remaster Option Include
    } {
        # Ignore those commands.
        proc $name {args} {}
    }

}


#-------------------------------------------------------------------------------
# merge_esx
#-------------------------------------------------------------------------------

proc merge_esx {filename_vcs filename_zfast filename_out} {
    set ::Fid [open $filename_out "w"]

    namespace eval ZfastPre source $filename_zfast
    namespace eval Vcs source $filename_vcs
    namespace eval ZfastPost source $filename_zfast

    close $::Fid
}


#-------------------------------------------------------------------------------


set script merge_esx
set usage "Usage:\n    $script <filename-vcs> <filename-zfast> <filename-out>"

puts "Invoking $script script..."

if {$argc != 3} {
    puts $usage
    exit 1
}

set filename_vcs [lindex $argv 0]
set filename_zfast [lindex $argv 1]
set filename_out [lindex $argv 2]

puts "Executing: $script $filename_vcs $filename_zfast $filename_out..."
merge_esx $filename_vcs $filename_zfast $filename_out

exit 0
