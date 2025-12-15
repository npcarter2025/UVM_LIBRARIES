
########################################
#   1.0 : Original version
# Mansour Amirfathi Version 1.0 11/11/11
#****************************************

package require Tcl 8.3
package provide snps_verilog_search 1.0
package require synannex

namespace eval snps_verilog_search {
}
proc ::snps_verilog_search::verilog_search {args} {
    set argCount [ llength $args ]
    if { $argCount == 1 || $argCount ==3 } {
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
        error " wrong # args: should be msearch Search_Obj < -daidir dai_Name>"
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

    # generate the list with design files
    # check if the file exsists or create it.
    if {[info exists ::env(TMPDIR)]} {
        set tmpdir $::env(TMPDIR)
    } else {
        set tmpdir "/tmp"
    }
    set FileName  [file join $tmpdir ".snps.files.dve.[senv pid]"]
    if { ![file exists $FileName] } {
        exec cat $dve_debug_db | grep "file fid=.*path=" | cut -d \" -f 4 > $FileName
    }

    # read the file list
    set fp [open $FileName r]
    set file_data [read $fp]
    close $fp

    set res ""

    foreach ifile $file_data {
        ### ignore too muh space between 2 word like " task        xyz"
        # ignore space between 2 word!!!!
        if { [llength $Obj] > 1 } {
            set NewObj "[lindex $Obj 0]"
            for { set i 1 } { $i < [llength $Obj]} { incr i} {
                append NewObj " *[lindex $Obj $i]"
            }
        } else {
            set NewObj $Obj
        }
        set rc [catch { exec grep -n -w  -H "$NewObj"  $ifile } msg]
        if { $msg != "child process exited abnormally" } {
            set S1 [split $msg \n]
            for {set i 0} { $i < [llength $S1]} { incr i} {
                set S2 [string map { ; ""} [lindex $S1 $i]]
                #remove comment line
                set CLine [string first "//" [string trim [lindex [split $S2 :] 2]]]
                if { $CLine <0 } {
                    append res "[lindex [split $S2 :] 0] : [lindex [split $S2 :] 1]  ([lindex [split $S2 :] 2])\n"
                }
            }
        }
    }

    return $res
}
