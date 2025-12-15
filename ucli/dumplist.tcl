#
#    Copyright (c) 2003 Synopsys...
#
#
#    File:    dumplist.tcl
#    Summary: Synopsys UCLI dump command details
#
#    Author: Mansour

package require Tcl 8.3
package require dump

package provide dumplist 1.0


;#
;#  Extend the 'synopsys::' package to support 'dump' and 'fanin'
;#
namespace eval synopsys {

    proc dumplist { args } {
        dumplist::dumplist $args
    }

    proc writelist { args } {
        dumplist::writelist $args
    }
}
;# ------------------------------------------------------------
;#  Dump namespace
;# ------------------------------------------------------------
namespace eval dumplist {
}

global fhandle
global FileName
global DELTA
global GDELTA
global RADIX
global DefaultRadix

set fhandle ""
set FileName ""
set DELTA ""
set GDELTA ""
set RADIX ""
set DefaultRadix "symbolic"

#generate a hex string based on date stamp

#The following code is for dumplist capablitity.
#Ideally this should live in it's own package on ucli side of things.
#TODO for 9006 and above I think is to migrate it there.

#generate a fairly unique number for use in config file names
proc dumplist::makeTimeStamp {} {

    set _dl_tstamp [clock format [clock seconds] -format {%y%j%H%M%S}]
    set _dl_tstamp_out [format "%s" $_dl_tstamp]
    return $_dl_tstamp_out
}

#######################################
#CheckScope
######################################
proc dumplist::CheckScope {inpArgs} {

    set current_scope [scope]
    if { [string length [string map {"\{" ""} [string map {"\}" ""} $inpArgs ]]] == 0} {
        puts " You didn't specify any signal. You need to add atleast one signal to the dumplist command"
        return -code error
    }
    if {[string first "/" $inpArgs] == -1 && [string first "." $inpArgs] == -1 } {
        puts " Error: invalid scope. Please verify the full path to scope instance is correct"
        puts " You can only use absolute path even for the top level signals"
        return -code error
    }
}

########################################
# CheckArgs
# checks if Argument sare valid or not
#######################################
proc dumplist::CheckArgs {inpArgs} {
    set argCount [ llength $inpArgs ]
    if {[string first "-" $inpArgs] == 0} {
        puts "wrong Arrguments"
        if {$argCount >1} {
            writelist -help
        } else {
            dumplist -help
        }
        return -code error
    }
}

##################################################################
# This procedure will open a config file
##################################################################
proc dumplist::OpenFile {} {
    global FileName
    global fhandle

    if {[string length $FileName] == 0 } {
        set FileName "snps_list_[makeTimeStamp].cfg"
    }


    if {![file exist $FileName]} {
        set fhandle [open $FileName  w ]
        puts "opening the config file $FileName"
    }
}

#####################################################
# RemoveBrackets: will remove brackets for bit select
# dump command will dump the whole vector. Part selection
# is handling in vpd2vcs
# Modified by Mansour 6/6/09
#####################################################
proc dumplist::RemoveBrackets {inpArgs} {
    set HDLSig ""
    set StringLength [string length $inpArgs]
    if { [ string last "\]" $inpArgs] == [expr $StringLength -2 ] }  {
        set lp [ string last "\[" $inpArgs]
        set HDLSig  [string trim [string range $inpArgs 0 [expr $lp -1 ]] "\{"]
    } else {
        set HDLSig $inpArgs
    }
    return $HDLSig
}


############################################
# CheckString:
# This proc will find if it is a group of
# signals or only one signal.
# Modified by Mansour 6/6/09
############################################
proc dumplist::CheckString {args} {
    set two [lindex $args 0]
    set first [lindex $two 0]
    set second [lindex $two 1]
    if {$second != ""} {
        set sigs [split $second]
    } else {
        set sigs [split $first]
    }
    set cnt 0
    for { set i 0 } { $i < [llength $sigs] } { incr i } {
        if { [lindex $sigs $i] != ""} {
            incr cnt
        }
    }
    return $cnt
}


#############################################
# DumpSig:
# this dumps signals
# Modified by Mansour  6/6/09
#############################################
proc dumplist::DumpSig {args} {
    global DELTA

    set final_sig ""
    set two [lindex $args 0]
    set first [lindex $two 0]
    set second [lindex $two 1]
    if {$second != ""} {
        set sigs [split $second]
    } else {
        set sigs [split $first]
    }
    for { set i 0 } { $i < [llength $sigs] } { incr i } {
        if { [lindex $sigs $i] != ""} {
            set s1 [RemoveBrackets [lindex $sigs $i]]
            CheckScope $s1
            if { [ string last "\]" $s1] == -1 || [string last "\}" $s1] == -1} {
                set final_sig "{"
                append final_sig "$s1 }"
            } else {
                set final_sig  $s1
            }

            dump -add $final_sig
            if {$DELTA != "" } {
                dump -deltaCycle on -fid [dump -file [senv vpdFile]]
            }
        }
    }
}

############################################################
# This is main proc to dump and creat e aconfiguration file
# Updated 6/6/09 by Mansour for brace and generated scope name issues
############################################################
proc dumplist::dumplist {inpArgs} {
    global fhandle
    global FileName
    global RADIX
    global DELTA
    global GDELTA
    global DefaultRadix

    set SIGNALS ""
    set DELTA ""
    set LABEL ""

    set argCount [ llength $inpArgs ]
    set usageHelp {usage:
        dumplist -label gp28 /top/tb/dut1/gp28    |
        dumplist /top/tb/clk                      |
        dumplist { /top/dut1/gp28[7:0] }          |
        dumplist {noa_ch2
            {/top/dut1/gp28
        /top/dut1/gp34 }}
        dumplist -radix hex { /top/dut1/gp28[7:0] } |

        dumplist -delta  /top/tb/clk

        dumplist -radix <hex, bin and symbolic>
        "we support only: hexadecimal, binary and symbolic (default)"
        "dumplist -radix bin without passing any signal will change the default radix"

        dumplist -help
    }

    if {$argCount == 0} {
        puts "wrong # inpArgs: should be one of..."
        ## Display Usage and Example ##
        puts $usageHelp
        return -code error
    }
    for { set idx 0 } {$idx < $argCount} { incr idx } {
        set flag [lindex $inpArgs $idx]
        switch -glob -- $flag {
            -radix {
                set RADIX [lindex $inpArgs [expr $idx + 1 ]]
                incr idx
                if { [string first "d" [string tolower $RADIX]] == 0 } {
                    puts "\[NYI\]: we don't support Radix $RADIX"
                    return -code error
                }
                if { [string first "h" [string tolower $RADIX]] == 0 } {
                    set RADIX hexadecimal
                }
                if { [string first "b" [string tolower $RADIX]] == 0 } {
                    set RADIX binary
                }
                if { [string first "o" [string tolower $RADIX]] == 0 } {
                    puts "\[NYI\]: we don't support Radix $RADIX"
                    return -code error
                }
            }
            -label {
                set LABEL "-label [lindex $inpArgs [expr $idx + 1 ]]"
                incr idx
            }
            -delta {
                set DELTA "-delta"
            }
            -help {
                ## Display Usage and Example ##
                puts $usageHelp
                return -code error
            }
            default {
                set SIGNALS [lindex $inpArgs $idx]
                CheckArgs $SIGNALS
                OpenFile
            }
        }
    }
    if { [string length $SIGNALS] > 0 } {
        DumpSig $SIGNALS
        if {[string length $RADIX] > 0 } {
            puts $fhandle  "radix $RADIX"
        } else {
            puts $fhandle  "radix $DefaultRadix"
        }
        if { [CheckString $SIGNALS] > 1 || [ string last "\]" $SIGNALS] > -1 || [ string last "\)" $SIGNALS] > -1 } {
            puts $fhandle "dumplist $LABEL $DELTA  {  $SIGNALS  }"
        } else {
            puts $fhandle "dumplist $LABEL $DELTA $SIGNALS "
        }
    } else {
        if {[string length $RADIX] > 0 } {
            set DefaultRadix $RADIX
        }
        if {[string length $DELTA] > 0 } {
            set GDELTA "-delta"
        }
    }

}


###########################################
# This is the second main proc. It will
# use the generated configuration from dumplist
# it will call vpd2vcd and use the opened vpd file.
# This proc will delete the configuration file
# unless we use -s switch to save it for debugging
#########################################
proc dumplist::writelist {wArgs} {

    global fhandle
    global FileName
    global GDELTA
    global DELTA

    set WFileName "snps_list.dump"
    set SaveConfig 0
    set wArgCount [ llength $wArgs ]
    set argCount 0
    set NoPrefix ""
    set Vpd2VcdArgs ""
    set usageHelp {usage:
        writelist -o <file name>
        -s : to save generated config file.
        -noprefix: removes prefix for hexadecimal and binary format
        -vpd2vcd : you can pass vpd2vcd command line options
        dumplist -help
    }

    if {$wArgCount == 0} {
        set wArgCount 1
    }

    for { set idx 0 } {$idx < $wArgCount} { incr idx } {
        set flag [lindex $wArgs $idx]
        switch -glob -- $flag {
            -o {
                set WFileName [lindex $wArgs [expr $idx + 1 ]]
                incr idx
            }
            -s {
                set SaveConfig 1
            }
            -noprefix {
                set NoPrefix "-noprefix"
            }
            -vpd2vcd {
                set Vpd2VcdArgs [lindex $wArgs [expr $idx + 1 ]]
                incr idx
            }
            -help {
                ## Display Usage and Example ##
                puts $usageHelp
                return -code error
            }
            default {
                set OF [lindex $wArgs $idx]
                CheckArgs $OF 2
            }
        }
    }
    # check if config file and vpd file exists
    if {![file exist $FileName]} {
        puts "Error: The config file $FileName doesn't exist. please check if you run dumplist before calling writelist."
        return -code error
    }
    if {[string length $GDELTA] == 0 } {
        set GDELTA "-stable"
    }

    dump -flush [dump -file [senv vpdFile]]

    #for debug puts "executing vpd2vd with -f $FileName $GDELTA [senv vpdFile] $WFileName $NoPrefix $Vpd2VcdArgs"
    exec vpd2vcd -f $FileName $GDELTA [senv vpdFile] $WFileName $NoPrefix $Vpd2VcdArgs
    if {$SaveConfig == 0 } {
        exec rm -rf $FileName
    }
}
