
#
#    Copyright (c) 2004 Synopsys...
#
#
#    File:    uip.tcl
#    Summary: Synopsys uip package
#             Routines associated with UIP power profiling support
package require Tcl 8.3
package provide uip 1.0

;#
;# Extend the 'synopsys' package to support 'uip'
;#
namespace eval synopsys {

    proc uip { args } {
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "uip" ]
        if {$validState != "OK" } {
            return -code error $validState
        }

        if {[synUtils::matches "-help" $args] } {
            return [help synopsys::uip]
        }

        register::preExists "synopsys::uip" [list $args]

        # parse command and options
        eval uip::_parseOptions $args

        # send ICL to the tool and get a tool response
        set iclRtn [uip::_issueICL]
        register::postExists "synopsys::uip" $iclRtn [list $args]

        # format output
        return [ uip::_formatOutput $iclRtn ]
    }
}

;#----------------------------------------------------------------
;# uip namespace
;#----------------------------------------------------------------

namespace eval uip {
    variable Var ;# array containning args from cmd line
    variable Action; # array containning action from cmd line
}

;#---------------------------------------------------------------
;# uip initialization routins
;#---------------------------------------------------------------
proc uip::_init { } {

}

namespace eval uip { _init } ;# force initial settings

;#---------------------------------------------------------------
;# uip procedures
;#---------------------------------------------------------------
proc uip::_parseOptions { args } {
    variable Var
    variable Action

    array unset Var
    array unset Action
    set argCount [ llength $args ] 
    for { set idx  0 } {$idx < $argCount} { incr idx } {
        set flag [lindex $args $idx]
        switch -glob -- $flag {
            -list {
                set Var(List) 1;
                incr idx;
                set Action(List) [lindex $args $idx]
            }            
            -domain {
                set Var(Domain) 1;
                incr idx;
                set Var(DomainName) [lindex $args $idx]
            }
            -defined {
                if { $argCount == 1 } {
                    set Var(Defined) 1; 
                } else {
                    return -code error [synUtils::ucliMsgReport UCLI-060 $flag uip]
                }
            }
            -init {
                if { $argCount == 1 } {
                    set Var(Init) 1; 
                } else {
                    return -code error [synUtils::ucliMsgReport UCLI-060 $flag uip]
                }
            }
            -close {
                if { $argCount == 1 } {
                    set Var(Close) 1; 
                } else {
                    return -code error [synUtils::ucliMsgReport UCLI-060 $flag uip]
                }
            }
            -output_dir {
                set Var(Output) 1; 
                if { $argCount == 1 } {
                    break;
                } else {
                    incr idx;
                    set parm [lindex $args $idx]
                    if { ![string compare "-set" $parm] } {
                        set Action(Output) 1;
                        incr idx;
                        set Var(OutputPath) [lindex $args $idx]
                        break;
                    } 
                }
            }
            -total {
                set Var(Total) 1
                incr idx;
                set Action(Total) [lindex $args $idx]
            }
            -mode {
                set Var(Mode) 1
                if { $argCount == 1 } {
                    break;
                } else {
                    incr idx;
                    set parm [lindex $args $idx]
                    set Var(ModeType) [string range $parm 1 end]
                }
            }
            -dump {
                set Var(Dump) 1
                incr idx;
                set parm [lindex $args $idx]
                set Action(Dump) [string range $parm 1 end]
            }
            -bucket {
                set Var(Bucket) 1
            }
            -config_file {
                set Var(BucketConfig) 1
                incr idx
                set parm [lindex $args $idx]
                if { ![string compare "-default" $parm] } {
                    set Action(BucketConfigImport) 1
                    set Var(BucketConfigFile) ""
                } elseif { ![string compare "-import" $parm] } {
                    set Action(BucketConfigImport) 1
                    incr idx
                    set Var(BucketConfigFile) [lindex $args $idx]
                } elseif { ![string compare "-export" $parm] } {
                    set Action(BucketConfigImport) 0
                    incr idx
                    set Var(BucketConfigFile) [lindex $args $idx]
                }
            }
            -name {
                incr idx
                set Var(BucketName) [lindex $args $idx]
            }
            -enable {
                if { [info exists Var(Bucket)] && [info exists Var(BucketName)] } {
                    set Action(BucketEnable) 1
                } else { return -code error [synUtils::ucliMsgReport UCLI-021 "uip -name $flag" uip] }
            }
            -disable {
                if { [info exists Var(Bucket)] && [info exists Var(BucketName)] } {
                    set Action(BucketEnable) 0
                } else { return -code error [synUtils::ucliMsgReport UCLI-021 "uip -name $flag" uip] }
            }
            -threshold -
            -atc_threshold - 
            -weight {
                if { [info exists Var(Bucket)] && [info exists Var(BucketName)] } {
                    set Var(BucketProperty) [string range $flag 1 end]
                    incr idx
                    set Var(BucketPropertyWeight) [lindex $args $idx]
                } else {
                    return -code error [synUtils::ucliMsgReport UCLI-021 "uip -name $flag" uip]
                }
            }
            -create_from {
                incr idx
                set start $idx
                for {  } {$idx < $argCount} {incr idx} {
                    set arg [lindex $args $idx]
                    if {[string match "-*" $arg]} break 
                }
                set Var(Bucket_list) [lrange $args $start $idx] 
                set Var(Bucket_list_len) [expr {$idx - $start}]
                set Var(BucketPropertyWeight) 0
            }
            -delete {
                set Var(BucketDelete) 1
            }
        }
    }
    # verify legal argument combinations
    return [ _verifyArgCombo ] 
}


;#
;# Verify that if any argument combinations were specified
;# that they form a legal set
;#

proc uip::_verifyArgCombo { } {
    variable Var
    variable Action
    if { [info exists Var(Defined)] || [info exists Var(Init)] || [info exists Var(Close)] } {
        return
    }

    # list command
    if { [info exists Var(List)]  && [ info exists Action(List) ] && [ info exists Var(Domain) ] && [ info exists Var(DomainName) ] } {
        return
    }

    # output command
    if { [info exists Var(Output)] } {
        if { [info exists Action(Output)] && [info exists Var(OutputPath)] } return
        return
    }  

    # total command
    if { [info exists Var(Total)] && [info exists Action(Total)] } { return }

    # mode command
    if { [info exists Var(Mode)] } {
        if { [info exists Var(ModeType)] } { return }
        return
    }

    # dump command
    if { [info exists Var(Dump)] && [info exists Action(Dump)] } {
        return
    }  

    # bucket command
    if { [info exists Var(Bucket)] } {
        # config command
        if { [info exists Var(BucketConfigFile)] && [info exists Action(BucketConfigImport)] } return
        # enable | disable
        if  { [info exists Var(BucketName)] && [info exists Action(BucketEnable)] } return
        # set property
        if  { [info exists Var(BucketName)] && [ info exists Var(BucketProperty) ] && [info exists Var(BucketPropertyWeight)] }  return 
        #  create_from
        if { [info exists Var(BucketName)] && [info exists Var(Bucket_list)]} return
        # delete
        if { [info exists Var(BucketName)] && [info exists Var(BucketDelete)] } return
    }
    return -code error [synUtils::ucliMsgReport UCLI-068 uip uip]
}

;#
;# Issue the correct ICL command given the arguments specified
;#
proc uip::_issueICL { } {
    variable Var
    variable Action
    if { [ info exists Var(Defined) ] } {
        return [synUtils::sendTool2 _icl_simxlzebu_UipDefined]
    }

    if { [ info exists Var(Init) ] } {
        return [synUtils::sendTool2 _icl_simxlzebu_UipInit]
    }

    if { [ info exists Var(Close) ] } {
        return [synUtils::sendTool2 _icl_simxlzebu_UipClose]
    }

    if { [ info exists Var(List) ] } {
        set action $Action(List)
        switch -glob -- $action {
            enabled {
                return [ synUtils::sendTool2 _icl_simxlzebu_UipGetBucketsStatus $Var(DomainName) ]
            }
            default {
                return [ synUtils::sendTool2 _icl_simxlzebu_UipGetBucketsProperty $action $Var(DomainName) ]
            }
        }
    }

    if { [ info exists Var(Output) ] } {
        if { [info exists Action(Output)] && [info exists Var(OutputPath)] } {
            return [ synUtils::sendTool2 _icl_simxlzebu_UipSetOutputDir $Var(OutputPath) ]
        }
        return [ synUtils::sendTool2 _icl_simxlzebu_UipGetOutputDir ]
    }

    if { [info exists Var(Total)] } {
        return [ synUtils::sendTool2 _icl_simxlzebu_UipGetBucketTotal $Action(Total) ]
    }

    if { [info exists Var(Mode)] } {
        if { [info exists Var(ModeType)] } {
            return [ synUtils::sendTool2 _icl_simxlzebu_UipSetMode $Var(ModeType) ]
        }
        return [ synUtils::sendTool2 _icl_simxlzebu_UipGetMode ]
    }

    if { [info exists Var(Dump)] } {
        return [ synUtils::sendTool2 _icl_simxlzebu_UipDump $Action(Dump) ]
    }

    if { [info exists Var(Bucket)] } {
        # config command
        if { [info exists Var(BucketConfigFile)] && [info exists Action(BucketConfigImport)] } {
            return [ synUtils::sendTool2 _icl_simxlzebu_UipSetBucketConfig $Var(BucketConfigFile) $Action(BucketConfigImport) ]
        }
        # enable | disable
        if  { [info exists Var(BucketName)] && [info exists Action(BucketEnable)] } {
            return [ synUtils::sendTool2 _icl_simxlzebu_UipEnableBucket $Var(BucketName) $Action(BucketEnable) ]
        }
        # set property
        if  { [info exists Var(BucketName)] && [info exists Var(BucketProperty) ] && [info exists Var(BucketPropertyWeight)] } {
            return [ synUtils::sendTool2 _icl_simxlzebu_UipSetBucketProperty $Var(BucketName) $Var(BucketProperty) $Var(BucketPropertyWeight) ]
        }

        # create from
        if { [info exists Var(BucketName)] && [info exists Var(Bucket_list)]} {
            return [ synUtils::sendTool2 _icl_simxlzebu_UipCreateBucket $Var(BucketName) $Var(Bucket_list) $Var(Bucket_list_len) $Var(BucketPropertyWeight) ]
        } 
        # delete
        if { [info exists Var(BucketName)] && [info exists Var(BucketDelete)] } {
            return [ synUtils::sendTool2 _icl_simxlzebu_UipDeleteBucket $Var(BucketName) ]
        } 
    }
}

proc uip::_formatOutput { iclRtn } {
    return $iclRtn
}

;#-------------------------------------------------------------------
;#  Man/help for 'uip'
;#-------------------------------------------------------------------

helpdoc set {synopsys::uip} {
    brief    [uip::_manUipText]
    usage    [uip::_manUipUsage]
    options  { subst }
}

;#  Callable from outside
;#  usage: uip::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
proc uip::help { {type text} } {
    set msg ""
    switch -glob -- $type {
        text { append msg [_manUipText ] }
        info { append msg [_manUipInfo ] }
        default { append msg [_manUipInfo] }
    }
    return $msg
}

proc uip::_manUipText { } {
    return "Support UIP Power Profiling in SimXL. This command is available in SimXL mode only"
}

;#
;#  Return the valid options for the command '-info'
;#
proc uip::_manUipInfo { } {
    set msg "uip\t\t"
    append msg "[_manUipText]\n"
    append msg "usage:\n"
    append msg "[_manUipUsage]\n"
    return [string trim $msg]
}

proc uip::_manUipUsage { } {
    append msg "[_manUipDefined] \n"
    append msg "[_manUipInit] \n"
    append msg "[_manUipClose] \n"
    append msg "[_manUipList] \n"
    append msg "[_manUipOutputDir] \n"
    append msg "[_manUipTotal] \n"
    append msg "[_manUipMode] \n"
    append msg "[_manUipBucket] \n"
    append msg [_manUipDump]
}

proc uip::_manUipDefined { } {
    set msg "      uip -defined"
    return $msg
}

proc uip::_manUipInit { } {
    set msg "      uip -init"
    return $msg
}

proc uip::_manUipClose { } {
    set msg "      uip -close"
    return $msg
}

proc uip::_manUipList { } {
    set msg "      uip -list atc_threshold|enabled|threshold|weight -domain <name>"
    return $msg
}

proc uip::_manUipOutputDir { } {
    set msg "      uip -output_dir \[-set <path>\]"
    return $msg
}

proc uip::_manUipTotal { } {
    set msg "      uip -total weight|threshold|atc_threshold"
    return $msg
}

proc uip::_manUipMode { } {
    set msg "      uip -mode \[-per_bucket|-total_bucket\]"
    return $msg
}

proc uip::_manUipBucket { } {

    set msg "      uip -bucket -config_file \[-default|-import <path>|-export <path>\] \n"
    append msg "      uip -bucket -name <name> -enable|-disable \n"
    append msg "      uip -bucket -name <name> -threshold|-atc_threshold|-weight <value> \n"
    append msg "      uip -bucket -name <name> -create_from <bucket_list> \n"
    append msg "      uip -bucket -name <name> -delete"
    return $msg
}

proc uip::_manUipDump { } {

    set msg "      uip -dump -enable|-disable"
    return $msg
}
