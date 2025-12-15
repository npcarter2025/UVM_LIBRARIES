##############################################################################
#
#
# FILE:         auxx/syn/.dc_procs.tcl
#
# ABSTRACT:     These procedures are part of the Design Compiler Tcl
#               user interface.
#               They are loaded by .synopsys_dc.setup.
#
##############################################################################
#
#

##############################################################################
#
#
#  PROCEDURE:  read_verilog
#
#  ABSTRACT:   Emulate PT's read_verilog command in DC:
#
#  Usage:      read_verilog         #  Read one or more verilog files
#                *[-hdl_compiler]       (Use HDL Compiler (ignored))
#                file_names             (Files to read)
#
#
##############################################################################
#

proc read_verilog { args } {
    parse_proc_arguments -args $args ra

    set cmd [format {read_file -format verilog  [list %s]} $ra(file_names)]
    return [eval $cmd]
}

define_proc_attributes read_verilog \
        -info " Read one or more verilog files" \
        -command_group "Builtins" -permanent \
        -define_args {
    {file_names "Files to read" file_names list required}
    {-hdl_compiler "Use HDL Compiler (ignored)" "" boolean {hidden optional}}
}


##############################################################################
#
#
#  PROCEDURE: read_vhdl
#
#  ABSTRACT:  Emulate PT's read_vhdl command in DC:
#
#  Usage:     read_vhdl            #  Read one or more vhdl files
#               file_names             (Files to read)
#
#
##############################################################################
#

proc read_vhdl { args } {
    parse_proc_arguments -args $args ra

    set cmd [format {read_file -format vhdl  [list %s]} $ra(file_names)]
    return [eval $cmd]
}

define_proc_attributes read_vhdl \
        -info " Read one or more vhdl files" \
        -command_group "Builtins" -permanent \
        -define_args {
{file_names "Files to read" file_names list required}}

##############################################################################
#
#
#  PROCEDURE:   read_db
#
#  ABSTRACT:    Emulate PT's read_db command in DC:
#
#  Usage:
#     read_db              #  Read one or more db files
#       *[-netlist_only]       (Do not read any attributes from db (ignored))
#       *[-library]            (File is a library DB (ignored))
#      file_names             (Files to read)
#
#
##############################################################################
#

proc read_db { args } {
    parse_proc_arguments -args $args ra

    set cmd [format {read_file -format db  [list %s]} $ra(file_names)]
    return [eval $cmd]
}

define_proc_attributes read_db \
        -info " Read one or more db files" \
        -command_group "Builtins" -permanent \
        -define_args {
    {file_names "Files to read" file_names list required}
    {-netlist_only "Do not read any attributes from db (ignored)" "" boolean {hidden optional}}
    {-library "File is a library DB (ignored)" "" boolean {hidden optional}}
}

##############################################################################
#
#
#  PROCEDURE:   read_edif
#
#  ABSTRACT:    Emulate PT's read_edif command in DC:
#
#  Usage:
#      read_edif            #  Read one or more edif files
#        *[-complete_language]  (Use ptxr to read the file (ignored))
#        file_names             (Files to read)
#
#
##############################################################################
#
proc read_edif { args } {
    parse_proc_arguments -args $args ra

    set cmd [format {read_file -format edif  [list %s]} $ra(file_names)]
    return [eval $cmd]
}

define_proc_attributes read_edif \
        -info " Read one or more edif files" \
        -command_group "Builtins" -permanent \
        -define_args {
    {file_names "Files to read" file_names list required}
    {-complete_language "Use ptxr to read the file (ignored)" "" boolean {hidden optional}}
}
