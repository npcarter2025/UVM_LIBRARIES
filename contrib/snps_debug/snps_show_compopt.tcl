
########################################
#   1.0 : Original version
# Mansour Amirfathi Version 1.0 11/11/11
#****************************************

package require Tcl 8.3
package provide snps_show_compopt 1.0
package require synannex

namespace eval snps_show_compopt {
}
proc ::snps_show_compopt::show_compopt {args} {
    set argCount [ llength $args ]
    set _dName ""
    if { $argCount == 0 || $argCount ==2 } {
        for { set idx 0 } { $idx < $argCount} { incr idx } {
            set flag [lindex $args $idx]
            switch -glob -- $flag {
                -daidir {
                    incr idx
                    set _dName [lindex $args $idx]
                    if { $_dName == ""} {
                        error " Please give the daidir name"
                    }
                }
                default {
                    set Obj [lindex $args $idx]
                    set _dName ""
                }
            }
        }
    } else {
        error " wrong # args: should be show_compopt < -daidir dai_Name>"
    }
    # find the dve_debug.db file in the daidir
    set execName [senv simName]
    if {$_dName == ""} {
        set  daidirName "$execName.daidir"
    } else {
        set daidirName $execName.$_dName
    }
    set daidirPath [senv simPath]
    set dve_debug_db "$daidirPath/$daidirName/dve_debug.db"

    # generate the list withCompile Options
    set vcsCompileOptions [exec cat $dve_debug_db | grep "vcsCompileOptions"]
    set RE "^.*vcs1"
    regsub -all $RE $vcsCompileOptions "" VcsOptions
    #   puts [string map {"\"/>" ""} $VcsOptions]
    set rComp [string map {"\"/>" ""} $VcsOptions]
    return $rComp
}
