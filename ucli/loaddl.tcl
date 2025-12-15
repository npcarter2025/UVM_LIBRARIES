#
#    Copyright (c) 2003 Synopsys...
#
#
#    File:    loaddl.tcl
#    Summary: Synopsys loaddl package
#             Routines associated with loaddl feature for quick loading of dynamic
#             libraries in simv/ucli process.
#             Usage:
#                 synopsys::loaddl [<-simv|-ucli>] <shared object name> <tcllist of symbols>
#             For example:
#                 synopsys::loaddl -simv mySharedObject1.so {func1 func2 func3}
#                 synopsys::loaddl -ucli mySharedObject2.so {tcl_func1 tcl_func2 tcl_func3}
#             Note :
#                 Its user's responsibility to make sure that symbols from different
#                 shared objects do not collide.
#
#    Author:  Kaushal Kishore

package require Tcl 8.3

package provide loaddl 1.0

;#
;#  Extend the 'synopsys' package to support 'loaddl'
;#

namespace eval synopsys {

    proc loaddl { args } {
        # Check whether the command is even valid to run at this stage.

        # To keep DVE happy
        if { [ucliCore::isSimRunning] == 0 } { return }

        set validState [ synUtils::validateCmdToRun "loaddl" ]
        if {$validState != "OK" } {
            return -code error $validState
        }

        if { [llength $args] == 0 || [synUtils::matches "-help" $args] } {
            return [help synopsys::loaddl]
        }

        register::preExists "synopsys::loaddl" [list $args]

        # parse command and options
        eval loaddl::_parseOptions $args

        # send ICL to the tool and get a tool response
        set iclRtn [ loaddl::_issueICL ]

        register::postExists "synopsys::loaddl" $iclRtn [list $args]

        # format output
        return [ loaddl::_formatOutputPretty $iclRtn ]
    }
}  ;# end of namespace

;# -----------------------------------------------------------
;#  loaddl namespace
;# -----------------------------------------------------------

namespace eval loaddl {
    # debug variables
    variable Var
    variable Symbols ""       ;# List of symbols loaded successfully by the command
    variable simvSymbols   {} ;# All the symbols currently loaded under simv
    variable ucliSymbols   {} ;# All the symbols currently loaded under simv
}

;# -----------------------------------------------------------
;#  loaddl initialization routines
;# -----------------------------------------------------------
proc loaddl::_init { } { }


namespace eval loaddl { _init }   ;# force initial settings

;# -----------------------------------------------------------
;#  loaddl procedures
;# -----------------------------------------------------------

;#
;#  Parse the arguments to 'synopsys::loaddl'
;#
proc loaddl::_parseOptions { args } {
    variable Var
    variable Symbols
    array unset Var
    set Symbols ""

    set argCount [ llength $args ]
    if { $argCount <= 1 } {
        return -code error [synUtils::ucliMsgReport UCLI-052 loaddl $argCount {at least 2}]
    } else {
        set Var(Version) ""
        set Var(Debug) 0
        set idx 0
        set flag [lindex $args $idx]
        switch -glob -- $flag {
            -simv {
                incr idx ; set Var(Simv) [lindex $args $idx]
                incr idx ; set Symbols [lindex $args $idx]
            }
            -ucli {
                if { [ucliCore::isNativeUcliMode] } {
                    return -code error [synUtils::ucliMsgReport UCLI-168 "loaddl -ucli"]
                }
                incr idx ; set Var(Ucli) [lindex $args $idx]
                incr idx ; set Symbols [lindex $args $idx]
            }
            -un* {
                if { [synUtils::matches "-unload" $flag] } {
                    incr idx ; set Var(UnloadSimv) [lindex $args $idx]
                } elseif { [synUtils::matches "-unloadSimv" $flag] } {
                    incr idx ; set Var(UnloadSimv) [lindex $args $idx]
                } elseif { [synUtils::matches "-unloadUcli" $flag] } {
                    if { [ucliCore::isNativeUcliMode] } {
                        return -code error [synUtils::ucliMsgReport UCLI-168 "loaddl -unloadUcli"]
                    }
                    incr idx ; set Var(UnloadUcli) [lindex $args $idx]
                } else {
                    return -code error [synUtils::ucliMsgReport UCLI-003 $flag loaddl]
                }
            }
            -* {
                return -code error [synUtils::ucliMsgReport UCLI-003 $flag loaddl]
            }
            default {
                set Var(Simv) [lindex $args $idx]
                incr idx ; set Symbols [lindex $args $idx]
            }
        }

        if { $idx < $argCount - 1 } {
            incr idx
            set flag [lindex $args $idx]
            switch -glob -- $flag {
                -debug {
                    set Var(Debug) 1
                }
                default {
                    return -code error [synUtils::ucliMsgReport UCLI-003 $flag loaddl]
                }
            }
        }

        if { $idx < $argCount -1 } {
            incr idx
            set flag [lindex $args $idx]
            return -code error [synUtils::ucliMsgReport UCLI-159 $flag]
        }
    }

    return
}

;#
;#  Issue the correct ICL command given teh arguments specified
;#
proc loaddl::_issueICL { } {
    variable Var
    variable Symbols
    variable simvSymbols
    variable ucliSymbols

    set iclRtn ""

    if { [info exists Var(Ucli)] } {
        set Var(Ucli) [scanPkgIndexFilesForName $Var(Ucli)]
        if { [catch {loadSharedObject $Var(Ucli) $Symbols} iclRtn] } {
            return -code error [synUtils::ucliMsgReport UCLI-LOADDL-INTERNAL Load $iclRtn]
        }
        set funcList [split [string trim $iclRtn] " "]
        for {set i 0} { $i < [llength $funcList] } {incr i} {
            set curFuncName [lindex $funcList $i]
            set newProc "proc ::$curFuncName { args } { if { \[catch {vcsExecFuncInSharedObject $curFuncName \$args} retVal\] } { return -code error \[synUtils::ucliMsgReport UCLI-LOADDL-INTERNAL Exec \$retVal\]} ; return \$retVal } "
            set ret1 [ uplevel 1 [eval $newProc]]
        }
        if { [llength $ucliSymbols] != 0 } {
            set newSymbolList [join [linsert $ucliSymbols end $iclRtn] " "]
            set ucliSymbols $newSymbolList
        } else { set ucliSymbols $iclRtn }
        append iclRtn "\nLoaded $Var(Ucli)$Var(Version)"

    } elseif { [info exists Var(Simv)] } {
        set Var(Simv) [scanPkgIndexFilesForName $Var(Simv)]
        if { [catch { synUtils::sendTool _icl_loaddl -load $Var(Simv) $Symbols $Var(Debug)} iclRtn] } {
            return -code error [synUtils::ucliMsgReport UCLI-LOADDL-INTERNAL Load $iclRtn]
        }
        set funcList [split [string trim $iclRtn] " "]
        for {set i 0} { $i < [llength $funcList] } {incr i} {
            set curFuncName [lindex $funcList $i]
            set newProc "proc ::$curFuncName { args } { if { \[catch { synUtils::sendTool _icl_loaddl -exec $curFuncName \$args} iclRtn\] } { return -code error \[synUtils::ucliMsgReport UCLI-LOADDL-INTERNAL Exec \$iclRtn\]} ; return \$iclRtn } "
            set ret [ uplevel 1 [eval $newProc]]
        }
        if { [llength $simvSymbols] != 0 } {
            set newSymbolList [join [list $simvSymbols $iclRtn] " "]
            set simvSymbols $newSymbolList
        } else { set simvSymbols $iclRtn }
        append iclRtn "\nLoaded $Var(Simv)$Var(Version)"

    } elseif { [info exists Var(UnloadSimv)] } {
        set Var(UnloadSimv) [scanPkgIndexFilesForName $Var(UnloadSimv)]
        if { [catch { synUtils::sendTool _icl_loaddl -unload $Var(UnloadSimv)} iclRtn] } {
            return -code error [synUtils::ucliMsgReport UCLI-LOADDL-INTERNAL Unload $iclRtn]
        }
        set funcList [split [string trim $iclRtn] " "]
        for {set i 0} { $i < [llength $funcList] } {incr i} {
            set curFuncName [lindex $funcList $i]
            set newProc "proc ::$curFuncName { args } { return -code error \[synUtils::ucliMsgReport UCLI-LOADDL-UNLOAD $Var(UnloadSimv) $curFuncName\] } "
            set ret [ uplevel 1 [eval $newProc]]
            set itemIdx [lsearch $simvSymbols $curFuncName]
            set simvSymbols [lreplace $simvSymbols $itemIdx $itemIdx]
        }
        append iclRtn "\nUnloaded $Var(UnloadSimv)$Var(Version)"

    } elseif { [info exists Var(UnloadUcli)] } {
        set Var(UnloadUcli) [scanPkgIndexFilesForName $Var(UnloadUcli)]
        if { [catch {unloadSharedObject $Var(UnloadUcli) } iclRtn] } {
            return -code error [synUtils::ucliMsgReport UCLI-LOADDL-INTERNAL Unload $iclRtn]
        }
        set funcList [split [string trim $iclRtn] " "]
        for {set i 0} { $i < [llength $funcList] } {incr i} {
            set curFuncName [lindex $funcList $i]
            set newProc "proc ::$curFuncName { args } { return -code error \[synUtils::ucliMsgReport UCLI-LOADDL-UNLOAD $Var(UnloadUcli) $curFuncName\] } "
            set ret1 [ uplevel 1 [eval $newProc]]
            set itemIdx [lsearch $ucliSymbols $curFuncName]
            set ucliSymbols [lreplace $ucliSymbols $itemIdx $itemIdx]
        }
        append iclRtn "\nUnloaded $Var(UnloadUcli)$Var(Version)"
    }

    return $iclRtn
}

;#
;#  Format the 'pretty' output
;#
proc loaddl::_formatOutputPretty { iclRtn } {
    variable Var

    if { [info exists Var(UnloadSimv)] || [info exists Var(UnloadUcli)] } {
        set msg "List of Symbols Unloaded : $iclRtn "
    } else {
        set msg "List of Symbols Loaded : $iclRtn "
    }
    return $msg
}

;#
;# Use package commands to see if name is listed in a pkgIndex.tcl
;# file.  If so, return the pathname listed there.
;#
;# Providing support for pkgIndex.tcl allows us to release packages
;# of tcl and .so code to customers, who can then load the code
;# using standard builtin tcl commands. They will not need to set
;# LD_LIBRARY_PATH.  For example:
;#
;#    ucli% lappend auto_path <package_directory>
;#    ucli% package require <package_name>
;#
proc loaddl::scanPkgIndexFilesForName { name } {
    variable Var

    ;# first check to see if this looks like a package name
    if { [string first [info sharedlibextension] $name] != -1 } {
        return $name               ;# not package, name has .so extension
    }
    if { [regexp {/} $name] } {
        return $name               ;# not package, name is relative/absolute
    }

    ;# search for a dummy package name to force the package command
    ;# to refresh it's database.
    catch { package require xxxxxxxx }

    ;# check for version number ... format is pkgname[:version]
    set version [string first : $name]
    if { $version != -1 } {
        set pkgname [string range $name 0 [expr $version - 1]]
        set version [string range $name [expr $version + 1] end]

    } else {
        ;# version number was not given
        set pkgname $name

        ;# if the package is named in a pkgIndex.tcl file,
        ;# it'll have a version number
        set versions [package versions $pkgname]
        if { $versions == "" } {
            return $name
        }

        ;# if multiple versions, get highest version number
        set version 0
        foreach v [split $versions] {
            if { [package vcompare $v $version] == 1 } {
                set version $v
            }
        }
    }

    ;# if this is a loadable object,
    ;# package ifneeded will return "load /path/name.so"
    set loadcmd [package ifneeded $pkgname $version]
    set type [lindex $loadcmd 0]
    set path [lindex $loadcmd 1]
    if { $type == "load" && $path != "" } {
        set Var(Version) " version $version"
        return $path
    }

    ;# return the original name
    return $name
}


;#-------------------------------------------------------------------
;#  Man/help for 'loaddl'
;#-------------------------------------------------------------------

helpdoc set {synopsys::loaddl} {
    brief { Loads/unloads user's dynamic object in simulator space }
    usage {
        loaddl <shared-object> <symbols> [-debug] [-simv|-ucli]
            where shared-object is the full /path/name.ext of the file.
            where symbols is a list of function names to be loaded.
            where the symbols are loaded into the simv executable (default).
            where the symbols are loaded into UCLI (in -ucli2Proc mode).
            additional information with -debug.

        loaddl <package-name>[:<version>] <symbols> [-debug] [-simv|-ucli]
            where package-name is a name listed in a pkgIndex.tcl file.
            where symbols is a list of function names to be loaded.
            the latest version will be loaded if unspecified.
            where the symbols are loaded into the simv executable (default).
            where the symbols are loaded into UCLI (in -ucli2Proc mode).
            additional information with -debug.

        loaddl -unload <shared-object>|<package-name> [-debug] [-simv|-ucli]
            where the shared-object is unloaded.
            where the symbols are unloaded from the simv executable (default).
            where the symbols are unloaded from UCLI (in -ucli2Proc mode).
            additional information with -debug.
    }
    examples {
        Specify the shared object using full pathname:
            cmd% loaddl /path/to/myShared1.so {func1 func2 func3}
            cmd% loaddl -unload /path/to/myShared1.so

        Specify using a package name:
            cmd% lappend auto_path /path/to/share/directory
            cmd% loaddl myShared1 {func1 func2 func3}
            cmd% loaddl myShared2 {func4 func5 func6}
            cmd% loaddl -unload myShared1

            where packages myShared1 and myShared2 are listed in
            pkgIndex.tcl files using the standard Tcl scheme for
            locating shared object, for example:

            package ifneeded myShared1 1.0 "load [file join $dir myShared1[info sharedlibextension]]"
            package ifneeded myShared2 1.3 "load [file join $dir myShared2[info sharedlibextension]]"

        Note:
          The prototype for functions is: char* func1(int argc, const char *argv[])
          Function names must be unique across all shared objects.
    }
}
