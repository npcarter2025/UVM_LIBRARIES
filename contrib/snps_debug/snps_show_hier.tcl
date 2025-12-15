
########################################
# This procedure executes full hierarchy browsing from
# current scope of desig to all leaf instances.
# Expected Argunmen:  <path> or default, which is current scope
# Version update:
#   1.0 : Original version
# Mansour Amirfathi Version 1.0 09/07/2011
#****************************************

package require Tcl 8.3
package provide snps_show_hier 1.0
package require synannex

namespace eval snps_show_hier {
    variable OFile 0
    variable depth 100
}
proc ::snps_show_hier::show_hier {args} {
    variable OFile
    variable depth
    set argCount [ llength $args ]
    set sroot [ scope ]

    if {$argCount != 0} {
        set ROOT [string map { . /} $sroot]
        for { set idx 0 } {$idx < $argCount} { incr idx } {
            set flag [lindex $args $idx]
            switch -glob -- $flag {
                -file {
                    incr idx
                    set FileName [lindex $args $idx]
                    set OFile [open $FileName w]
                    if {$FileName == ""} {
                        error "  please specify a file name"
                    }
                }
                -depth {
                    incr idx
                    set depth [lindex $args $idx]
                    if {$depth == ""} {
                        error "  please specify the level of hierarchy"
                    }
                }
                default {
                    set ROOT [string map { . /} $args]
                }

            }
        }
    } else {
        # -- use current scopr as root.
        set ROOT [string map { . /} $sroot]
    }

    set clean_root [string map {$ *} "$ROOT" ]
    set ModuleName [print_module_name $clean_root]
    if { $OFile > 0 } {
        puts  -nonewline $OFile ". $ROOT$ModuleName\n"
    } else {
        puts  -nonewline ". $ROOT$ModuleName\n"
    }
    if { [catch {synopsys::show -instances "$clean_root"}] } {
        set INSTANCES ""
    } else {
        set d [lindex [synopsys::show -domain "$clean_root" ] 1]
        # looking for module/Inteface and vhdl and not primitives and gate-level cells.
        set MorI [lindex [split [lindex [show -type "$clean_root"] 1]] 2]
        if { $MorI == "module" || $MorI == "interface" || $d == "VHDL" || $ROOT == "." || $ROOT =="/" } { # filter promitive and gates
            set INSTANCES [synopsys::show -instances "$clean_root"]
        } else {
            set INSTANCES ""
        }
    }
    if { $INSTANCES == "" } {
        return
    }

    foreach i $INSTANCES {
        set idl "."
        set ModuleName [print_module_name $ROOT/$i]
        if {$OFile > 0} {
            puts -nonewline $OFile  "$idl $i$ModuleName\n"
        } else {
            puts  -nonewline "$idl $i$ModuleName\n"
        }
        print_subinst $ROOT $i $idl $depth
    }

}


proc ::snps_show_hier::print_subinst { root inst idl depth} {
    variable OFile
    set lsc "$root/$inst"
    if { [catch {synopsys::show -instances "$lsc"} ] } {
        set INSTANCES ""
    } else {
        set INSTANCES [synopsys::show -instances "$lsc"]
    }
    if { $INSTANCES == "" } {
        return
    }
    set cnt 0
    foreach i $INSTANCES {
        set clean_scope [clean_scope "$lsc/$i"] ;# remove $ Sign from scope
        #set cscope [concat "{" $clean_scope "}"]
        #puts "MA9: $cscope"
        set show_domain [synopsys::show -domain $clean_scope]
        set domain [lindex $show_domain 1]
        set show_type [synopsys::show -type $clean_scope]
        # make sure it is module  || interface || or it is vhdl
        set MI [lindex [split [lindex $show_type 1]] 2]
        if { $MI == "module" || $MI == "interface" || $domain == "VHDL" } { # filter primitive and gates
            incr cnt
            set cur_idl "$idl."
            set ModuleName [print_module_name $clean_scope ]
            if { $OFile > 0 } {
                puts -nonewline $OFile  "$cur_idl $i$ModuleName\n"
            } else {
                puts  -nonewline "$cur_idl $i$ModuleName\n"
            }
            ##puts  -nonewlin "$cnt: $cur_idl $i$ModuleName\n"
            if { $depth > 0 && $cnt > $depth} {
                return
            }
            print_subinst $lsc $i $cur_idl $depth
        }
    }
} ;#print_subinst

proc ::snps_show_hier::clean_scope { SC } {
    regsub -all "{" $SC "" SC
    regsub -all "}" $SC "" SC
    return $SC
    set csc [string map {$ *} $SC ] ;# remove $ Sign from scope
    set csc [string map {[ \\[} $csc ] ;
    set csc [string map {] \\]} $csc ] ;
    set csc [string map { . /} $csc] ;
    return $csc
}
proc ::snps_show_hier::print_module_name { INST  } {
    set domain [lindex [synopsys::show -domain "$INST" ] 1]
    if {$domain == "Verilog" } {
        set t1 [synopsys::show -type "$INST" ]
        if { [lindex  [split [lindex $t1  1]] 0] == "root" } {
            set module_name " (root)"
        } else {
            set module_name " ([lindex  [split [lindex $t1  1]] 1])"
        }
    } else {
        # show -type doesn't return vhdl entity name.......
        set module_name ""
    }
    return $module_name
}
