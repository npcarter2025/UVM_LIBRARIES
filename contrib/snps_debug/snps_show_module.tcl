;# -----------------------------------------------
;# Mansour Amirfathi Version 1.0 09/07/2011
package require Tcl 8.3
package provide snps_show_module 1.0

namespace eval snps_show_module {
    set _Is64 $::tcl_platform(wordSize)
    if {$_Is64 == 8} {
        variable FULL64 "-full64"
    } else {
        variable FULL64 ""
    }
    variable cnt 0
}

proc ::snps_show_module::show_module {module_name module_limit FileSearch} {
    variable FULL64
    if { $FileSearch == 0} {
        # use search -limit 1
        ###echo "MAdg1: ucli search $module_limit"
        set MSCO [search -scope / -module $module_name -limit $module_limit]
        if { $MSCO == "" } {
            return -code error "Unknown module name $module_name"
        }
        set current_scope [scope]    ;# save current scope
        set FMScope [lindex $MSCO 0]       ;# jump to instance scope
        scope $FMScope
        set first_elem [lindex [synopsys::show -limit 1] end]
        if {$first_elem == ""} {
            set all_decls  [synopsys::show -where ]
        } else {
            set all_decls  [synopsys::show -where $first_elem]
        }
        set domain [synopsys::show -domain $first_elem]
        set First_Decl [_find_first_decl $all_decls $domain $module_name]
        set MyPath [lindex $First_Decl 0]
        set MyLineNum [lindex $First_Decl 1]

        return  " $MyPath, $MyLineNum "
    } else {
        ##echo "MAdg2: pkg search $module_limit"
        set UUM [string first "-uum" [show -comp_args]]
        set r "\n"
        if { $UUM > -1 } {
            ##puts " it is UUm flow"
            # generate the list with Library
            # check if the file exsists or create it.
            ##set fp [open "|llib -all " r]
            set fp [ exec llib -all $FULL64 | grep Library: | awk "{print \$2}" ]
            foreach ln [split $fp \n] {
                if {[ eval _find_decl_llib $ln $module_name] != ""} {
                    append r " [ eval _find_decl_llib $ln $module_name] \n"
                    if {$module_limit == 1} {
                        break;
                    }
                }
            }
        } else {
            ##puts "it is single compile"
            append r [msearch "module $module_name"]
        }
        if { [llength $r] == 0} {
            return "couldn't find module/entity $module_name"
        } else {
            return $r
        }
    }
}

;# -----------------------------------------------
proc ::snps_show_module::_find_decl_llib { lib_name module_name} {
    variable FULL64;
    variable cnt
    ##puts "Debug: scanning the library #[incr cnt]: $lib_name";
    ;# Find the declaration in this library
    set llib_out [exec llib $FULL64 -l -lib $lib_name $module_name]
    set sllib_out [split $llib_out \n]
    if { [string first "not found in library" [lindex $sllib_out 2] ] > -1 } {
        return ""
    } else {
        foreach arg [split $llib_out \n] {
            #check if llib is returning Error or not
            if { [string equal -nocase [lindex [split [lindex $arg 0] "-"] 0]  "Error"] } {
                return ""
            } else {
                if { [string equal -nocase [lindex $arg 0] "Source"] } {
                    set filename [string trim [lindex [split $arg ":"] 1] " "]
                    if { $filename != ""} {
                        set myObj "entity *$module_name"
                        if { [catch {[exec grep -i -n $myObj  $filename] } msg] } {
                            if { $msg == "child process exited abnormally" } {
                                # this is not VHDL entity
                                set myObj "module *$module_name"
                                if { [catch {[exec grep -i -n $myObj  $filename] } msg] } {
                                    if { $msg == "child process exited abnormally"} {
                                        #it is also not verilog lodule
                                        return " sorry couldn't find any module/entity in the database. "
                                    }
                                }
                            }
                        }
                        set  lineno [lindex [split [exec grep -i -n $myObj  $filename] ":"] 0]
                        return [list $lib_name ($module_name) : $filename,  $lineno ]
                    }
                }
            }
        }
    }
}

;# -----------------------------------------------
proc ::snps_show_module::_find_first_decl { lines  domain  module_name} {
    ;# Find the declaration that has the smallest line number.
    set lineno 0
    set filename ""
    set HDL [lindex $domain 1]
    #    if  { $HDL == "Verilog" } {
    set module_entity module
    set first_line [lindex [split $lines \n] 0]
    set file_and_line [lindex $first_line 1]
    set filename [lindex $file_and_line 0]
    if { $filename == ""} {
        return -code error "Couldn't find any File."
    }
    if { $HDL == "Verilog" } {
        set myObj "module *$module_name"
    } else {
        set myObj "entity *$module_name"
    }
    set rc [catch {[exec grep -i -n $myObj  $filename] } msg]
    if { $msg == "child process exited abnormally"} {
        return -code error "  couldn't find module $module_name in this file $filename
        please check if this is a module or not? \n"
    }
    set lineno [lindex [split [lindex $msg 3] ":"] 0]
    # The format of each line is "instance {file line}".
    return [list $filename  $lineno $module_entity]
}
