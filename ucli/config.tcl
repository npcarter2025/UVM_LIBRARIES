#
#    Copyright (c) 2003 Synopsys...
#
#
#    File:    config.tcl
#    Summary: Synopsys config package
#             Routines associated with configuration variables within the tool
#             For example:
#                synopsys::config                    // lists current config
#                synopsys::config -radix <base>      // set default base
#                synopsys::config -elements <number> // set max elements returned
#
#    Author:  Leigh Brady

package require Tcl 8.3
package require reverse
package require checkpoint

package provide config 1.0

;#
;#  Extend the 'synopsys' package to support 'config'
;#
namespace eval synopsys {

    proc config { args } {
        variable env

        if { [synUtils::matches "-help" $args] } {
            return [help synopsys::config]
        }

        register::preExists "synopsys::config" [list $args]

        ;# first time thru, initialize timebase from synopsys::env
        if { $config::env(timebase) == "" } {
            if { [info exists synopsys::env(timeBase)] } {
                set config::env(timebase) [join $synopsys::env(timeBase) ""]
            } else {
                set config::env(timebase) [join $synopsys::env(timePrecision) ""]
            }
        }

        # no arguments to config -- list config frame
        if { $args == "" } {
            set iclRtn [config::_getEnvSettings]
        } else {            ;# parse command and options
            set autoCheckpointsOld [config::generatingAutoCheckpoints]
            set reverseDebugOld $config::env(reversedebug)
            set allowAutoCheckpoint 1
            eval config::_parseOptions $args

            if { [info exists config::Var(followactivescope)] } {
                ;# no ICL needed for followactivescope
                set iclRtn $config::Var(followactivescope)

            } elseif { [info exists config::Var(ignore_run_in_proc)] } {
                ;# no ICL needed for ignore_run_in_proc
                set iclRtn $config::Var(ignore_run_in_proc)

            } elseif { [info exists config::Var(onerror)] } {
                ;# no ICL needed for onerror
                set iclRtn $config::env(onerror)

            } elseif { [info exists config::Var(sourcedirs)] } {
                ;# no ICL needed for sourcedirs
                set iclRtn $config::env(sourcedirs)

            } elseif { [info exists config::Var(prompt)] } {
                ;# no ICL needed for prompt
                set iclRtn $config::env(prompt)

            } elseif { [info exists config::Var(reset)] } {
                ;# no ICL needed for reset
                set iclRtn $config::env(reset)

            } elseif { [info exists config::Var(resultlimitmsg)] } {
                ;# no ICL needed for resultlimitmsg
                set iclRtn $config::env(resultlimitmsg)
            } elseif { [info exists config::Var(doverbose)] } {
                ;# no ICL needed for doverbose
                set iclRtn $config::env(doverbose)
            } elseif { [info exists config::Var(cmdecho)] } {
                ;# no ICL needed for cmdecho
                set iclRtn $config::env(cmdecho)
            } elseif { [info exists config::Var(autocheckpoint)] } {
                ;# no ICL needed for autocheckpoint
                set iclRtn $config::env(autocheckpoint)
            } elseif { [info exists config::Var(ckptfsdbcheck)] } {
                ;# no ICL needed for ckptfsdbcheck
                set iclRtn $config::env(ckptfsdbcheck)
            } elseif { [info exists config::Var(precheckpoint)] } {
                ;# no ICL needed for precheckpoint
                set iclRtn $config::env(precheckpoint)
            } elseif { [info exists config::Var(postcheckpoint)] } {
                ;# no ICL needed for postcheckpoint
                set iclRtn $config::env(postcheckpoint)
            } elseif { [info exists config::Var(checkpointdepth)] } {
                ;# no ICL needed for checkpointdepth
                set iclRtn $config::env(checkpointdepth)
            } elseif { [info exists config::Var(stopcheckpoints)] } {
                ;# no ICL needed for stopcheckpoints
                set iclRtn $config::env(stopcheckpoints)
            } elseif { [info exists config::Var(uvmcheckpoints)] } {
                ;# no ICL needed for uvmcheckpoints
                set iclRtn $config::env(uvmcheckpoints)
            } elseif { [info exists config::Var(uvmdebugpoints)] } {
                ;# no ICL needed for uvmdebugpoints
                set iclRtn $config::env(uvmdebugpoints)
            } elseif { [info exists config::Var(virtualcheckpoints)] } {
                ;# no ICL needed for virtualcheckpoints
                set iclRtn $config::env(virtualcheckpoints)
            } elseif { [info exists config::Var(checkpointcompression)] } {
                ;# no ICL needed for checkpointcompression
                set iclRtn $config::env(checkpointcompression)
            } elseif { [info exists config::Var(debugpoints)] } {
                ;# no ICL needed for debugpoints
                set iclRtn $config::env(debugpoints)
            } elseif { [info exists config::Var(debugpointinterval)] } {
                ;# no ICL needed for debugpointinterval
                set iclRtn $config::env(debugpointinterval)
            } elseif { [info exists config::Var(reversedebug)] } {
                ;# no ICL needed for reversedebug
                if {$reverseDebugOld != $config::env(reversedebug)} {
                    reverse::updateConfig
                }
                set iclRtn $config::env(reversedebug)

                # The above call will already create an automatic 
                # checkpoint, no need to create one more.
                set allowAutoCheckpoint 0
            } elseif { [info exists config::Var(keepfuture)] } {
                if {"$config::env(keepfuture)"=="on"} {
                    reverse::setKeepFuture 1
                } else {
                    reverse::setKeepFuture 0
                }
                set iclRtn $config::env(keepfuture)
	    } elseif { [info exists config::Var(reverse_cbreakpoints)] } {
                ;# internal-use-only
		        ;# no ICL needed for reverse_cbreakpoints
		        set iclRtn $config::env(reverse_cbreakpoints)
            } elseif { [info exists config::Var(autodumphierarchy)] } {
                ;# no ICL needed for autodumphierarchy
                set iclRtn $config::env(autodumphierarchy)
            } elseif { [info exists config::Var(expandvectors)] } {
                ;# no ICL needed for expandvectors
                set iclRtn $config::env(expandvectors)
            } elseif { [info exists config::Var(uclisourceretvalue)] } {
                ;# no ICL needed for uclisourceretvalue
                set iclRtn $config::env(uclisourceretvalue)
            } elseif { [info exists config::Var(uclisexprretvalue)] } {
                ;# no ICL needed for uclisexprretvalue
                set iclRtn $config::env(uclisexprretvalue)
            } elseif { [info exists config::Var(dumpdefault)] } {
                ;# no ICL needed for dumpdefault
                set iclRtn $config::env(dumpdefault)
            } elseif { [info exists config::Var(tclinfoscript)] } {
                ;# no ICL needed for tclinfoscript
                set iclRtn $config::env(tclinfoscript)
            } else {
                # send ICL to tool and get tool response
                set iclRtn [ config::_issueICL ]
                if {$iclRtn != "{}" && [llength $args] > 1} {
                    if {   [info exists config::Var(SyscAddPlainMembers)]
                        || [info exists config::Var(SyscAddSourceNames)]
                        || [info exists config::Var(SyscAddStructTypes)]
                    } {
                        # For these flags: If the return value is
                        # 'dontcare (on)' or 'dontcare (off)', discard
                        # the extra status info and set the config value
                        # to 'dontcare'.
                        # DVE needs this behavior.
                        config::_updateEntry [lindex $iclRtn 0]
                    } else {
                        config::_updateEntry $iclRtn
                    }
                }
            }

            set autoCheckpointsNew [config::generatingAutoCheckpoints]
            if {$allowAutoCheckpoint && $autoCheckpointsNew && !$autoCheckpointsOld} {
                # Always need to create a checkpoint when 
                # auto check pointing is enabled, except when
                # it was temporary disabled when executing reverse command.
                if {![reverse::executingReverseCommand]} { 
                    catch {checkpoint -add "" -automatic_time}
                }
            }
        }
        register::postExists "synopsys::config" $iclRtn [list $args]

        # return result
        return [ config::_formatOutput $iclRtn ]
    }
}


;# -----------------------------------------------------------
;#  Config namespace
;# -----------------------------------------------------------

namespace eval config {

    variable Var           ;# array containing args from cmd line
    variable env           ;# default rsource variables
    variable _ICL          ;# stor ICL with command options

    variable AutoMxForce   ;# value for the auto mx force object
    variable PromptProc    ;# pointer to prompt-generation proc
    variable Radix         ;# array containing valid radix
    variable TimeUnit      ;# array containing valid time unit
    variable Endofsim      ;# array containing valid finish actions
    variable FollowActiveScope ;# needed an extra integer variable to fast processing
    variable Stepintotblib     ;# value for avoid step into UVM
    variable Printrealasdouble     ;# print real #s using "%g", else use "%f".
    variable PrintrealasdoublePrecision ;# set real or doule precision.
    variable db_path; # set/get zebu db path
    variable SyscAddPlainMembers ;# valid values:  on/off/dontcare
    variable SyscAddSourceNames ;# valid values:  on/off/dontcare
    variable SyscAddStructTypes ;# valid values:  on/off/dontcare
    variable VhdlAssertIgnore ;# array containing valid levels of vhdl assert ignore
    variable VhdlAssertExit   ;# array containing valid levels of vhdl assert exit
    variable UcliSourceRetValue ;# valid values: on/off
    variable UcliSexprRetValue ;# valid values: on/off
    variable ShowNettypeResolvedType ;# valid values: on/off
    variable DefaultDumpType ;# valid values: evcd, vpd, fsdb, ztdb
    variable WildcardInEscExt ;# valid values: on/off
    variable TclInfoScript ;# valid values: on/off
    variable ZtdbWaveformCaptureSlicing ;# config for qiwc/fwc on seconds/total_sample/slices/is_auto
    variable ZtdbDynamicProbeSlicing ;# config for dynamic probe on seconds/total_sample/slices/is_auto
    variable UcliMemoryReadWriteMDA ;# config ucli memory read/write on mda on/off

    set AutoMxForce { on off ps }
    set Radix { binary decimal octal hexadecimal symbolic}
    set TimeUnit { fs 1fs 10fs 100fs ps 1ps 10ps 100ps ns 1ns 10ns 100ns
    us 1us 10us 100us ms 1ms 10ms 100ms s 1s 10s 100s }
    set Endofsim { noexit toolexit exit }
    set Stepintotblib { on off }
    set Printrealasdouble { on off }
    set SyscAddPlainMembers { on off dontcare }
    set SyscAddSourceNames { on off dontcare }
    set SyscAddStructTypes { on off dontcare }
    set VhdlAssertIgnore { notset noignore note warning error failure }
    set VhdlAssertExit { off warning error failure }
    set UcliSourceRetValue { on off }
    set UcliSexprRetValue { on off }
    set ShowNettypeResolvedType { on off }
    set DefaultDumpType { evcd vpd fsdb ztdb }
    set WildcardInEscExt { on off }
    set TclInfoScript { on off }
    set UcliMemoryReadWriteMDA { on off }

    # Fill ICl supported
    array set _ICL { radix _icl_configRadix \
                timebase _icl_configTimeUnit \
                endofsim _icl_finish \
                resultlimit _icl_configResultLimit \
                automxforce _icl_configAutoMxForce \
                vhdlassertignore _icl_vhdlAssertIgnore \
                vhdlassertexit _icl_vhdlAssertExit \
                stepintotblib _icl_configStepintotblib \
                printrealasdouble _icl_configPrintrealasdouble \
                printrealasdoubleprecision _icl_configPrintrealasdoublePrecision \
                db_path _icl_configZebuDbpath \
                checkpointgenerate _icl_configCheckpointGenerate \
                checkpointinterval _icl_configCheckpointInterval \
                restorecheckpoints _icl_configRestoreCheckpoints \
                syscaddplainmembers _icl_configSyscAddPlainMembers \
                syscaddsourcenames _icl_configSyscAddSourceNames \
                syscaddstructtypes _icl_configSyscAddStructTypes \
                shownettyperesolvedtype _icl_configShowNettypeResolvedType \
                wildcardinescext _icl_configWildcardInEscExt \
                waveform_capture_slicing _icl_configWaveformCaptureSlicing \
                dynamic_probe_slicing _icl_configDynamicProbeSlicing \
                uclimemoryreadwritemda _icl_configUcliMemoryReadWriteMDA \
            }

    # debug variables
    variable _cTrace    0 ;# debug trace variable

    # N.B.
    #      A second 'namespace eval config' exists that initializes
    #      the default settings.
}


;# -----------------------------------------------------------
;#  setup procs; called once when package is loaded
;# -----------------------------------------------------------
proc config::_init {} {
    _initArray 1   ;# set up an 'env' array with default settings
    return
}


;#
;#  Define and set default values
;#
proc config::_initArray { init } {
    variable env
    variable FollowActiveScope

    if { $init || $env(reset) == "on" } {

        set FollowActiveScope 0 ;# default is off
        lappend elements {automxforce on}
        lappend elements {radix symbolic}
        lappend elements {followactivescope auto}
        lappend elements {ignore_run_in_proc off}
        lappend elements {endofsim exit}
        lappend elements {onerror ""}
        lappend elements {onfail ""}
        lappend elements {timebase ""}
        lappend elements {sourcedirs ""}
        lappend elements {prompt default}
        lappend elements {reset on}
        lappend elements {resultlimit 1024}
        lappend elements {resultlimitmsg on }
        lappend elements {checkpointdepth 10}
        lappend elements {stopcheckpoints 0}
        lappend elements {uvmcheckpoints off}
        lappend elements {uvmdebugpoints off}
        lappend elements {virtualcheckpoints on}
        lappend elements {checkpointcompression low}
        lappend elements {checkpointdistribution hybrid}
        lappend elements {debugpoints 5}
        lappend elements {debugpointinterval 10}
        lappend elements {reversedebug off}
        lappend elements {keepfuture off}
        lappend elements {doverbose off }
        lappend elements {cmdecho on }
        lappend elements {autocheckpoint off }
        lappend elements {ckptfsdbcheck off }
        lappend elements {precheckpoint {synopsys::run synopsys::step synopsys::next} }
        lappend elements {postcheckpoint {} }
        lappend elements {autodumphierarchy off}
        lappend elements {expandvectors off}
        lappend elements {stepintotblib on}
        lappend elements {printrealasdouble off}
        lappend elements {printrealasdoubleprecision 6}
        lappend elements {syscaddplainmembers dontcare}
        lappend elements {syscaddsourcenames dontcare}
        lappend elements {syscaddstructtypes dontcare}
        lappend elements {vhdlassertignore notset}
        lappend elements {vhdlassertexit off}
        lappend elements {checkpointgenerate 0}
        lappend elements {restorecheckpoints 2}
        lappend elements {checkpointinterval 1000} ;# in milliseconds
	lappend elements {reverse_cbreakpoints off}
        lappend elements {shownettyperesolvedtype off}
        lappend elements {wildcardinescext off}
	lappend elements {uclimemoryreadwritemda on}

        foreach pair $elements {
            set env([lindex $pair 0]) [lindex $pair 1]
        }
    }

    return
}

namespace eval config { _init }  ;# force initial settings

proc config::resetTimebase {} {
    variable env

    set timePrecision [lindex $synopsys::env(timePrecision) 0]
    append timePrecision [lindex $synopsys::env(timePrecision) 1]
    set env(timebase) $timePrecision
}

;#
;#  Get the value of a configuration variable
;#
proc config::getEntry { name } {
    variable env

    if { ! [info exists env($name) ] } { return }

    return $env($name)
}
;#
;# Change the value of FollowActiveScope
;#
proc config::changeFollowActiveScope { value } {
    variable FollowActiveScope
    if {$value == $FollowActiveScope} {
        return
    }
    set FollowActiveScope $value
    synEnv::setEnvFollowUpdate
}

;# -----------------------------------------------------------
;#  Internal Config procedures
;# -----------------------------------------------------------
proc config::_parseOptions { args } {
    variable env
    variable Var

    array unset Var
    set errortype 0

    set argCount [ llength $args ]

    set flag [lindex $args 0]

    if { [string index $flag 0] == "-" } {
        set flag [string range $flag 1 end]  ;# discard leading '-'
    }

    if { $argCount > 1 } {
        set nextArg [string trim [lindex $args 1]]
    } else {
        set nextArg ""
    }

    # Backward compatibility for renamed config.
    if {$flag=="uvmerrorcheckpoints"} {
        set flag "uvmdebugpoints"
    }

    switch -glob -- $flag {
        automx* {
            if { ![synUtils::matches "automxforce" $flag] } {
                set errortype 1
            } elseif { $nextArg == "" } {
                set Var(Name) automxforce
            } else {
                set Var(AutoMxForce) $nextArg
            }
        }
        end* {
            if { ![synUtils::matches "endofsim" $flag] } {
                set errortype 1
            } elseif { $nextArg == "" } {
                set Var(Name) endofsim ;# get current setting only
            } else {
                set Var(Endofsim) $nextArg
            }
        }

        step* {
            if { ![synUtils::matches "stepintotblib" $flag] } {
                set errortype 1
            } elseif { $nextArg == "" } {
                set Var(Name) stepintotblib ;#
            } else {
                set Var(Stepintotblib) $nextArg
            }
        }

        printrealasdouble {
            if { ![synUtils::matches "printrealasdouble" $flag] } {
                set errortype 1
            } elseif { $nextArg == "" } {
                set Var(Name) printrealasdouble ;#
            } else {
                set Var(Printrealasdouble) $nextArg
            }
        }

        printrealasdoubleprecision {
            if { ![synUtils::matches "printrealasdoubleprecision" $flag] } {
                set errortype 1
            } elseif { $nextArg == "" } {
                set Var(Name) printrealasdoubleprecision ;#
            } else {
                set Var(PrintrealasdoublePrecision) $nextArg
            }
        }

        db_path {
            if { [info exists synopsys::env(hasZebu)] } {
                set Var(db_path) $nextArg
            } else {
                set errortype 1
            }
        }

        fol* {
            if { ![synUtils::matches "followactivescope" $flag] } {
                set errortype 1
            } elseif { $nextArg == "" } {
                set Var(Name) followactivescope ;# get current setting only
            } else {
                set Var(followactivescope) $nextArg
            }
        }
        ign* {
            if { ![synUtils::matches "ignore_run_in_proc" $flag] } {
                set errortype 1
            } elseif { $nextArg == "" } {
                set Var(Name) ignore_run_in_proc ;# get current setting only
            } else {
                set Var(ignore_run_in_proc) $nextArg
            }
        }
        def* -
        one* {
            ;# accept "defaulterrorscript" as a synonym for "onerror"
            ;# so we don't break any beta-site scripts

            if { ![synUtils::matches "onerror" $flag] &&
                ![synUtils::matches "defaulterrorscript" $flag] } {
                set errortype 1
            } elseif { $argCount == 1 } {
                set Var(Name) onerror ;# get current setting only
            } elseif { $argCount > 2 } {
                return -code error [synUtils::ucliMsgReport UCLI-111  "config $flag {script}" config]
            } else {
                set Var(onerror) $nextArg
            }
        }
        onf* {
            if { ![synUtils::matches "onfail" $flag] } {
                set errortype 1
            } elseif { $argCount == 1 } {
                set Var(Name) onfail ;# get current setting only
            } else {
                set Var(onfail) [string trim [join [lrange $args 1 end]]]
            }
        }
        pro* {
            if { ![synUtils::matches "prompt" $flag] } {
                set errortype 1
            } elseif { $argCount == 1 } {
                set Var(Name) prompt   ;# get current setting
            } else {
                set Var(prompt) $nextArg
            }
        }
        rad* {
            if { ![synUtils::matches "radix" $flag] } {
                set errortype 1
            } else {
                if { $nextArg == "" } {
                    set Var(Name) radix ;# get current setting only
                } else {
                    set Var(Radix) $nextArg
                }
            }
        }
        rese* {
            if { ![synUtils::matches "reset" $flag] } {
                set errortype 1
            } else {
                if { $nextArg == "" } {
                    set Var(Name) reset ;# get current setting only
                } else {
                    set Var(reset) $nextArg
                }
            }
        }
        sou* {
            if { ![synUtils::matches "sourcedirs" $flag] } {
                set errortype 1
            } elseif { $argCount == 1 } {
                set Var(Name) sourcedirs   ;# get current setting
            } else {
                ;# create a space-separated list
                set Var(sourcedirs) [string trim [join [lrange $args 1 end]]]
            }
        }

        syscaddpl* {
            if { ![synUtils::matches "syscaddplainmembers" $flag] } {
                set errortype 1
            } elseif { $nextArg == "" } {
                # for these flags: If the value is 'dontcare',
                # also return the effective value from simv.
                # DVE needs this behavior.
                set Var(SyscAddPlainMembers) $config::env(syscaddplainmembers)
            } else {
                set Var(SyscAddPlainMembers) $nextArg
            }
        }

        syscaddso* {
            if { ![synUtils::matches "syscaddsourcenames" $flag] } {
                set errortype 1
            } elseif { $nextArg == "" } {
                # for these flags: If the value is 'dontcare',
                # also return the effective value from simv.
                # DVE needs this behavior.
                set Var(SyscAddSourceNames) $config::env(syscaddsourcenames)
            } else {
                set Var(SyscAddSourceNames) $nextArg
            }
        }

        syscaddstr* {
            if { ![synUtils::matches "syscaddstructtypes" $flag] } {
                set errortype 1
            } elseif { $nextArg == "" } {
                # for these flags: If the value is 'dontcare',
                # also return the effective value from simv.
                # DVE needs this behavior.
                set Var(SyscAddStructTypes) $config::env(syscaddstructtypes)
            } else {
                set Var(SyscAddStructTypes) $nextArg
            }
        }

        shownettype* {
            if { ![synUtils::matches "shownettyperesolvedtype" $flag] } {
                set errortype 1
            } elseif { $nextArg == "" } {
                set Var(Name) shownettyperesolvedtype
            } else {
                set Var(shownettyperesolvedtype) $nextArg
            }
        }

        tim* {
            if { ![synUtils::matches "timebase" $flag] } {
                set errortype 1
            } elseif { $nextArg == "" } {
                set Var(Name) timebase ;# get current setting only
            } else {
                set Var(timeBase) $nextArg
                set idx 1
                synUtils::check_for_trailing_unit Var(timeBase) idx args
            }
        }
        resultlimit {
            if { ![synUtils::matches "resultlimit" $flag] } {
                set errortype 1

            } else {
                if { $nextArg == "" } {
                    set Var(Name) resultlimit ;# get current setting only
                } else {
                    set Var(resultlimit) $nextArg
                }
            }
        }
        uclimemoryreadwritemda {
            if { ![synUtils::matches "uclimemoryreadwritemda" $flag] } {
                set errortype 1
            } elseif { $nextArg == "" } {
                set Var(Name) uclimemoryreadwritemda ;#
            } else {
                set Var(uclimemoryreadwritemda) $nextArg
            }
        }
        uclisourceretvalue {
            if { ![synUtils::matches "uclisourceretvalue" $flag] } {
                set errortype 1

            } else {
                if { $nextArg == "" } {
                    set Var(Name) uclisourceretvalue;# get current setting only
                } else {
                    set Var(uclisourceretvalue) $nextArg
                }
            }
        }
        uclisexprretvalue {
            if { ![synUtils::matches "uclisexprretvalue" $flag] } {
                set errortype 1

            } else {
                if { $nextArg == "" } {
                    set Var(Name) uclisexprretvalue;# get current setting only
                } else {
                    set Var(uclisexprretvalue) $nextArg
                }
            }
        }
        tclinfoscript {
            if { ![synUtils::matches "tclinfoscript" $flag] } {
                set errortype 1

            } else {
                if { $nextArg == "" } {
                    set Var(Name) tclinfoscript;# get current setting only
                } else {
                    set Var(tclinfoscript) $nextArg
                }
            }
        }
        checkpointdepth {
            if { ![synUtils::matches "checkpointdepth" $flag] } {
                set errortype 1

            } else {
                if { $nextArg == "" } {
                    set Var(Name) checkpointdepth ;# get current setting only
                } else {
                    set Var(checkpointdepth) $nextArg
                }
            }
        }
        stopcheckpoints {
            if { $nextArg == "" } {
                set Var(Name) stopcheckpoints ;# get current setting only
            } else {
                set Var(stopcheckpoints) $nextArg
            }
        }
        ;# internal-use-only: used for reverse debug
        uvmcheckpoints {
            if { $nextArg == "" } {
                set Var(Name) uvmcheckpoints ;# get current setting only
            } else {
                set Var(uvmcheckpoints) $nextArg
            }
        }
        uvmdebugpoints {
            if { $nextArg == "" } {
                set Var(Name) uvmdebugpoints ;# get current setting only
            } else {
                set Var(uvmdebugpoints) $nextArg
            }
        }
        virtualcheckpoints {
            if { $nextArg == "" } {
                set Var(Name) virtualcheckpoints ;# get current setting only
            } else {
                set Var(virtualcheckpoints) $nextArg
            }
        }
        checkpointcompression {
            if { $nextArg == "" } {
                set Var(Name) checkpointcompression ;# get current setting only
            } else {
                set Var(checkpointcompression) $nextArg
            }
        }
        checkpointdistribution {
            if { $nextArg == "" } {
                set Var(Name) checkpointdistribution ;# get current setting only
            } else {
                set Var(checkpointdistribution) $nextArg
            }
        }
        debugpoints {
            if { $nextArg == "" } {
                set Var(Name) debugpoints ;# get current setting only
            } else {
                set Var(debugpoints) $nextArg
            }
        }
        debugpointinterval {
            if { $nextArg == "" } {
                set Var(Name) debugpointinterval ;# get current setting only
            } else {
                set Var(debugpointinterval) $nextArg
            }
        }
        dumpdefault {
            if { $nextArg == "" } {
                set Var(Name) dumpdefault ;# get current setting only
            } else {
                set Var(dumpdefault) $nextArg
            }
        }
        dynamic_probe_slicing {
            if { ![info exists synopsys::env(hasZebu)] } {
                set errortype 1
            } elseif { $nextArg == "" } {
                set Var(Name) dynamic_probe_slicing;#
            } else {
                set Var(Dynamic_probe_slicing) $nextArg
            }
        }
        reversedebug {
            if { $nextArg == "" } {
                set Var(Name) reversedebug ;# get current setting only
            } else {
                set Var(reversedebug) $nextArg
            }
        }
        keepfuture {
            if { $nextArg == "" } {
                set Var(Name) keepfuture ;# get current setting only
            } else {
                set Var(keepfuture) $nextArg
            }
        }
        ckptfsdbc* {
            if { ![synUtils::matches "ckptfsdbcheck" $flag] } {
                set errortype 1

            } else {
                if { $nextArg == "" } {
                    set Var(Name) ckptfsdbcheck ;# get current setting only
                } else {
                    set Var(ckptfsdbcheck) $nextArg
                }
            }
        }
        resultlimitm* {
            if { ![synUtils::matches "resultlimitmsg" $flag] } {
                set errortype 1

            } else {
                if { $nextArg == "" } {
                    set Var(Name) resultlimitmsg ;# get current setting only
                } else {
                    set Var(resultlimitmsg) $nextArg
                }
            }
        }
        dov* {
            if { ![synUtils::matches "doverbose" $flag] } {
                set errortype 1

            } else {
                if { $nextArg == "" } {
                    set Var(Name) doverbose ;# get current setting only
                } else {
                    set Var(doverbose) $nextArg
                }
            }
        }
        checkpointgenerate {
            if { ![synUtils::matches "checkpointgenerate" $flag] } {
                set errortype 1

            } else {
                if { $nextArg == "" } {
                    set Var(Name) checkpointgenerate
                } else {
                    set Var(checkpointgenerate) $nextArg
                }
            }
        }
        checkpointinterval {
            if { ![synUtils::matches "checkpointinterval" $flag] } {
                set errortype 1

            } else {
                if { $nextArg == "" } {
                    set Var(Name) checkpointinterval
                } else {
                    set Var(checkpointinterval) $nextArg
                }
            }
        }
	reverse_cbreakpoints {
	    if { ![synUtils::matches "reverse_cbreakpoints" $flag] } {
		set errortype 1

	    } else {
		if { $nextArg == "" } {
		    set Var(Name) reverse_cbreakpoints
		} else {
		    set Var(reverse_cbreakpoints) $nextArg
		}
	    }
	}
        ;# internal-use-only: used for reverse debug
        restorecheckpoints {
            if { ![synUtils::matches "restorecheckpoints" $flag] } {
                set errortype 1

            } else {
                if { $nextArg == "" } {
                    set Var(Name) restorecheckpoints
                } else {
                    set Var(restorecheckpoints) $nextArg
                }
            }
        }
        c* {
            if { ![synUtils::matches "cmdecho" $flag] } {
                set errortype 1

            } else {
                if { $nextArg == "" } {
                    set Var(Name) cmdecho;# get current setting only
                } else {
                    set Var(cmdecho) $nextArg
                }
            }
        }
        autocheck* {
            if { ![synUtils::matches "autocheckpoint" $flag] } {
                set errortype 1

            } else {
                if { $nextArg == "" } {
                    set Var(Name) autocheckpoint;# get current setting only
                } else {
                    set oldState $config::env(autocheckpoint)
                    if { [string match $oldState $nextArg] } {
                        set Var(Name) autocheckpoint;# get current setting only
                    } else {
                        set Var(autocheckpoint) $nextArg
                    }
                }
            }
        }
        precheck* {
            if { ![synUtils::matches "precheckpoint" $flag] } {
                set errortype 1
            } else {
                set nextArg [string trim [lindex $args 1]]
                if { $nextArg == "" } {
                    set Var(Name) precheckpoint;# get current setting only
                } else {
                    if { [ucliCore::isNativeUcliMode] == 1} { return }
                    if { [string match "-add" $nextArg] } {
                        ;# Add commands for pre checkpoint
                        for {set curIdx 2} {$curIdx < [llength $args]} { incr curIdx } {
                            set curItem  [string trim [lindex $args $curIdx]]
                            if { [lsearch -exact $config::env(precheckpoint) $curItem] == -1 } {
                                lappend Var(precheckpointAdd) $curItem
                            }
                        }
                    } elseif { [string match "-remove" $nextArg] } {
                        for {set curIdx 2} {$curIdx < [llength $args]} { incr curIdx } {
                            set curItem  [string trim [lindex $args $curIdx]]
                            set lidx [lsearch -exact $config::env(precheckpoint) $curItem]
                            set listVar [lreplace $config::env(precheckpoint) $lidx $lidx]
                            set env(precheckpoint) $listVar
                            if { $lidx != -1 } {
                                lappend Var(precheckpointRemove) $curItem
                            }
                        }
                    }
                }
            }
        }
        postcheck* {
            if { ![synUtils::matches "postcheckpoint" $flag] } {
                set errortype 1
            } else {
                set nextArg [string trim [lindex $args 1]]
                if { $nextArg == "" } {
                    set Var(Name) postcheckpoint;# get current setting only
                } else {
                    if { [ucliCore::isNativeUcliMode] == 1} { return }
                    if { [string match "-add" $nextArg] } {
                        ;# Add commands for post checkpoint
                        for {set curIdx 2} {$curIdx < [llength $args]} { incr curIdx } {
                            set curItem  [string trim [lindex $args $curIdx]]
                            if { [lsearch -exact $config::env(postcheckpoint) $curItem] == -1 } {
                                lappend Var(postcheckpointAdd) $curItem
                            }
                        }
                    } elseif { [string match "-remove" $nextArg] } {
                        for {set curIdx 2} {$curIdx < [llength $args]} { incr curIdx } {
                            set curItem  [string trim [lindex $args $curIdx]]
                            set lidx [lsearch -exact $config::env(postcheckpoint) $curItem]
                            set listVar [lreplace $config::env(postcheckpoint) $lidx $lidx]
                            set env(postcheckpoint) $listVar
                            if { $lidx != -1 } {
                                lappend Var(postcheckpointRemove) $curItem
                            }
                        }
                    }
                }
            }
        }
        autodump* {
            if { ![synUtils::matches "autodumphierarchy" $flag] } {
                set errortype 1
            } else {
                if { $nextArg == "" } {
                    set Var(Name) autodumphierarchy;# get current setting only
                } else {
                    set Var(autodumphierarchy) $nextArg
                }
            }
        }
        expa* {
            if { ![synUtils::matches "expandvectors" $flag] } {
                set errortype 1

            } else {
                if { $nextArg == "" } {
                    set Var(Name) expandvectors;# get current setting only
                } else {
                    set Var(expandvectors) $nextArg
                }
            }
        }
        vhdlassert* {
            if { [synUtils::matches "vhdlassertignore" $flag] } {
                set Var(vhdlassertignore) $nextArg
            } elseif { [synUtils::matches "vhdlassertexit" $flag] } {
                set Var(vhdlassertexit) $nextArg
            } else {
                set errortype 1
            }
        }
        wa* {
            if { ![info exists synopsys::env(hasZebu)] || ![synUtils::matches "waveform_capture_slicing" $flag] } {
                set errortype 1
            } elseif { $nextArg == "" } {
                set Var(Name) waveform_capture_slicing;#
            } else {
                set Var(Waveform_capture_slicing) $nextArg
            }
        }
        wi* {
            if { ![synUtils::matches "wildcardinescext" $flag] } {
                set errortype 1
            } elseif { $nextArg == "" } {
                set Var(Name) wildcardinescext;#
            } else {
                set Var(Wildcardinescext) $nextArg
            }
        }

        default {
            set errortype 1
        }
    }


    # test for errors
    if { $errortype } {
        ;#unknown or misspelled flag
        return -code error [synUtils::ucliMsgReport UCLI-003 '$flag' config]
    }

    # verify legal argument combinations
    return [ _verifyArgCombo $args]
}

proc config::_traceCheckpointOn {args} {
    variable env
    if { [info exists env(precheckpoint) ] } {
        set cmdCnt [llength $env(precheckpoint)]
        for {set idx 0} { $idx < $cmdCnt} { incr idx} {
            set curCmd [lindex $env(precheckpoint) $idx]
            trace add execution $curCmd enter {checkpoint::traceAdd }
        }
    }
    if { [info exists env(postcheckpoint) ] } {
        set cmdCnt [llength $env(postcheckpoint)]
        for {set idx 0} { $idx < $cmdCnt} { incr idx} {
            set curCmd [lindex $env(postcheckpoint) $idx]
            trace add execution $curCmd leave {checkpoint::traceAdd }
        }
    }
}

proc config::_traceCheckpointOff {args} {
    variable env
    if { [info exists env(precheckpoint) ] } {
        set cmdCnt [llength $env(precheckpoint)]
        for {set idx 0} { $idx < $cmdCnt} { incr idx} {
            set curCmd [lindex $env(precheckpoint) $idx]
            trace remove execution $curCmd enter {checkpoint::traceAdd }
        }
    }
    if { [info exists env(postcheckpoint) ] } {
        set cmdCnt [llength $env(postcheckpoint)]
        for {set idx 0} { $idx < $cmdCnt} { incr idx} {
            set curCmd [lindex $env(postcheckpoint) $idx]
            trace remove execution $curCmd leave {checkpoint::traceAdd }
        }
    }
}


# Return 1 if given option is enabled.
proc config::optionEnabled {option} {
    if { $option == "on" || $option == "yes" || $option == "true" } {
        return 1
    } else {
        return 0
    }
}


# Return 1 if given option is enabled.
proc config::optionDisabled {option} {
    if {$option == "off" || $option == "no" || $option == "false"} {
        return 1
    } else {
        return 0
    }
}


;#
;#  Verify that if any argument combinations were specified
;#  that they form a legal set
;#
proc config::_verifyArgCombo { args } {
    variable Var
    variable env
    variable FollowActiveScope

    set msg ""
    set type ""

    ;# only allow '-' or '<name>' but not both
    if {[array size Var] > 1} {
        #;Illegal option combination
        return -code error [synUtils::ucliMsgReport UCLI-063 "\"$args\"" config]
    }

    ;# config -automxforce [ on | off | ps ]
    if { [info exists Var(AutoMxForce) ] } {
        _isLegalAutoMxForceValue $Var(AutoMxForce)
    }
    ;# config -radix [ binary | octal | hexadecimal | decimal | symbolic]
    if { [info exists Var(Radix) ] } {
        _isLegalRadix $Var(Radix)
    }
    ;# config -timeBase [ fs | ps | ns | us | ms | s ]
    if { [info exists Var(timeBase) ] } {
        _isLegalTimeUnit $Var(timeBase)
    }
    ;# config -endofsim [ exit | noexit ]
    if { [info exists Var(Endofsim) ] } {
        _isLegalEndofsim $Var(Endofsim)
    }
    ;# config vhdlassertignore
    if { [info exists Var(vhdlassertignore) ] && $Var(vhdlassertignore) != ""} {
        _isLegalVhdlassertignore $Var(vhdlassertignore)
    }
    ;# config vhdlassertexit
    if { [info exists Var(vhdlassertexit) ] && $Var(vhdlassertexit) != "" } {
        _isLegalVhdlassertexit $Var(vhdlassertexit)
    }

    ;# config -stepintotblib [ on | off ]
    if { [info exists Var(Stepintotblib) ] } {
        _isLegalStepintotblib $Var(Stepintotblib)
    }

    ;# config -printrealasdouble [ on | off ]
    if { [info exists Var(Printrealasdouble) ] } {
        _isLegalPrintrealasdouble $Var(Printrealasdouble)
    }

    ;# config -printrealasdoubleprecision [ 6 ]
    if { [info exists Var(PrintrealasdoublePrecision) ] } {
        _isLegalPrintrealasdoublePrecision $Var(PrintrealasdoublePrecision)
    }

    ;# config -syscaddplainmembers [ on | off | dontcare ]
    if { [info exists Var(SyscAddPlainMembers) ] } {
        _isLegalSyscAddPlainMembers $Var(SyscAddPlainMembers)
    }

    ;# config -syscaddsourcenames [ on | off | dontcare ]
    if { [info exists Var(SyscAddSourceNames) ] } {
        _isLegalSyscAddSourceNames $Var(SyscAddSourceNames)
    }

    ;# config -syscaddstructtypes [ on | off | dontcare ]
    if { [info exists Var(SyscAddStructTypes) ] } {
        _isLegalSyscAddStructTypes $Var(SyscAddStructTypes)
    }

    ;# config -resultlimit [integer]
    if { [info exists Var(resultlimit) ] } {
        # test that a valid positive integers was given
        if { ! [string is integer -strict $Var(resultlimit)] || $Var(resultlimit) < 0 } {
            ;# flag value incorrect
            return -code error [synUtils::ucliMsgReport UCLI-001 "resultlimit" $Var(resultlimit) "a positive integer" config ]
        }
    }
    ;# config -checkpointdepth [integer]
    if { [info exists Var(checkpointdepth) ] } {
        # test that a valid positive integers was given
        if { ! [string is integer -strict $Var(checkpointdepth)] || $Var(checkpointdepth) < 2 || $Var(checkpointdepth) > 50} {
            ;# flag value incorrect
            return -code error [synUtils::ucliMsgReport UCLI-001 "checkpointdepth" $Var(checkpointdepth) "a positive integer greater than or equal to 2 not exceeding 50" config ]
        }
        if { $Var(checkpointdepth) > 100 } {
            set ret1 [synUtils::ucliMsgReportWarn UCLI-134 $Var(checkpointdepth)]
        }
        set env(checkpointdepth) $Var(checkpointdepth)
    }
    ;# config -checkpointgenerate
    if { [info exists Var(checkpointgenerate) ] } {
        # test that an integer is given
        if { ! [string is integer $Var(checkpointgenerate)] || $Var(checkpointgenerate) < 0 || $Var(checkpointgenerate) > 50} {
            return -code error [synUtils::ucliMsgReport UCLI-001 "checkpointgenerate" $Var(checkpointgenerate) "a positive integer less or equal to 50" config ]
        } else {
	    # check for CBug removed: it works now also with checkpoints and reverse
            set env(checkpointgenerate) $Var(checkpointgenerate)
        }
    }
    ;# config -checkpointinterval
    if { [info exists Var(checkpointinterval) ] } {
        # test that an integer is given
        if { ! [string is integer $Var(checkpointinterval) ] || $Var(checkpointinterval) <= 0 } {
            return -code error [synUtils::ucliMsgReport UCLI-001 "checkpointinterval" $Var(checkpointinterval) "a positive integer" config ]
        } else {
	    # check for CBug removed: it works now also with checkpoints and reverse
            set env(checkpointinterval) $Var(checkpointinterval)
        }
    }
    ;# config -restorecheckpoints
    if { [info exists Var(restorecheckpoints) ] } {
        # test that an integer is given
        if { ! [string is integer $Var(restorecheckpoints) ] || $Var(restorecheckpoints) < 0 } {
            return -code error [synUtils::ucliMsgReport UCLI-001 "restorecheckpoints" $Var(restorecheckpoints) "a positive integer" config ]
        } else {
            set env(restorecheckpoints) $Var(restorecheckpoints)
        }
    }
    ;# config -stopcheckpoints [integer]
    if { [info exists Var(stopcheckpoints) ] } {
        # test that a valid positive integer was given
        if { ! [string is integer -strict $Var(stopcheckpoints)] || $Var(stopcheckpoints) < 0 || $Var(stopcheckpoints) > 50} {
            ;# flag value incorrect
            return -code error [synUtils::ucliMsgReport UCLI-001 "stopcheckpoints" $Var(stopcheckpoints) "a positive integer not exceeding 50" config ]
        }
        set oldValue $env(stopcheckpoints)
        set env(stopcheckpoints) $Var(stopcheckpoints)
        if {$oldValue==0 && $env(stopcheckpoints) > 0} {
            checkpoint::enabledStopCheckpoints
        } elseif {$oldValue > $env(stopcheckpoints)} {
            # Need eventually delete some stop checkpoints.
            reverse::undoRedoImpl "config_change"
        }
    }
    ;# config uvmcheckpoints on | off
    ;# internal-use-only
    if { [info exists Var(uvmcheckpoints)] } {
        set option [string tolower $Var(uvmcheckpoints)]
        if {[optionEnabled $option]} {
            watch::createUvmCheckpoints 1
            set env(uvmcheckpoints) on
        } elseif {[optionDisabled $option]} {
            watch::createUvmCheckpoints 0
            set env(uvmcheckpoints) off
        } else {
            return -code error [synUtils::ucliMsgReport UCLI-001 "uvmcheckpoints" $Var(uvmcheckpoints) "on/off" config]
        }
    }
    ;# config uvmdebugpoints on | off
    if { [info exists Var(uvmdebugpoints)] } {
        set option [string tolower $Var(uvmdebugpoints)]
        if {[optionEnabled $option]} {
            if { $env(uvmdebugpoints) != "on" } {
                watch::createUvmErrorCheckpoints 1
                set env(uvmdebugpoints) on
            }
        } elseif {[optionDisabled $option]} {
            if { $env(uvmdebugpoints) == "on" } {
                watch::createUvmErrorCheckpoints 0
                set env(uvmdebugpoints) off
            }
        } else {
            return -code error [synUtils::ucliMsgReport UCLI-001 "uvmdebugpoints" $Var(uvmdebugpoints) "on/off" config]
        }
    }

    ;# config virtualcheckpoints on | off
    if { [info exists Var(virtualcheckpoints)] } {
        set option [string tolower $Var(virtualcheckpoints)]
        if {[optionEnabled $option]} {
            set env(virtualcheckpoints) on
        } elseif {[optionDisabled $option]} {
            set env(virtualcheckpoints) off
        } else {
            return -code error [synUtils::ucliMsgReport UCLI-001 "virtualcheckpoints" $Var(virtualcheckpoints) "on/off" config]
        }
    }

    ;# config checkpointcompression [high | medium | low]
    if { [info exists Var(checkpointcompression)] } {
        set option [string tolower $Var(checkpointcompression)]
        if { $option == "high" || $option == "medium" || $option == "low" } {
            set env(checkpointcompression) $option
        } else {
            return -code error [synUtils::ucliMsgReport UCLI-001 "checkpointcompression" $Var(checkpointcompression) "high/medium/low" config]
        }
    }

    ;# config debugpoints <count>
    if { [info exists Var(debugpoints)] } {
        set value $Var(debugpoints)
        if {[string is integer -strict $value] && $value >= 0} {
            set env(debugpoints) $value
        } else {
            return -code error [synUtils::ucliMsgReport UCLI-001 "debugpoints" \
                $Var(debugpoints) "non-negative integer number" config]
        }
    }

    ;# config debugpointinterval <sec>
    if { [info exists Var(debugpointinterval)] } {
        set debugInterval $Var(debugpointinterval)
        if {[string is integer -strict $debugInterval] && $debugInterval > 0} {
            set env(debugpointinterval) $debugInterval
        } else {
            return -code error [synUtils::ucliMsgReport UCLI-001 "debugpointinterval" \
                $Var(debugpointinterval) "positive integer number" config]
        }
    }

    ;# config checkpointdistribution [log | hybrid]
    if { [info exists Var(checkpointdistribution)] } {
        set option [string tolower $Var(checkpointdistribution)]
        if { $option == "log" || $option == "hybrid"} {
            set env(checkpointdistribution) $option
        } else {
            return -code error [synUtils::ucliMsgReport UCLI-001 "checkpointdistribution" $Var(checkpointdistribution) "log/hybrid" config]
        }
    }

    ;# config reversedebug on | off
    if { [info exists Var(reversedebug)] } {
        set option [string tolower $Var(reversedebug)]
        if {[optionEnabled $option]} {
            if {[reverse::canEnable]} {
                set env(reversedebug) on
            }
        } elseif {[optionDisabled $option]} {
            set env(reversedebug) off
        } else {
            return -code error [synUtils::ucliMsgReport UCLI-001 "reversedebug" $Var(reversedebug) "on/off" config]
        }
    }

    ;# config keepfuture on | off
    if { [info exists Var(keepfuture)] } {
        set option [string tolower $Var(keepfuture)]
        if {[optionEnabled $option]} {
            if {[reverse::canEnableKeepFuture]} {
                set env(keepfuture) on
            }
        } elseif {[optionDisabled $option]} {
            set env(keepfuture) off
        } else {
            return -code error [synUtils::ucliMsgReport UCLI-001 "keepfuture" $Var(keepfuture) "on/off" config]
        }
    }
    ;# config reverse_cbreakpoints on | off
    if { [info exists Var(reverse_cbreakpoints)] } {
	set option [string tolower $Var(reverse_cbreakpoints)]
	if {[optionEnabled $option]} {
	    if { ![ucliCore::cbugActive] } {
		catch {cbug -auto}
	    }
	    set env(reverse_cbreakpoints) on
	} elseif {[optionDisabled $option]} {
	    set env(reverse_cbreakpoints) off
	} else {
	    return -code error [synUtils::ucliMsgReport UCLI-001 "reverse_cbreakpoints" $Var(reverse_cbreakpoints) "on/off" config]
	}
    }
    ;# config ckptfsdbcheck on | off
    if { [info exists Var(ckptfsdbcheck)] } {
        set option [string tolower $Var(ckptfsdbcheck)]
        if { $option == "on" || $option == "yes" || $option == "true" } {
            set Var(ckptfsdbcheck) on
            set env(ckptfsdbcheck) on
        } elseif { $option == "off" || $option == "no" || $option == "false" } {
            set Var(ckptfsdbcheck) off
            set env(ckptfsdbcheck) off
        } else {
            return -code error [synUtils::ucliMsgReport UCLI-001 "ckptfsdbcheck" $Var(ckptfsdbcheck) "on/off" config]
        }
    }
    ;# config followactivescope yes | no | auto
    if { [info exists Var(followactivescope)] } {
        set option [ string tolower $Var(followactivescope) ]
        if { $option == "on" || $option == "yes" || $option == "true" } {
            config::changeFollowActiveScope 1
            set Var(followactivescope) on
            set env(followactivescope) on
            synEnv::activeIsCurrent ;# take effect immediately
        } elseif { $option == "off" || $option == "no" || $option == "false" } {
            config::changeFollowActiveScope 0
            set Var(followactivescope) off
            set env(followactivescope) off
        } elseif { $option == "auto" } {
            config::changeFollowActiveScope 0
            set Var(followactivescope) auto
            set env(followactivescope) auto
        } else {
            unset Var(followactivescope)
            return -code error [synUtils::ucliMsgReport UCLI-001 "followactivescope" $option "on/off/auto" config]
        }
    }
    ;# config reset on | off
    if { [info exists Var(reset)] } {
        set option [string tolower $Var(reset)]
        if { $option == "on" || $option == "yes" || $option == "true" } {
            set Var(reset) on
            set env(reset) on
            synEnv::activeIsCurrent ;# take effect immediately
        } elseif { $option == "off" || $option == "no" || $option == "false" } {
            set Var(reset) off
            set env(reset) off
        } else {
            return -code error [synUtils::ucliMsgReport UCLI-001 "reset" $Var(reset) "on/off" config]
        }
    }
    ;# config resultlimitmsg on | off
    if { [info exists Var(resultlimitmsg)] } {
        set option [string tolower $Var(resultlimitmsg)]
        if { $option == "on" || $option == "yes" || $option == "true" } {
            set Var(resultlimitmsg) on
            set env(resultlimitmsg) on
        } elseif { $option == "off" || $option == "no" || $option == "false" } {
            set Var(resultlimitmsg) off
            set env(resultlimitmsg) off
        } else {
            return -code error [synUtils::ucliMsgReport UCLI-001 "resultlimitmsg" $Var(resultlimitmsg) "on/off" config]
        }
    }
    ;# config doverbose on | off
    if { [info exists Var(doverbose)] } {
        set option [string tolower $Var(doverbose)]
        if { $option == "on" || $option == "yes" || $option == "true" } {
            set Var(doverbose) on
            set env(doverbose) on
        } elseif { $option == "off" || $option == "no" || $option == "false" } {
            set Var(doverbose) off
            set env(doverbose) off
        } else {
            return -code error [synUtils::ucliMsgReport UCLI-001 "doverbose" $Var(doverbose) "on/off" config]
        }
    }

    ;# config -ignore_run_in_proc [ on | off]
    if { [info exists Var(ignore_run_in_proc) ] } {
        set option [string tolower $Var(ignore_run_in_proc)]
        if { $option == "on" || $option == "yes" || $option == "true" } {
            set Var(ignore_run_in_proc) on
            set env(ignore_run_in_proc) on
        } elseif { $option == "off" || $option == "no" || $option == "false" } {
            set Var(ignore_run_in_proc) off
            set env(ignore_run_in_proc) off
        } else {
            return -code error [synUtils::ucliMsgReport UCLI-001 "ignore_run_in_proc" $Var(ignore_run_in_proc) "on/off" config]
        }
    }

    ;# config cmdecho on | off
    if { [info exists Var(cmdecho)] } {
        set option [string tolower $Var(cmdecho)]
        if { $option == "on" || $option == "yes" || $option == "true" } {
            set Var(cmdecho) on
            set env(cmdecho) on
        } elseif { $option == "off" || $option == "no" || $option == "false" } {
            set Var(cmdecho) off
            set env(cmdecho) off
        } else {
            return -code error [synUtils::ucliMsgReport UCLI-001 "cmdecho" $Var(cmdecho) "on/off" config]
        }
    }
    ;# config autocheckpoint on | off
    if { [info exists Var(autocheckpoint)] } {
        set option [string tolower $Var(autocheckpoint)]
        if { $option == "on" || $option == "yes" || $option == "true" } {
            set Var(autocheckpoint) on
            set env(autocheckpoint) on
            if {[ucliCore::isNativeUcliMode] == 0 } {
                set retVal [config::_traceCheckpointOn]
            }
        } elseif { $option == "off" || $option == "no" || $option == "false" } {
            set Var(autocheckpoint) off
            set env(autocheckpoint) off
            if {[ucliCore::isNativeUcliMode] == 0 } {
                set retVal [config::_traceCheckpointOff]
            }
        } else {
            return -code error [synUtils::ucliMsgReport UCLI-001 "autocheckpoint" $Var(autocheckpoint) "on/off" config]
        }
    }
    ;# config -precheckpoint|-postcheckpoint -add {}
    if { [info exists Var(precheckpointAdd)] } {
        set cmdsToAdd [llength $Var(precheckpointAdd)]

        for {set curIdx 0 } { $curIdx < $cmdsToAdd } { incr curIdx } {
            set curCmd [lindex $Var(precheckpointAdd) $curIdx]
            lappend env(precheckpoint) $curCmd
            if { [string match "on" $config::env(autocheckpoint)] } {
                trace add execution $curCmd enter {checkpoint::traceAdd }
            }
        }
        if { $cmdsToAdd == 0 } {
            return -code error [synUtils::ucliMsgReport UCLI-001 "precheckpoint" add "cmdList" config]
        }
        return $config::env(precheckpoint)
    }
    if { [info exists Var(precheckpointRemove)] } {
        set cmdsToRemove [llength $Var(precheckpointRemove)]
        for {set curIdx 0 } { $curIdx < $cmdsToRemove } { incr curIdx } {
            set curCmd [lindex $Var(precheckpointRemove) $curIdx]
            trace remove execution $curCmd enter {checkpoint::traceAdd }
        }
        if { $cmdsToRemove == 0 } {
            return -code error [synUtils::ucliMsgReport UCLI-001 "precheckpoint" remove "cmdList" config]
        }
        return $config::env(precheckpoint)
    }
    if { [info exists Var(postcheckpointAdd)] } {
        set cmdsToAdd [llength $Var(postcheckpointAdd)]
        for {set curIdx 0 } { $curIdx < $cmdsToAdd } { incr curIdx } {
            set curCmd [lindex $Var(postcheckpointAdd) $curIdx]
            lappend env(postcheckpoint) $curCmd
            if { [string match "on" $config::env(autocheckpoint)] } {
                trace add execution $curCmd leave {checkpoint::traceAdd }
            }
        }
        if { $cmdsToAdd == 0 } {
            return -code error [synUtils::ucliMsgReport UCLI-001 "postcheckpoint" add "cmdList" config]
        }
        return $config::env(postcheckpoint)
    }
    if { [info exists Var(postcheckpointRemove)] } {
        set cmdsToRemove [llength $Var(postcheckpointRemove)]
        for {set curIdx 0 } { $curIdx < $cmdsToRemove } { incr curIdx } {
            set curCmd [lindex $Var(postcheckpointRemove) $curIdx]
            trace remove execution $curCmd leave {checkpoint::traceAdd }
        }
        if { $cmdsToRemove == 0 } {
            return -code error [synUtils::ucliMsgReport UCLI-001 "postcheckpoint" remove "cmdList" config]
        }
        return $config::env(postcheckpoint)
    }

    ;# config autodumphierarchy on | off
    if { [info exists Var(autodumphierarchy)] } {
        set option [string tolower $Var(autodumphierarchy)]
        if { $option == "on" || $option == "yes" || $option == "true" } {
            set Var(autodumphierarchy) on
            set env(autodumphierarchy) on
        } elseif { $option == "off" || $option == "no" || $option == "false" } {
            set Var(autodumphierarchy) off
            set env(autodumphierarchy) off
        } else {
            return -code error [synUtils::ucliMsgReport UCLI-001 "autodumphierarchy" $Var(autodumphierarchy) "on/off" config]
        }
    }
    ;# config expandvectors on | off
    if { [info exists Var(expandvectors)] } {
        set option [string tolower $Var(expandvectors)]
        if { $option == "on" || $option == "yes" || $option == "true" } {
            set Var(expandvectors) on
            set env(expandvectors) on
        } elseif { $option == "off" || $option == "no" || $option == "false" } {
            set Var(expandvectors) off
            set env(expandvectors) off
        } else {
            return -code error [synUtils::ucliMsgReport UCLI-001 "expandvectors" $Var(expandvectors) "on/off" config]
        }
    }

    ;# config uclimemoryreadwritemda [ on | off ]
    if { [info exists Var(uclimemoryreadwritemda)] } {
        _isLegalUcliMemoryReadWriteMDA $Var(uclimemoryreadwritemda)
    }

    ;# config uclisourceretvalue [ on | off ]: only for internal usage
    if { [info exists Var(uclisourceretvalue)] } {
        _isLegalUcliSourceRetValue $Var(uclisourceretvalue)
    }

    ;# config uclisexprretvalue [ on | off ]
    if { [info exists Var(uclisexprretvalue)] } {
        _isLegalUcliSexprRetValue $Var(uclisexprretvalue)
    }

    ;# config dumpdefault [ evcd | vpd | fsdb | ztdb ]
    if { [info exists Var(dumpdefault)] } {
        _isLegalDumpDefault $Var(dumpdefault)
    }

    ;# config shownettyperesolvedtype [ on | off ]
    if { [info exists Var(shownettyperesolvedtype)] } {
        _isLegalShowNettypeResolvedType $Var(shownettyperesolvedtype)
    }

    ;# config wildcardinescext [ on | off ]
    if { [info exists Var(Wildcardinescext) ] } {
        _isLegalWildcardInEscExt $Var(Wildcardinescext)
    }

    ;# config waveform_capture_slicing auto|<seconds>[s]|<size>MB|<samples>total_samples|<slices>slices|{<samples>total_samples,<slices>slices}
    if { [info exists Var(Waveform_capture_slicing)] } {
        _isLegalWaveformCaptureSlicing $Var(Waveform_capture_slicing)
    }

    ;# config dynamic_probe_slicing auto|<seconds>[s]|<samples>total_samples|<slices>slices|{<samples>total_samples,<slices>slices}
    if { [info exists Var(Dynamic_probe_slicing)] } {
        _isLegalDynamicProbeSlicing $Var(Dynamic_probe_slicing)
    }

    ;# config tclinfoscript [ on | off ]
    if { [info exists Var(tclinfoscript)] } {
        _isLegalTclInfoScript $Var(tclinfoscript)
    }

    if { [info exists Var(onerror)] } {
        set env(onerror) [string trim $Var(onerror)]
    }
    if { [info exists Var(onfail)] } {
        set env(onfail) [string trim $Var(onfail)]
    }
    if { [info exists Var(sourcedirs)] } {
        set env(sourcedirs) $Var(sourcedirs)
    }

    if { [info exists Var(prompt)] } { ;# proc used to display the prompt
        variable PromptProc
        if { $Var(prompt) == "" } {
            set Var(prompt) default
        }
        if { $Var(prompt) == "default" } {
            ;# use default string (see ucli.tcl)

        } elseif { $Var(prompt) == "scope" } {
            set PromptProc config::scope_prompt

        } elseif { [info procs ::$Var(prompt)] == "" } {
            return -code error [synUtils::ucliMsgReport UCLI-064 '$Var(prompt)' ]
        } else {
            set PromptProc $Var(prompt)
        }
        set env(prompt) $Var(prompt)
    }
    return
}

proc config::scope_prompt {} {
    set scope [senv scope]
    if { $scope == "" || [senv state] == "terminated" } {
        return "<no scope> "
    }
    return "$scope> "
}

;#
;#  check whether a legal Auto Mx Force value have been put or not
;#
proc config::_isLegalAutoMxForceValue { valueIn } {
    variable AutoMxForce
    variable Var

    set valueIn [ string tolower $valueIn ]
    set valueInC [ _matchCorrectAutoMxValue $valueIn ]
    set Var(AutoMxForce) $valueInC  ;# Store the value in the var
    return
}

;#
;#  check that a valid radix was specified
;#
proc config::_isLegalRadix { radixIn } {
    variable Radix
    variable Var

    set radixIn [ string tolower $radixIn ]
    set radixFull [ _matchRadix $radixIn ]  ;# expand text

    set Var(Radix) $radixFull   ;# store away full option for ICL
    return
}

proc config::_unitExp { unit } {
    switch [string tolower $unit] {
        100    { return 2 }
        10     { return 1 }
        1      { return 0 }
        100s   { return 2 }
        10s    { return 1 }
        1s     { return 0 }
        s      { return 0 }
        sec    { return 0 }
        1sec   { return 0 }
        100ms  { return -1 }
        10ms   { return -2 }
        1ms    { return -3 }
        ms     { return -3 }
        100us  { return -4 }
        10us   { return -5 }
        1us    { return -6 }
        us     { return -6 }
        100ns  { return -7 }
        10ns   { return -8 }
        1ns    { return -9 }
        ns     { return -9 }
        100ps  { return -10 }
        10ps   { return -11 }
        1ps    { return -12 }
        ps     { return -12 }
        100fs  { return -13 }
        10fs   { return -14 }
        1fs    { return -15 }
        fs     { return -15 }
    }
}


proc config::_isOKWithTimePrecision { userUnit } {
    variable wTrace

    set TPMult [lindex $synopsys::env(timePrecision) 0]
    set TPUnit [lindex $synopsys::env(timePrecision) 1]


    set expDiff [expr [_unitExp $userUnit] - [_unitExp $TPUnit] - [_unitExp $TPMult] ]

    if { $expDiff < 0 } {
        return 0
    } else {
        return 1
    }

}


;#
;#  check that a valid timeunit was specified
;#
proc config::_isLegalTimeUnit { timeUnitIn } {
    variable TimeUnit
    variable Var

    set timeUnitIn [ string tolower $timeUnitIn ]
    set timeUnitFull [ _matchTimeUnit $timeUnitIn ]  ;# expand text

    set Var(timeBase) $timeUnitFull ;# store away full option for ICL
    return
}

;#
;#  Match the string passed in the list of valid timeunit.
;#  If a match found return the full timeunit text
;#  else return an error
;#
proc config::_matchTimeUnit { timeUnitGiven } {
    variable TimeUnit

    foreach legalTimeUnit $TimeUnit {
        if { $legalTimeUnit == $timeUnitGiven } {
            if { ! [_isOKWithTimePrecision $legalTimeUnit] } {
                synUtils::ucliMsgReportWarn UCLI-066 $legalTimeUnit [synopsys::env timePrecision]
            }
            return $legalTimeUnit
        }
    }
    return -code error [synUtils::ucliMsgReport UCLI-001 "timebase" $timeUnitGiven "one of fs, ps, ns, us, ms or s" config]
}

;#
;#  Match the value available for Auto Mx Force
;#  If a match is found return
;#
proc config::_matchCorrectAutoMxValue { valueGiven } {
    variable AutoMxForce

    foreach legalValue $AutoMxForce {
        if { [synUtils::matches $legalValue $valueGiven] } {
            return $legalValue
        }
    }
    set msg "unknown automxforce value specified '$valueGiven'\n"
    append msg [ _manConfig_ automxforce ]
    return -code error $msg
}

;#
;#  Match the value available for Stepintotblib
;#  If a match is found return
;#
proc config::_matchCorrectStepintotblib { valueGiven } {
    variable Stepintotblib

    foreach legalValue $Stepintotblib {
        if { [synUtils::matches $legalValue $valueGiven] } {
            return $legalValue
        }
    }
    set msg "unknown stepintotblib value specified '$valueGiven'\n"
    append msg [ _manConfig_ stepintotblib ]
    return -code error $msg
}

;#
;#  Match the value available for printrealasdouble
;#  If a match is found return
;#
proc config::_matchCorrectPrintrealasdouble { valueGiven } {
    variable Printrealasdouble

    foreach legalValue $Printrealasdouble {
        if { [synUtils::matches $legalValue $valueGiven] } {
            return $legalValue
        }
    }
    set msg "unknown printrealasdouble value specified '$valueGiven'\n"
    append msg [ _manConfig_ printrealasdouble ]
    return -code error $msg
}

;#
;# check if the given value is integer
;#
proc config::_matchCorrectPrintrealasdoublePrecision { valueGiven } {

    if { [ regexp {^[0-9]+$} $valueGiven ] } {
        return $valueGiven
    } 
    set msg "The printrealasdoublePrecision value '$valueGiven' is not a positive integer \n"
    append msg [ _manConfig_ printrealasdoubleprecision ]        
    return -code error $msg
}
;#
;#  Match the value available for syscaddplainmembers
;#  If a match is found return
;#
proc config::_matchCorrectSyscAddPlainMembers { valueGiven } {
    variable SyscAddPlainMembers

    foreach legalValue $SyscAddPlainMembers {
        if { [synUtils::matches $legalValue $valueGiven] } {
            return $legalValue
        }
    }
    set msg "unknown syscaddplainmembers value specified '$valueGiven'\n"
    append msg [ _manConfig_ syscaddplainmembers ]
    return -code error $msg
}

;#
;#  Match the value available for syscaddsourcenames
;#  If a match is found return
;#
proc config::_matchCorrectSyscAddSourceNames { valueGiven } {
    variable SyscAddSourceNames

    foreach legalValue $SyscAddSourceNames {
        if { [synUtils::matches $legalValue $valueGiven] } {
            return $legalValue
        }
    }
    set msg "unknown syscaddsourcenames value specified '$valueGiven'\n"
    append msg [ _manConfig_ syscaddsourcenames ]
    return -code error $msg
}

;#
;#  Match the value available for syscaddstructtypes
;#  If a match is found return
;#
proc config::_matchCorrectSyscAddStructTypes { valueGiven } {
    variable SyscAddStructTypes

    foreach legalValue $SyscAddStructTypes {
        if { [synUtils::matches $legalValue $valueGiven] } {
            return $legalValue
        }
    }
    set msg "unknown syscaddstructtypes value specified '$valueGiven'\n"
    append msg [ _manConfig_ syscaddstructtypes ]
    return -code error $msg
}

;#
;#  Match the string passed in the list of valid radix.
;#  If a match found return the full radix text
;#  else return an error
;#
proc config::_matchRadix { radixGiven } {
    variable Radix

    foreach legalRadix $Radix {
        if { [synUtils::matches $legalRadix $radixGiven] } {
            return $legalRadix
        }
    }
    return -code error [synUtils::ucliMsgReport UCLI-001 "radix" $radixGiven "one of binary, decimal, octal, hexadecimal, symbolic" config]

}

;#
;# check that a valid argument action was specified
;#
proc config::_isLegalStepintotblib { optionIn } {

    variable Stepintotblib
    variable Var

    set valueIn [ string tolower $optionIn ]
    set valueInC [ _matchCorrectStepintotblib $valueIn ]
    set Var(Stepintotblib) $valueInC
    return
}


;#
;# check that a valid argument action was specified
;#
proc config::_isLegalPrintrealasdouble { optionIn } {

    variable Printrealasdouble
    variable Var

    set valueIn [ string tolower $optionIn ]
    set valueInC [ _matchCorrectPrintrealasdouble $valueIn ]
    set Var(Printrealasdouble) $valueInC
    return
}

;#
;# check that a valid argument action was specified
;#
proc config::_isLegalPrintrealasdoublePrecision { optionIn } {
    variable PrintrealasdoublePrecision
    variable Var
    
    set valueIn [ string tolower $optionIn ]
    set valueInC [_matchCorrectPrintrealasdoublePrecision $valueIn ]
    set Var(PrintrealasdoublePrecision) $valueInC
    return 
}

;#
;# check that a valid argument action was specified
;#
proc config::_isLegalSyscAddPlainMembers { optionIn } {

    variable SyscAddPlainMembers
    variable Var

    set valueIn [ string tolower $optionIn ]
    set valueInC [ _matchCorrectSyscAddPlainMembers $valueIn ]
    set Var(SyscAddPlainMembers) $valueInC
    return
}


;#
;# check that a valid argument action was specified
;#
proc config::_isLegalSyscAddSourceNames { optionIn } {

    variable SyscAddSourceNames
    variable Var

    set valueIn [ string tolower $optionIn ]
    set valueInC [ _matchCorrectSyscAddSourceNames $valueIn ]
    set Var(SyscAddSourceNames) $valueInC
    return
}


;#
;# check that a valid argument action was specified
;#
proc config::_isLegalSyscAddStructTypes { optionIn } {

    variable SyscAddStructTypes
    variable Var

    set valueIn [ string tolower $optionIn ]
    set valueInC [ _matchCorrectSyscAddStructTypes $valueIn ]
    set Var(SyscAddStructTypes) $valueInC
    return
}

;#
;# check that a valid argument action was specified
;#
proc config::_isLegalUcliMemoryReadWriteMDA { optionIn } {
    variable UcliMemoryReadWriteMDA
    variable Var

    set finFull [ _matchOption "uclimemoryreadwritemda" [ string tolower $optionIn ] $UcliMemoryReadWriteMDA]

    set Var(uclimemoryreadwritemda) $finFull   ;# store away full option for ICL
    return
}

;#
;# check that a valid argument action was specified
;#
proc config::_isLegalUcliSourceRetValue { optionIn } {
    variable UcliSourceRetValue
    variable Var
    variable env

    set finFull [ _matchOption "uclisourceretvalue" [ string tolower $optionIn ] $UcliSourceRetValue]

    set Var(uclisourceretvalue) $finFull   ;# store away full option for ICL
    set env(uclisourceretvalue) $finFull
    return
}

;#
;# check that a valid argument action was specified
;#
proc config::_isLegalUcliSexprRetValue { optionIn } {
    variable UcliSexprRetValue
    variable Var
    variable env

    set finFull [ _matchOption "uclisexprretvalue" [ string tolower $optionIn ] $UcliSexprRetValue]

    set Var(uclisexprretvalue) $finFull   ;# store away full option for ICL
    set env(uclisexprretvalue) $finFull
    return
}

;#
;# check that a valid argument action was specified
;#
proc config::_isLegalDumpDefault { optionIn } {
    variable DefaultDumpType
    variable Var
    variable env

    set finFull [ _matchOption "dumpdefault" [ string tolower $optionIn ] $DefaultDumpType]

    set Var(dumpdefault) $finFull   ;# store away full option for ICL
    set env(dumpdefault) $finFull
    return
}

;#
;# check that a valid argument action was specified
;#
proc config::_isLegalShowNettypeResolvedType { optionIn } {
    variable ShowNettypeResolvedType
    variable Var

    set finFull [ _matchOption "shownettyperesolvedtype" [ string tolower $optionIn ] $ShowNettypeResolvedType 0]

    set Var(shownettyperesolvedtype) $finFull ;# store away full option for ICL
    return
}

;#
;# check that a valid argument action was specified
;#
proc config::_isLegalWildcardInEscExt { optionIn } {
    variable WildcardInEscExt
    variable Var

    set finFull [ _matchOption "wildcardinescext" [ string tolower $optionIn ] $WildcardInEscExt 0]

    set Var(Wildcardinescext) $finFull ;# store away full option for ICL
    return
}

;#
;# check that a valid argument action was specified
;#
proc config::_isLegalWaveformCaptureSlicing { optionIn } {
    variable Var
    variable env
    set oplist [split $optionIn ',']
    array set OP {}
    foreach op $oplist {
        if { $op == "auto" } { set OP(is_auto) 1
        } elseif { [regexp -nocase "^(\[0-9]+)(s?)\$" $op full Num unit] } { set OP(seconds) $Num
        } elseif { [regexp -nocase "^(\[0-9]+)(slices)\$" $op full Num unit] } { set OP(slices) $Num
        } elseif { [regexp -nocase "^(\[0-9]+)(total_samples)\$" $op full Num unit] } { set OP(total_samples) $Num
        } elseif { [regexp -nocase "^(\[0-9]+)(MB)\$" $op full Num unit] } { set OP(MB) $Num
        } else { puts "Invalid item '$op' for waveform_capture_slicing, ignored." }
    }
    if { ![array size OP] } {
        return -code error [synUtils::ucliMsgReport UCLI-001 "waveform_capture_slicing" $optionIn "auto|<seconds>\[s\]|<size>MB|<samples>total_samples|<slices>slices|{<samples>total_samples,<slices>slices}" config]
    }
    if { ([info exists OP(seconds)] && ([array size OP] > 1)) ||
        ([info exists OP(MB)] && ([array size OP] > 1)) ||
        ([info exists OP(is_auto)] && ([array size OP] > 1)) } {
        return -code error [synUtils::ucliMsgReport UCLI-063 $optionIn "config waveform_capture_slicing"]
    }
    set rtn ""
    if { ![info exists OP(seconds)] } { set OP(seconds) -1
    } else { set rtn "$OP(seconds)s" }
    if { ![info exists OP(total_samples)] } { set OP(total_samples) -1
    } else { set rtn "$OP(total_samples)total_samples" }
    if { ![info exists OP(slices)] } { set OP(slices) -1
    } else {
        if { $rtn != "" } { append rtn "," }
        append rtn "$OP(slices)slices"
    }
    if { ![info exists OP(is_auto)] } { set OP(is_auto) 0
    } else { set rtn "auto" }
    if { ![info exists OP(MB)] } { set OP(MB) -1
    } else { set rtn "$OP(MB)MB" }
    set Var(Waveform_capture_slicing) "$OP(seconds),$OP(total_samples),$OP(slices),$OP(is_auto),$OP(MB)"
    set env(waveform_capture_slicing) $rtn
    return
}

;#
;# check that a valid argument action was specified
;#
proc config::_isLegalDynamicProbeSlicing { optionIn } {
    variable Var
    variable env
    set oplist [split $optionIn ',']
    array set OP {}
    foreach op $oplist {
        if { $op == "auto" } { set OP(is_auto) 1
        } elseif { [regexp -nocase "^(\[0-9]+)(s?)\$" $op full Num unit] } { set OP(seconds) $Num
        } elseif { [regexp -nocase "^(\[0-9]+)(slices)\$" $op full Num unit] } { set OP(slices) $Num
        } elseif { [regexp -nocase "^(\[0-9]+)(total_samples)\$" $op full Num unit] } { set OP(total_samples) $Num
        } else { puts "Invalid item '$op' for dynamic_probe_slicing, ignored." }
    }
    if { ![array size OP] } {
        return -code error [synUtils::ucliMsgReport UCLI-001 "dynamic_probe_slicing" $optionIn "auto|<seconds>\[s\]|<size>MB|<samples>total_samples|<slices>slices|{<samples>total_samples,<slices>slices}" config]
    }
    if { ([info exists OP(seconds)] && ([array size OP] > 1)) ||
        ([info exists OP(is_auto)] && ([array size OP] > 1)) } {
        return -code error [synUtils::ucliMsgReport UCLI-063 $optionIn "config dynamic_probe_slicing"]
    }
    set rtn ""
    if { ![info exists OP(seconds)] } { set OP(seconds) -1
    } else { set rtn "$OP(seconds)s" }
    if { ![info exists OP(total_samples)] } { set OP(total_samples) -1
    } else { set rtn "$OP(total_samples)total_samples" }
    if { ![info exists OP(slices)] } { set OP(slices) -1
    } else {
        if { $rtn != "" } { append rtn "," }
        append rtn "$OP(slices)slices"
    }
    if { ![info exists OP(is_auto)] } { set OP(is_auto) 0
    } else { set rtn "auto" }
    set Var(Dynamic_probe_slicing) "$OP(seconds),$OP(total_samples),$OP(slices),$OP(is_auto)"
    set env(dynamic_probe_slicing) $rtn
    return
}

;#
;# check that a valid argument action was specified
;#
proc config::_isLegalTclInfoScript { optionIn } {
    variable TclInfoScript
    variable Var
    variable env

    set finFull [ _matchOption "tclinfoscript" [ string tolower $optionIn ] $TclInfoScript]

    set Var(tclinfoscript) $finFull   ;# store away full option for ICL
    set env(tclinfoscript) $finFull
    if {$finFull == "on"} {synUtils::ucliMsgReportWarn UCLI-169}
    return
}

;#
;#  check that a valid 'end of sim' action was specified
;#
proc config::_isLegalEndofsim { optionIn } {
    variable Endofsim
    variable Var

    ;# expand text
    set finFull [ _matchOption "endofsim" $optionIn $Endofsim]

    set Var(Endofsim) $finFull   ;# store away full option for ICL
    return
}

;#
;#  check that a valid 'vhdl assert ignore' level was specified
;#
proc config::_isLegalVhdlassertignore { optionIn } {
    variable VhdlAssertIgnore
    variable Var

    ;# expand text
    set finFull [ _matchOption "vhdlassertignore" $optionIn $VhdlAssertIgnore 0]

    set Var(vhdlassertignore) $finFull   ;# store away full option for ICL
    return
}

;#
;#  check that a valid 'vhdl assert exit' level was specified
;#
proc config::_isLegalVhdlassertexit { optionIn } {
    variable VhdlAssertExit
    variable Var

    ;# expand text
    set finFull [ _matchOption "vhdlassertexit" $optionIn $VhdlAssertExit 0]

    set Var(vhdlassertexit) $finFull ;# store away full option for ICL
    return
}

;#
;#  Match the string passed in the list of valid options.
;#  If a match found return the full option text
;#  else return an error
;#
proc config::_matchOption { minusOp optionGiven fullOptionList {matchFirst 1} } {

    foreach legal [string trim $fullOptionList] {
        if { [synUtils::matches $legal $optionGiven] } {
            if { $matchFirst } { return $legal }
            lappend m_list $legal
        }
    }
    if { [info exists m_list] && [llength $m_list] == 1 } {
        return $m_list
    }
    return -code error [synUtils::ucliMsgReport UCLI-001 $minusOp $optionGiven '$fullOptionList' config]
}


# Issue ICL command to set 'endofsim' state in the simulation.
proc config::issueIclEndofsim {state} {
    if { $state == "toolexit" } {
        set state "exit"  ;# tool expects "exit" or "noexit"
    }
    synUtils::sendTool2 -tool _icl_finish endofsim $state
}


;#
;#  Issue the correct ICL command given the arguments specified
;#
proc config::_issueICL { } {
    variable Var
    variable env

    set iclRtn ""

    ;# config -automxforce <value>
    if { [info exists Var(AutoMxForce)] } {
        set iclRtn [synUtils::sendTool2 -tool _icl_configAutoMxForce $Var(AutoMxForce) ]
        return $iclRtn
    }

    ;# config -radix <radix>
    if { [info exists Var(Radix)] } {
        set iclRtn [ synUtils::sendTool2 _icl_configRadix $Var(Radix) ]
        return $iclRtn
    }

    ;# config -timeBase <TimeUnit>
    if { [info exists Var(timeBase)] } {
        set iclRtn [ synUtils::sendTool2 _icl_configTimeUnit $Var(timeBase) ]
        return $iclRtn
    }

    ;# config -stepintotblib <on | off>
    if { [info exists Var(Stepintotblib)] } {
        set iclRtn [ synUtils::sendTool2 _icl_configStepintotblib $Var(Stepintotblib) ]
        return $iclRtn
    }

    ;# config -printrealasdouble <on | off>
    if { [info exists Var(Printrealasdouble)] } {
        set iclRtn [ synUtils::sendTool2 _icl_configPrintrealasdouble $Var(Printrealasdouble) ]
        return $iclRtn
    }

    ;# config -printrealasdoubleprecision <number>
    if { [info exists Var(PrintrealasdoublePrecision)] } {
        set iclRtn [ synUtils::sendTool2 _icl_configPrintrealasdoublePrecision $Var(PrintrealasdoublePrecision) ]
        return $iclRtn
    }

    ;# config -shownettyperesolvedtype <on | off>
    if { [info exists Var(shownettyperesolvedtype)] } {
        set iclRtn [ synUtils::sendTool2 _icl_configShowNettypeResolvedType $Var(shownettyperesolvedtype) ]
        return $iclRtn
    }

    ; # config -db_path <dir>
    if { [info exists Var(db_path)] } {
        if { $Var(db_path) == "" } {
            return [ synUtils::sendTool2 _icl_configZebuDbpath ]
        } else {
            return [ synUtils::sendTool2 _icl_configZebuDbpath $Var(db_path) ]
        }
    }
    ;# config checkpointgenerate <number>
    if { [info exists Var(checkpointgenerate)] } {
        set iclRtn [ synUtils::sendTool2 _icl_configCheckpointGenerate $Var(checkpointgenerate) ]
        return $iclRtn
    }

    ;# config checkpointinterval <number>
    if { [info exists Var(checkpointinterval)] } {
        set iclRtn [ synUtils::sendTool2 _icl_configCheckpointInterval $Var(checkpointinterval) ]
        return $iclRtn
    }

    ;# config checkpointdistribution [log|hybrid]
    if { [info exists Var(checkpointdistribution)] } {
        set method $Var(checkpointdistribution)
        synUtils::sendTool2 _icl_checkpoint -thin_method $method
        return $method
    }

    ;# config restorecheckpoints <number>
    if { [info exists Var(restorecheckpoints)] } {
        set iclRtn [ synUtils::sendTool2 _icl_configRestoreCheckpoints $Var(restorecheckpoints) ]
        return $iclRtn
    }

    ;# config -syscaddplainmembers <on | off | dontcare>
    if { [info exists Var(SyscAddPlainMembers)] } {
        set iclRtn [ synUtils::sendTool2 _icl_configSyscAddPlainMembers $Var(SyscAddPlainMembers) ]
        return $iclRtn
    }

    ;# config -syscaddsourcenames <on | off | dontcare>
    if { [info exists Var(SyscAddSourceNames)] } {
        set iclRtn [ synUtils::sendTool2 _icl_configSyscAddSourceNames $Var(SyscAddSourceNames) ]
        return $iclRtn
    }

    ;# config -syscaddstructtypes <on | off | dontcare>
    if { [info exists Var(SyscAddStructTypes)] } {
        set iclRtn [ synUtils::sendTool2 _icl_configSyscAddStructTypes $Var(SyscAddStructTypes) ]
        return $iclRtn
    }

    ;# config -endofsim <noexit | toolexit | exit>
    if { [info exists Var(Endofsim)] } {
        if { $Var(Endofsim) == "noexit" || $Var(Endofsim) == "toolexit" } {
            if { [info exists synopsys::env(hasZebu)] } {
                synUtils::ucliMsgReportWarn UCLI-CMD-IGNOR "config endofsim $Var(Endofsim)" "not yet supported in SimXL flow" "Currently SimXL only supports 'config endofsim exit'"
                return "exit"
            }
            if { $ucliCore::nativeUcliMode } {
                return -code error [synUtils::ucliMsgReport UCLI-119]
            }
            set state $Var(Endofsim)
            config::issueIclEndofsim $state
        } elseif { $env(endofsim) != "exit" } {
            ;# to handle 'exit' when current is not 'exit'
            config::issueIclEndofsim "exit"
        }
        # bug on tool side workaround
        set iclRtn $Var(Endofsim)
        return $iclRtn
    }

    ;# config -onfail
    if { [info exists Var(onfail)] } {
        set state [lindex $Var(onfail) 0]
        if { $state == "enable" } {
            set iclRtn [ synUtils::sendTool2 -tool _iclm_setfault $Var(onfail) ]
        } else {
            set iclRtn [ synUtils::sendTool2 -tool _iclm_setfault disable ]
        }
        return $iclRtn
    }

    ;# config vhdlassertignore
    if { [info exists Var(vhdlassertignore)] } {
        set iclRtn [ synUtils::sendTool2 -tool _icl_vhdlAssertIgnore $Var(vhdlassertignore) ]
        return $iclRtn
    }

    ;# config vhdlassertexit
    if { [info exists Var(vhdlassertexit)] } {
        set iclRtn [ synUtils::sendTool2 -tool _icl_vhdlAssertExit $Var(vhdlassertexit) ]
        return $iclRtn
    }

    ;# config -resultlimit <resultlimit>
    if { [info exists Var(resultlimit)] } {
        set iclRtn [ synUtils::sendTool2 -tool _icl_configResultLimit $Var(resultlimit) ]
        return $iclRtn
    }

    ;# config wildcardinescext <on | off>
    if { [info exists Var(Wildcardinescext)] } {
        set iclRtn [ synUtils::sendTool2 _icl_configWildcardInEscExt $Var(Wildcardinescext) ]
        return $iclRtn
    }

    ;# config waveform_capture_slicing auto|<seconds>[s]|<size>MB|<samples>total_samples|<slices>slices|{<samples>total_samples,<slices>slices}
    if { [info exists Var(Waveform_capture_slicing)] } {
        set oplist [split $Var(Waveform_capture_slicing) ',']
        set iclRtn [ synUtils::sendTool2 _icl_configWaveformCaptureSlicing [lindex $oplist 0] [lindex $oplist 1] [lindex $oplist 2] [lindex $oplist 3] [lindex $oplist 4] ]
        return $env(waveform_capture_slicing)
    }

    ;# config dynamic_probe_slicing auto|<seconds>[s]|<samples>total_samples|<slices>slices|{<samples>total_samples,<slices>slices}
    if { [info exists Var(Dynamic_probe_slicing)] } {
        set oplist [split $Var(Dynamic_probe_slicing) ',']
        set iclRtn [ synUtils::sendTool2 _icl_configDynamicProbeSlicing [lindex $oplist 0] [lindex $oplist 1] [lindex $oplist 2] [lindex $oplist 3] ]
        return $env(dynamic_probe_slicing)
    }

    ;# config uclimemoryreadwritemda
    if { [info exists Var(uclimemoryreadwritemda)] } {
        set iclRtn [ synUtils::sendTool2 -tool _icl_configUcliMemoryReadWriteMDA $Var(uclimemoryreadwritemda) ]
        return $iclRtn
    }

    ;# retrieve the current setting
    if {[info exists Var(Name)] && [info exists env($Var(Name))]} {
        set iclRtn $env($Var(Name))
    }

    return $iclRtn
}

proc config::save {} {
    variable env
    return [array get env]
}

proc config::restore { args } {
    variable env
    array unset env ;# reset
    array set env $args ;# restore
    if { $env(followactivescope) == "yes" } {
        config::changeFollowActiveScope 1
    } else {
        config::changeFollowActiveScope 0
    }
    return
}

;#
;#  Format the output
;#
proc config::_formatOutput { iclRtn } {

    # check for error and return 'nice' message

    return $iclRtn
}


;#
;#  Obtain the current resource settings
;#
proc config::_getEnvSettings {} {
    variable env

    set stuff ""
    foreach name [ lsort [ array names env] ] {
        append stuff "$name: [list $env($name)]\n"
    }
    return [string trimright $stuff]
}


;#
;#  Update the 'env' array with new value
;#  N.B. The 'Var' element name MUST match 'env' resource name
;#       Var(Radix) --> env(radix)
;#
proc config::_updateEntry { value } {
    variable Var
    variable env

    set entry [array names Var]
    if { ![synUtils::matches $entry "Name"] } {
        # DVE traces these variables.
        # Don't update if not needed; avoid triggering updates in DVE.
        if {$env([string tolower $entry]) != $value} {
            set env([string tolower $entry]) $value
        }
    }

    return
}

;#-------------------------------------------------------------------
;#  Man/help for 'config'
;#-------------------------------------------------------------------

helpdoc set {synopsys::config} {
    brief    [config::_manConfigText]
    usage    [config::_manConfigUsage]
    examples [config::_manConfigExamples]
    options  { subst }
}

;#  Callable from outside
;#  usage: config::help [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
;#       'full' gives long  description
;#       'example' gives example usage
proc config::help { {type text} } {
    set msg ""

    switch -glob -- $type {
        text { append msg  [_manConfigText ] }
        info { append msg [_manConfigInfo ] }
        full { append msg [_manConfigFull ] }
        example { append msg [_manConfigExamples ] }
        default { append msg [_manConfigInfo] }
    }
    return $msg
}

proc config::_manConfigText { } {
    return "Display/set current settings for configuration variables"
}


;#
;#  Return the valid options for the command '-info'
;#
proc config::_manConfigInfo { } {
    set msg "[_manConfigText]\n"
    append msg "usage:\n"
    append msg "[_manConfigUsage]"
    return $msg
}

proc config::_manConfigUsage { } {
    append msg "    config                 ;# display values for all variables\n"
    append msg "    config <var>           ;# display a single value\n"
    append msg "    config <var> <value>   ;# change the value\n"
    append msg "\n"
    append msg [_manConfigAutoMxForce]
    append msg [_manConfigDoVerbose]
    append msg [_manConfigCmdEcho]
    append msg [_manConfigAutoCheckpoint]
    append msg [_manConfigCkptFsdbCheck]
    append msg [_manConfigPreCheckpoint]
    append msg [_manConfigPostCheckpoint]
    append msg [_manConfigAutoDumphierarchy]
    append msg [_manConfigExpandVectors]
    append msg [_manConfigOnerror]
    append msg [_manConfigOnfail]
    append msg [_manConfigEndofsim]
    append msg [_manConfigFollowactivescope]
    append msg [_manConfigignore_run_in_proc]
    append msg [_manConfigPrompt]
    append msg [_manConfigRadix]
    append msg [_manConfigReset]
    append msg [_manConfigResultLimit]
    append msg [_manConfigResultLimitMsg]
    append msg [_manConfigCheckpointDepth]
    append msg [_manConfigStopCheckpoints]
    append msg [_manConfigCheckpointGenerate]
    append msg [_manConfigCheckpointInterval]
    append msg [_manConfigCheckpointCompression]
    append msg [_manConfigCheckpointDistribution]
    append msg [_manConfigDebugPoints]
    append msg [_manConfigDebugPointInterval]
    append msg [_manConfigReverseCBreakpoints]
    append msg [_manConfigVirtualCheckpoints]
    append msg [_manConfigReverseDebug]
    append msg [_manConfigKeepFuture]
    append msg [_manConfigSourceDirs]
    append msg [_manConfigTimeBase]
    append msg [_manConfigStepintotblib]
    append msg [_manConfigPrintrealasdouble]
    append msg [_manConfigPrintrealasdoublePrecision]
    append msg [_manConfigShowNettypeResolvedType]
    if { [info exists synopsys::env(hasZebu)] } {
        append msg [_manConfigZebuDbPath]
        append msg [_manConfigWaveformCaptureSlicing]
        append msg [_manConfigDynamicProbeSlicing]
    }
    append msg [_manConfigSyscAddPlainMembers]
    append msg [_manConfigSyscAddSourceNames]
    append msg [_manConfigSyscAddStructTypes]
    append msg [_manConfigVhdlAssertIgnore]
    append msg [_manConfigVhdlAssertExit]
    append msg [_manConfigWildcardInEscExt]
    return [string trimright $msg]
}

;#
;#  Full help for config (help -full config)
;#
proc config::_manConfigFull {} {
    set msg "[_manConfigInfo]\n"
    append msg "\nExamples:\n"
    append msg "[_manConfigExamples]"
    return $msg
}

;#
;#  Config examples
;#
proc config::_manConfigExamples {} {
    variable _ICL

    set prompt [help::getPrompt]

    append msg "$prompt" "config             ;# display current settings\n"
    append msg "endofsim: toolexit\n"
    append msg "followactivescope: off\n"
    append msg "radix: decimal\n"
    append msg "timebase: 1ps\n"
    append msg "resultlimit: 1024\n"
    append msg "resultlimitmsg: on\n"
    append msg "checkpointdepth: 10\n"
    append msg "stopcheckpoints: 0\n"
    append msg "uvmcheckpoints: off\n"
    append msg "uvmdebugpoints: off\n"
    append msg "reversedebug: off\n"
    append msg "keepfuture: off\n"
    append msg "checkpointgenerate: 0\n"
    append msg "checkpointinterval: 1000\n"
    append msg "reverse_cbreakpoints: off\n"
    append msg "restorecheckpoints: 2\n"
    append msg "doverbose: off\n"
    append msg "cmdecho: on\n"
    append msg "autocheckpoint: on\n"
    append msg "ckptfsdbcheck: on\n"
    append msg "autodumphierarchy: on\n"
    append msg "precheckpoint: <cmdList>\n"
    append msg "postcheckpoint: <cmdList>\n"
    append msg "expandvectors: off\n"

    # check if 'radix' supported ; unlikely that it isn't
    if { [synUtils::checkSupported radix _ICL] } {
        append msg "$prompt" "config radix       ;# obtain current radix setting\n"
        append msg "decimal\n"
        append msg "$prompt" "config radix bin   ;# set radix to binary\n"
        append msg "binary\n"
    }

    # check if 'timebase' supported ; unlikely that it isn't
    if { [synUtils::checkSupported timebase _ICL] } {
        append msg "$prompt" "config timebase    ;# obtain current timebase setting\n"
        append msg "10ps\n"
        append msg "$prompt" "config timebase ns ;# set timebase to NS\n"
        append msg "ns\n"
    }

    # check if endofsim supported
    if {  [synUtils::checkSupported endofsim _ICL] } {
        append msg "$prompt" "config endofsim\n"
        append msg "toolexit\n"
        append msg "$prompt" "config endofsim noexit  ;# don't exit simulation on finish\n"
        append msg "noexit\n"
    }

    # check if vhdlassertignore supported
    if {  [synUtils::checkSupported vhdlassertignore _ICL] } {
        append msg "$prompt" "config vhdlassertignore\n"
        append msg "notset\n"
        append msg "$prompt" "config vhdlassertignore note  ;# any assert message with severity of note will be ignored\n"
        append msg "note\n"
    }

    # check if vhdlassertexit supported
    if { [synUtils::checkSupported vhdlassertexit _ICL] } {
        append msg "$prompt" "config vhdlassertexit\n"
        append msg "off\n"
        append msg "$prompt" "config vhdlassertexit failure  ;# any assert message with severity of failure will quit simulation\n"
        append msg "failure\n"
    }

    # check if stepintotblib supported
    if {  [synUtils::checkSupported stepintotblib _ICL] } {
        append msg "$prompt" "config stepintotblib\n"
        append msg "on\n"
        append msg "$prompt" "config stepintotblib off  ;# debug into VMM/UVM/OVM\n"
        append msg "off\n"
    }

    # check if syscaddplainmembers supported
    if {  [synUtils::checkSupported syscaddplainmembers _ICL] } {
        append msg "$prompt" "config syscaddplainmembers\n"
        append msg "dontcare (off) ;# simulator decides (in this case, 'off')\n"
        append msg "$prompt" "config syscaddplainmembers on  ;# dump SystemC plain members to VPD\n"
        append msg "on\n"
    }

    # check if syscaddsourcenames supported
    if {  [synUtils::checkSupported syscaddsourcenames _ICL] } {
        append msg "$prompt" "config syscaddsourcenames\n"
        append msg "dontcare (off) ;# simulator decides (in this case, 'off')\n"
        append msg "$prompt" "config syscaddsourcenames on  ;# dump SystemC source names to VPD\n"
        append msg "on\n"
    }

    # check if syscaddstructtypes supported
    if {  [synUtils::checkSupported syscaddstructtypes _ICL] } {
        append msg "$prompt" "config syscaddstructtypes\n"
        append msg "dontcare (off) ;# simulator decides (in this case, 'off')\n"
        append msg "$prompt" "config syscaddstructtypes on  ;# dump SystemC struct tyes to VPD\n"
        append msg "on\n"
    }

    # check if resultlimit supported
    if { [synUtils::checkSupported resultlimit _ICL] } {
        append msg "$prompt" "config resultlimit  ;# obtain current resultlimit setting\n"
        append msg "1024\n"
        append msg "$prompt" "config resultlimit 100  ;# set result to 100\n"
        append msg "100\n"
    }

    append msg "$prompt" "config checkpointdepth  ;# obtain current checkpointdepth setting\n"
    append msg "10\n"
    append msg "$prompt" "config checkpointdepth 10  ;# set result to 10\n"
    append msg "10\n"

    append msg "$prompt" "config checkpointgenerate  ;# obtain current checkpointgenerate setting\n"
    append msg "0\n"
    append msg "$prompt" "config checkpointgenerate 20  ;# generate at most 20 checkpoints\n"
    append msg "20\n"

    append msg "$prompt" "config checkpointinterval   ;# obtain current checkpointinterval (in milliseconds)\n"
    append msg "1000\n"
    append msg "$prompt" "config checkpointinterval 3000   ;# generate each 3 seconds an automatic checkpoint\n"
    append msg "3000\n"

    append msg "$prompt" config reverse_cbreakpoints  ;# enable stopping in C/C++ breakpoints while running reverse\n"
    append msg "off\n"
    append msg "$prompt" "config reverse_cbreakpoints on\n"
    append msg "on\n"

    append msg "$prompt" "config restorecheckpoints   ;# obtain current restorecheckpoints \n"
    append msg "2\n"
    append msg "$prompt" "config checkpointinterval 3   ;# keep upto 3 restore images in memory at any time\n"
    append msg "3\n"

    append msg "$prompt" "config followactivescope\n"
    append msg "off\n"
    append msg "$prompt" "config followactivescope on\n"
    append msg "on\n"

    append msg "$prompt" "config onerror {puts \$errorInfo; quit}\n"
    append msg "puts \$errorInfo; quit\n"
    append msg "$prompt" "config onerror {}\n"
    append msg "{}\n"

    append msg "$prompt" "config onfail {puts \$errorInfo; quit}\n"
    append msg "puts \$errorInfo; quit\n"
    append msg "$prompt" "config onfail {}\n"
    append msg "{}\n"

    append msg "$prompt" "config prompt scope\n"
    append msg "scope\n"
    append msg "top.addr4% proc myprompt {} { return \"\[senv time\]:\[senv scope\]:\[senv thread\]: \" }\n"
    append msg "top.addr4% config prompt myprompt\n"
    append msg "myprompt\n"
    append msg "10 ps:top.addr4:: config prompt default\n"
    append msg "$prompt\n"

    append msg "$prompt" "config sourcedirs ../verilog/src ~/vhdl/common\n"
    append msg "../verilog/src ~/vhdl/common\n"
    append msg "$prompt" "config sourcedirs [config sourcedirs] /u/source\n"
    append msg "../verilog/src ~/vhdl/common /u/source\n"

    return $msg
}

proc config::_manConfigPrompt {} {
    append msg "    config prompt ( scope | default | <user-defined-proc> )\n"
    append msg "        Change the command prompt.  If \"scope\" is specified, the\n"
    append msg "        prompt will display the current scope (or active scope\n"
    append msg "        if config followactivescope is on).  If \"default\" is\n"
    append msg "        specified, the prompt is reset to the default string.  If\n"
    append msg "        a value other than scope or default is specified, the value\n"
    append msg "        is expected to be the name of a proc defined by the user.\n"
    append msg "        That proc should return a string to use as the prompt.\n"
    return $msg
}

;#
;# Man for config -automxforce [on | off | ps ]
;#

proc config::_manConfigAutoMxForce {} {
    variable _ICL

    if { ! [synUtils::checkSupported automxforce _ICL] } { return }

    append msg "    config automxforce ( on | off | ps )\n"
    append msg "        Set the automxforce setup for propagating force in mx.\n"
    append msg "        \"on\"   - automxforce on partially ,\n"
    append msg "        \"off\"  - automxforce switched off, \n"
    append msg "        \"ps\"   - enable also for cases where the vector will be mapped to smaller sizes.\n"
    append msg "        Default is 'on'.\n"
    return $msg
}

;#
;# Man for config -stepintotblib [on | off]
;#

proc config::_manConfigStepintotblib {} {
    variable _ICL

    if { ! [synUtils::checkSupported stepintotblib _ICL] } { return }

    append msg "    config stepintotblib ( on | off )\n"
    append msg "        Set the stepintotblib setup for debuging into VMM/UVM/OVM.\n"
    append msg "        \"on\"   - debug into VMM/UVM/OVM ,\n"
    append msg "        \"off\"  - skip VMM/UVM/OVM souce code, \n"
    append msg "        Default is 'on'.\n"
    return $msg
}

;#
;# Man for config -printrealasdouble [on | off]
;#

proc config::_manConfigPrintrealasdouble {} {

    append msg "    config printrealasdouble ( on | off )\n"
    append msg "        Set the UCLI prints real numbers\n"
    append msg "        \"on\"   - print using the format specifier \"%g\" ,\n"
    append msg "        \"off\"  - print using the format specifier \"%f\" ,\n"
    append msg "        Default is 'off'.\n"
    return $msg
}

;#
;# Man for config - printrealasdoubleprecision [number]
;#
proc config::_manConfigPrintrealasdoublePrecision {} {
    append msg "    config printrealasdoubleprecision (number)\n"
    append msg "        Set the precision when UCLI prints real numbers\n"
    append msg "        Default value is 6.\n"
    return $msg
}

;#
;# Man for config - shownettyperesolvedtype [ on | off ]
;#
proc config::_manConfigShowNettypeResolvedType {} {
    append msg "    config shownettyperesolvedtype ( on | off )\n"
    append msg "        Set the UCLI prints nettype resolved type and resolution function\n"
    append msg "        \"on\"   - print the resolved type and resolution function of nettype,\n"
    append msg "        \"off\"  - print the base type of nettype,\n"
    append msg "        Default is 'off'.\n"
    return $msg
}

;#
;# Man for config - wildcardinescext [ on | off ]
;#
proc config::_manConfigWildcardInEscExt {} {
    append msg "    config wildcardinescext ( on | off )\n"
    append msg "        Treat '*' or '?' as a wildcard when it is in an escaped or extended identifier in UCLI 'search|dump|scope|show' commands\n"
    append msg "        \"on\"   - treat '*' or '?' as a wildcard,\n"
    append msg "        \"off\"  - treat '*' or '?' as a normal character,\n"
    append msg "        Default is 'off'.\n"
    return $msg
}

;#
;# Man for config - db_path <dir>
;#
proc config::_manConfigZebuDbPath {} {
    append msg "    config db_path (dir) \n"
    append msg "        Set the zebu db path \n"
    return $msg
}

;#
;# Man for config - waveform_capture_slicing [auto|<seconds>[s]|<size>MB|<samples>total_samples|<slices>slices|{<samples>total_samples,<slices>slices}]
;#
proc config::_manConfigWaveformCaptureSlicing {} {
    append msg "    config waveform_capture_slicing (auto|<seconds>\[s]|<size>MB|<samples>total_samples|<slices>slices|{<samples>total_samples,<slices>slices}) \n"
    append msg "        Set waveform capture slicing for ztdb dumping type qiwc and fwc \n"
    return $msg
}

;#
;# Man for config - dynamic_probe_slicing [auto|<seconds>[s]|<samples>total_samples|<slices>slices|{<samples>total_samples,<slices>slices}]
;#
proc config::_manConfigDynamicProbeSlicing {} {
    append msg "    config dynamic_probe_slicing (auto|<seconds>\[s]|<samples>total_samples|<slices>slices|{<samples>total_samples,<slices>slices}) \n"
    append msg "        Set dynamic_probe_slicing for ztdb dumping type dynamic_probe \n"
}

;#
;# Man for config -syscaddplainmembers [on | off | dontcare]
;#

proc config::_manConfigSyscAddPlainMembers {} {
    variable _ICL

    if { ! [synUtils::checkSupported syscaddplainmembers _ICL] } { return }

    append msg "    config syscaddplainmembers ( on | off | dontcare )\n"
    append msg "        Set syscaddplainmembers for dumping SystemC plain members to VPD.\n"
    append msg "        \"on\"        - dump SystemC plain members to VPD, \n"
    append msg "        \"off\"       - skip SystemC plain members, \n"
    append msg "        \"dontcare\"  - simulator decides, \n"
    append msg "        Default is 'dontcare'.\n"
    append msg "        Note:  If the UCLI config value is 'dontcare', the return value\n"
    append msg "               will also indicate the actual simulator configuration as\n"
    append msg "               'dontcare (on)' or 'dontcare (off)'.\n"
    return $msg
}

;#
;# Man for config -syscaddsourcenames [on | off | dontcare]
;#

proc config::_manConfigSyscAddSourceNames {} {
    variable _ICL

    if { ! [synUtils::checkSupported syscaddsourcenames _ICL] } { return }

    append msg "    config syscaddsourcenames ( on | off | dontcare )\n"
    append msg "        Set syscaddsourcenames for dumping SystemC source names to VPD.\n"
    append msg "        \"on\"        - dump SystemC source names to VPD, \n"
    append msg "        \"off\"       - skip SystemC source names, \n"
    append msg "        \"dontcare\"  - simulator decides, \n"
    append msg "        Default is 'dontcare'.\n"
    append msg "        Note:  If the UCLI config value is 'dontcare', the return value\n"
    append msg "               will also indicate the actual simulator configuration as\n"
    append msg "               'dontcare (on)' or 'dontcare (off)'.\n"
    return $msg
}

;#
;# Man for config -syscaddstructtypes [on | off | dontcare]
;#

proc config::_manConfigSyscAddStructTypes {} {
    variable _ICL

    if { ! [synUtils::checkSupported syscaddstructtypes _ICL] } { return }

    append msg "    config syscaddstructtypes ( on | off | dontcare )\n"
    append msg "        Set syscaddstructtypes for dumping SystemC struct tyes to VPD.\n"
    append msg "        \"on\"        - dump SystemC struct tyes to VPD, \n"
    append msg "        \"off\"       - skip SystemC struct tyes, \n"
    append msg "        \"dontcare\"  - simulator decides, \n"
    append msg "        Default is 'dontcare'.\n"
    append msg "        Note:  If the UCLI config value is 'dontcare', the return value\n"
    append msg "               will also indicate the actual simulator configuration as\n"
    append msg "               'dontcare (on)' or 'dontcare (off)'.\n"
    return $msg
}

;#
;# Man for config -ignore_run_in_proc [on | off]
;#

proc config::_manConfigignore_run_in_proc {} {

    append msg "    config ignore_run_in_proc ( on | off)\n"
    append msg "        Set the ignore_run_in_proc for ignoring run related commands\n"
    append msg "        in a procedure when breakpoints fire.\n"
    append msg "        \"on\"   - ignore_run_in_proc turned on,\n"
    append msg "        \"off\"  - ignore_run_in_proc turned off, \n"
    append msg "        Default is 'off'.\n"
    return $msg
}

;#
;#  Man for 'config -radix [ binary | decimal | octal | hexadecimal | symbolic]'
;#
proc config::_manConfigRadix {} {
    variable _ICL

    if { ! [synUtils::checkSupported radix _ICL] } { return }

    append msg "    config radix ( binary | decimal | octal | hexadecimal | symbolic)\n"
    append msg "        Set the radix used for obtaining values from ucli commands.\n"
    append msg "        Default is 'symbolic'.\n"
    return $msg
}

;#
;#  Man for 'config reset ( on | off )
;#
proc config::_manConfigReset {} {
    append msg "    config reset ( on | off )\n"
    append msg "        Specify \"on\" to have the start command reset config\n"
    append msg "        variables to their default state.  Specify \"off\" to\n"
    append msg "        keep the current config state after a start.\n"
    return $msg
}

;#
;#  Man for 'config -endofsim ( exit | noexit | ... )'
;#
proc config::_manConfigEndofsim {} {
    variable _ICL

    if { ! [synUtils::checkSupported endofsim _ICL] } { return }

    append msg "    config endofsim ( noexit | toolexit | exit )\n"
    append msg "        Controls behavior after tool event queue is empty:\n"
    append msg "        \"noexit\"   - tool remains active and connected to the debugger,\n"
    append msg "        \"toolexit\" - tool exits and debugger remains active,\n"
    append msg "        \"exit\"     - tool and debugger exit.\n"
    return $msg
}

;#
;#  Man for 'config vhdlassertignore'
;#
proc config::_manConfigVhdlAssertIgnore {} {
    variable _ICL

    if { ! [synUtils::checkSupported vhdlassertignore _ICL] } { return }

    append msg "    config vhdlassertignore ( notset | noignore | note | warning | error | failure )\n"
    append msg "        Ignore assert message with lower than or equal severity:\:\n"
    append msg "        \"notset\"   - default value, no assert message is ignored,\n"
    append msg "        \"noignore\" - no assert message is ignored,\n"
    append msg "        \"note\"     - any assert message with severity of note will be ignored,\n"
    append msg "        \"warning\"  - any assert message with severity of note/warning will be ignored,\n"
    append msg "        \"error\"    - any message with severity of note/warning/error will be ignored,\n"
    append msg "        \"failure\"  - any message with severity of note/warning/error/failure will be ignored.\n"
    return $msg
}

;#
;#  Man for 'config vhdlassertexit'
;#
proc config::_manConfigVhdlAssertExit {} {
    variable _ICL

    if { ! [synUtils::checkSupported vhdlassertexit _ICL] } { return }

    append msg "    config vhdlassertexit ( off | warning | error | failure )\n"
    append msg "        quit simulation when encounter assert message with equal or higher severity:\:\n"
    append msg "        \"off\"      - default value, no assert message will quit simulation\n"
    append msg "        \"warning\"  - any assert message with severity of warning/error/failure will quit simulation\n"
    append msg "        \"error\"    - any assert message with severity of error/failure will quit simulation\n"
    append msg "        \"failure\"  - any assert message with severity of failure will quit simulation\n"
    return $msg
}

;#
;#  Man for 'config onerror [script]'
;#
proc config::_manConfigOnerror {} {
    append msg "    config onerror <script>\n"
    append msg "        If a \"do\" macro doesn't define a local 'onerror' script,\n"
    append msg "        this script will be used.  (Local onerror scripts are only\n"
    append msg "        enabled when processing macros, see \"help do\" for more info\n"
    append msg "        on macro files.)\n"
    append msg "        The config onerror script will also be run if an error\n"
    append msg "        occurs in a -i file.  If the onerror script throws a tcl\n"
    append msg "        error, execution of the -do or -i file will abort, otherwise\n"
    append msg "        execution of the file continues.  Note that the -do and -i\n"
    append msg "        flags mentioned here are used on the tool command line, for\n"
    append msg "        example: \"simv -ucli -i batchtest.tcl\"\n"
    return $msg
}

;#
;#  Man for 'config onfail [script]'
;#
proc config::_manConfigOnfail {} {
    append msg "    config onfail <script>\n"
    append msg "        If a \"do\" macro doesn't define a local 'onfail' script,\n"
    append msg "        this script will be used.  (Local onfail scripts are only\n"
    append msg "        enabled when processing macros, see \"help do\" for more info\n"
    append msg "        on macro files.)\n"
    append msg "        The config onfail script will also be run if a system fault\n"
    append msg "        occurs in a -i file.  If the onfail script throws a tcl\n"
    append msg "        error, execution of the -do or -i file will abort, otherwise\n"
    append msg "        execution of the file continues.  Note that the -do and -i\n"
    append msg "        flags mentioned here are used on the tool command line, for\n"
    append msg "        example: \"simv -ucli -i batchtest.tcl\"\n"
    return $msg
}

;#
;#  Man for 'config sourcedirs dir1 dir2'
;#
proc config::_manConfigSourceDirs {} {
    append msg "    config sourcedirs <dir1> <dir2> ...\n"
    append msg "        Specify a space-separated list of directories to be\n"
    append msg "        searched when looking for source files. The list given\n"
    append msg "        on the command line replaces the existing search list.\n"
    append msg "        Use an empty string to delete the entire list.\n"
    return $msg
}

;#
;#  Man for 'config followactivescope <on | off>'
;#
proc config::_manConfigFollowactivescope {} {

    append msg "    config followactivescope ( on | off )\n"
    append msg "        Controls whether current scope should follow active scope.\n"
    append msg "        Default is 'off'.\n"
    return $msg
}

;#
;#  Man for 'config timebase'
;#
proc config::_manConfigTimeBase { } {
    variable _ICL

    if { ! [synUtils::checkSupported timebase _ICL] } { return }

    append msg "    config timebase \[number\]<unit>\n"
    append msg "        Set the timebase used for setting the time unit for ucli commands.\n"
    append msg "        Where the optional \[number\] is one of 1, 10 or 100 and\n"
    append msg "        <unit> is one of fs, ps, ns, us, ms or s.\n"
    append msg "        Default is the timePrecision value, see \"senv timePrecision\".\n"
    return $msg
}

;#
;#  Man for 'config resultlimit'
;#
proc config::_manConfigResultLimit { } {
    variable _ICL

    if { ! [synUtils::checkSupported resultlimit _ICL] } { return }

    append msg "    config resultlimit <number>\n"
    append msg "        Set the maximum number of items returned by a command.\n"
    append msg "        Where the <number> is an integer.\n"
    append msg "        Default is 1024.\n"
    return $msg
}

;#
;#  Man for 'config checkpointdepth'
;#
proc config::_manConfigCheckpointDepth { } {
    append msg "    config checkpointdepth <number>\n"
    append msg "        Set the maximum number of checkpoints which can be stored.\n"
    append msg "        Where the <number> is an integer.\n"
    append msg "        Default is 10.\n"
    return $msg
}
;#
;#  Man for 'config stopcheckpoints'
;#
proc config::_manConfigStopCheckpoints { } {
    append msg "    config stopcheckpoints <number>\n"
    append msg "        Set the maximum number of checkpoints which will be\n"
    append msg "        created by simulation stops.\n"
    append msg "        Where the <number> is an integer.\n"
    append msg "        Default is 0 (don't create any checkpoint by stop).\n"
    return $msg
}
;#
;#  Man for 'config uvmcheckpoints'
;#
proc config::_manConfigUvmCheckpoints { } {
    append msg "    config uvmcheckpoints ( on | off )\n"
    append msg "        Create checkpoints for UVM run and build phases.\n"
    append msg "        Default is off.\n"
    return $msg
}
;#
;#  Man for 'config uvmdebugpoints'
;#
proc config::_manConfigUvmDebugPoints { } {
    append msg "    config uvmdebugpoints ( on | off )\n"
    append msg "        Create debug points on UVM errors.\n"
    append msg "        Default is off.\n"
    return $msg
}

;#
;#  Man for 'config virtualcheckpoints'
;#
proc config::_manConfigVirtualCheckpoints { } {
    append msg "    config virtualcheckpoints ( on | off )\n"
    append msg "        Create virtual checkpoints if possible\n"
    append msg "        (when reverse debug is enabled).\n"        
    append msg "        Default is on.\n"
    return $msg
}

;#
;#  Man for 'config checkpointcompression'
;#
proc config::_manConfigCheckpointCompression { } {
    append msg "    config checkpointcompression ( high | medium | low )\n"
    append msg "        Specify checkpoint compression level when saving session.\n"
    append msg "        Lower compression level implies much faster run-time.\n"        
    append msg "        Default is low.\n"
    return $msg
}


;#
;#  Man for 'config checkpointdistribution'
;#
proc config::_manConfigCheckpointDistribution { } {
    append msg "    config checkpointdistribution ( log | hybrid )\n"
    append msg "        Specify the desired checkpoint distribution by auto-checkpointing.\n"
    append msg "        By 'log' increasingly more checkpoints are kept towards\n"        
    append msg "        the current simulation execution position.\n"
    append msg "        By 'hybrid' the half of checkpoints is reserved to\n"
    append msg "        create linear distribution and other half is used as by 'log'.\n"
    append msg "        Default is 'hybrid'.\n"
    return $msg
}


;#
;#  Man for 'config debugpoints'
;#
proc config::_manConfigDebugPoints { } {
    append msg "    config debugpoints <count>\n"
    append msg "        Specify the maximum number of debug point checkpoints to be created.\n"
    append msg "        Default is 5.\n"
    return $msg
}


;#
;#  Man for 'config debugpointinterval'
;#
proc config::_manConfigDebugPointInterval { } {
    append msg "    config debugpointinterval <sec>\n"
    append msg "        Specify debug range in seconds which should be provided\n"
    append msg "        before debug point.\n"
    append msg "        Default is 10.\n"
    return $msg
}


;#
;#  Man for 'config reversedebug'
;#
proc config::_manConfigReverseDebug { } {
    append msg "    config reversedebug ( on | off )\n"
    append msg "        Enable/disable reverse debug.\n"
    append msg "        Default is off.\n"
    return $msg
}
;#
;#  Man for 'config keepfuture'
;#
proc config::_manConfigKeepFuture { } {
    append msg "    config keepfuture ( on | off )\n"
    append msg "        Keep checkpoints in the future as well as active\n"
    append msg "        simulation point after rewind or reverse execution commands.\n"
    append msg "        Default is off.\n"
    return $msg
}
;#
;#  Man for 'config checkpointgenerate'
;#
proc config::_manConfigCheckpointGenerate { } {
    append msg "    config checkpointgenerate <number>\n"
    append msg "        Set the maximum number of automatic checkpoint generation to <number>, \n"
    append msg "        where <number> is an integer.\n"
    append msg "        Default is 0 (don't create checkpoints automatically).\n"
    return $msg
}
;# 
;#  Man for 'config checkpointinterval'
;# 
proc config::_manConfigCheckpointInterval { } {
    append msg "    config checkpointinterval <number>\n"
    append msg "       Set the time interval to <number> at which automatic\n"
    append msg "       checkpoints are to be generated,\n"
    append msg "       where <number> is an integer (in milliseconds).\n"
    append msg "       Default is 1000 (milliseconds)\n"
    return $msg
}
;# 
;# Man for 'config reverse_cbreakpoints'
;#
proc config::_manConfigReverseCBreakpoints { } {
    append msg "    config reverse_cbreakpoints ( on | off )\n"
    append msg "       Stop at C/C++ breakpoints while running reverse.\n"
    append msg "       Default is off.\n"
    return $msg
}
;# 
;#  Man for 'config restorecheckpoints'
;# 
proc config::_manConfigRestoreCheckpoints { } {
    append msg "    config restorecheckpoints <number>\n"
    append msg "       Set the number of most recently restored checkpoint images to be kept in memory.\n"
    append msg "       where <number> is an integer.\n"
    append msg "       Default is 2. 0 means unlimited.\n"
    return $msg
}
;#
;#  Man for 'config resultlimitmsg'
;#
proc config::_manConfigResultLimitMsg { } {
    append msg "    config resultlimitmsg ( on | off )\n"
    append msg "        Controls whether msg is displayed when resultlimit exceeded.\n"
    append msg "        Default is 'on'.\n"
    return $msg
}
;#
;#  Man for 'config doverbose'
;#
proc config::_manConfigDoVerbose { } {
    append msg "    config doverbose ( on | off )\n"
    append msg "        Controls whether flat trace is created for synopsys::do.\n"
    append msg "        Default is 'off'.\n"
    return $msg
}
;#
;#  Man for 'config cmdecho'
;#
proc config::_manConfigCmdEcho { } {
    append msg "    config cmdecho ( on | off )\n"
    append msg "        Controls whether ucli commands/results are echoed for simv -i/-do.\n"
    append msg "        Default is 'on'.\n"
    return $msg
}

;#
;#  Man for 'config autocheckpoint'
;#
proc config::_manConfigAutoCheckpoint { } {
    append msg "    config autocheckpoint ( on | off )\n"
    append msg "        Controls whether ucli checkpoints are created prior to running 'run' 'step' 'next' \n"
    append msg "        Default is 'off'.\n"
    return $msg
}

;#
;#  Man for 'config ckptfsdbcheck'
;#
proc config::_manConfigCkptFsdbCheck { } {
    append msg "    config ckptfsdbcheck ( on | off )\n"
    append msg "        Controls whether ucli checkpoint feature is enabled when FSDB user tasks are detected.\n"
    append msg "        Default is 'on'.\n"
    return $msg
}

;#
;#  Man for 'config precheckpoint'
;#
proc config::_manConfigPreCheckpoint { } {
    append msg "    config precheckpoint -add|-remove cmdList\n"
    append msg "        'checkpoint -add' command is executed before executing \n"
    append msg "        any command in the precheckpoint list. \n"
    append msg "        Default is synopsys::run, synopsys::step and synopsys::next Command list.\n"
    return $msg
}

;#
;#  Man for 'config postcheckpoint'
;#
proc config::_manConfigPostCheckpoint { } {
    append msg "    config postcheckpoint -add|-remove cmdList\n"
    append msg "        'checkpoint -add' command is executed after executing \n"
    append msg "        any command in the postcheckpoint list. \n"
    append msg "        Default is Nil Command list.\n"
    return $msg
}

;#
;#  Man for 'config autodumphierarchy'
;#
proc config::_manConfigAutoDumphierarchy { } {
    append msg "    config autodumphierarchy ( on | off )\n"
    append msg "        Controls whether hierarchical dump commands is sync'd across ucli checkpoints \n"
    append msg "        Default is 'off'.\n"
    return $msg
}

;#
;#  Man for 'config expandvectors'
;#
proc config::_manConfigExpandVectors { } {
    append msg "    config expandvectors ( on | off )\n"
    append msg "        Controls whether verilog wire type vectors are bit-blasted or not.\n"
    append msg "        Bit Blasting vectors allows strength information to be dumped but comes with a performance cost.\n"
    append msg "        Default is 'off'.\n"
    return $msg
}


;#
;#  Man for 'config' command
;#
proc config::_manConfig_ { { type all } } {
    set msg ""

    switch -glob -- $type {
        automxforce { set msg [_manConfigAutoMxForce] }
        onerror { set msg [_manConfigOnerror] }
        onfail { set msg [_manConfigOnfail] }
        endofsim { set msg [ _manConfigEndofsim ] }
        ignore_run_in_proc { set msg [ _manConfigignore_run_in_proc ] }
        prompt { set msg [ _manConfigPrompt ] }
        radix { set msg [ _manConfigRadix ] }
        reset { set msg [_manConfigReset] }
        timebase { set msg [ _manConfigTimeBase ] }
        sourcedirs { set msg [_manConfigSourceDirs] }
        followactivescope { set msg [ _manConfigFollowactivescope ] }
        resultlimit { set msg [ _manConfigResultLimit ] }
        resultlimitmsg { set msg [ _manConfigResultLimitMsg ] }
        checkpointdepth { set msg [ _manConfigCheckpointDepth ] }
        stopcheckpoints { set msg [ _manConfigStopCheckpoints ] }
        uvmcheckpoints { set msg [ _manConfigUvmCheckpoints ] }
        uvmdebugpoints { set msg [ _manConfigUvmDebugPoints ] }
        virtualcheckpoints { set msg [ _manConfigVirtualCheckpoints ] }
        checkpointcompression { set msg [ _manConfigCheckpointCompression ] }
        checkpointdistribution { set msg [ _manConfigCheckpointDistribution ] }
        debugpoints { set msg [ _manConfigDebugPoints ] }
        debugpointinterval { set msg [ _manConfigDebugPointInterval ] }
        reversedebug { set msg [ _manConfigReverseDebug ] }
        keepfuture { set msg [ _manConfigKeepFuture ] }
        checkpointgenerate { set msg [ _manConfigCheckpointGenerate ] }
        checkpointinterval { set msg [ _manConfigCheckpointInterval ] }
	reverse_cbreakpoints { set msg [ _manConfigCBreakpoints ] }
        restorecheckpoints { set msg [ _manConfigRestoreCheckpoints ] }
        doverbose { set msg [ _manConfigDoVerbose ] }
        cmdecho { set msg [ _manConfigCmdEcho ] }
        autocheckpoint { set msg [ _manConfigAutoCheckpoint ] }
        ckptfsdbcheck { set msg [ _manConfigCkptFsdbCheck ] }
        autodumpheirarchy { set msg [ _manConfigAutoDumpHeirarchy ] }
        precheckpoint { set msg [ _manConfigPreCheckpoint ] }
        postcheckpoint { set msg [ _manConfigPostCheckpoint ] }
        expandvectors { set msg [ _manConfigExpandVectors ] }
        stepintotblib { set msg [_manConfigStepintotblib] }
        printrealasdouble { set msg [_manConfigPrintrealasdouble] }
        printrealasdoubleprecision { set msg [_manConfigPrintrealasdoublePrecision] }
        db_path { 
            if { [info exists synopsys::env(hasZebu)] } {
                set msg [_manConfigZebuDbPath]
            }
        }
        waveform_capture_slicing auto {
            if { [info exists synopsys::env(hasZebu)] } {
                set msg [_manConfigWaveformCaptureSlicing]
            }
        }
        dynamic_probe_slicing {
            if { [info exists synopsys::env(hasZebu)] } {
                set msg [_manConfigDynamicProbeSlicing]
            }
        }
        syscaddplainmembers { set msg [_manConfigSyscAddPlainMembers] }
        syscaddsourcenames { set msg [_manConfigSyscAddSourceNames] }
        syscaddstructtypes { set msg [_manConfigSyscAddStructTypes] }
        vhdlassertignore { set msg [ _manConfigVhdlAssertIgnore ] }
        vhdlassertexit { set msg [ _manConfigVhdlAssertExit ] }
        all -
        info -
        default {
            set msg [config::_manConfigInfo]
        }
    }

    return $msg
}


# Return 1 if simv is configured to generate automatic time checkpoints.
proc config::generatingAutoCheckpoints {} {
    variable env
    return [expr $env(checkpointgenerate)>0];
}

