########################################################################
# Package: snpsTclPro
# Version: 1.0
# Date:    04/30/2001
#
# Description:
#   This package defines utilities to streamline the process of
#   debugging Tcl scripts for Synopsys applications.  It uses TclPro
#   tools or Synopsys applications based on the TclPro tools.
#
#   This package requires version 1.3 or greater of the TclPro tools.
#
#   To use the packages add the following to your .synopsys setup file.
#
#      package require snpsTclPro
#
#
# Namespace: snpsTclPro
#
# Exported Commands:
#   debug_script script {port 2576} {host localhost}
#
#       Provides an interface to the Prodebug Tcl debugger
#       This command will connect to an existing prodebug or
#       launch one, and then source the specified script so
#       that it can be debugged.  If the tool is already
#       connected to the debugger then the script will simply
#       be sourced.
#
#   check_script [options] filePattern
#       Provides an interface to the snps_checker Tcl static
#       checker. This command will search for Synopsys
#       extensions for the checker and add them to the
#       snps_checker command line and then invoke snps_checker
#       with the arguments specified.  This does not depend
#       on any TclPro installation.  All necessary files are
#       shipped with this Synopsys release.
#
#       Note that unlike other Synopsys application commands,
#       any command dash options must go ahead of the scripts
#       that you want to check.
#
# Required Setup
#   env(SNPS_TCLPRO_HOME) - Specifies the path to the TclPro tools
#                           installation. We will determine the platform
#                           specific bin directory from this value.
#                           Note that this is NOT required for running
#                           the syntax/semantic checker (check_script).
#
#########################################################################

package provide snpsTclPro 1.0

#########################################################################
#  HISTORY
#  Apr 30 2001 - Updated check_script to handle the
#    new snps_checker_exec (all plattorms).
#
#########################################################################

namespace eval snpsTclPro {
    suppress_message "CMD-041"
    variable debugger_initialized 0
    variable debuggerPipe 0
    variable debuggerStartWait 20000
    namespace export debug_script check_script set_debugger_start_timeout
    unsuppress_message "CMD-041"
}

#--------------------------------------------------------------------------
#
# Abstract:
#   Query/Set the delay used when launching prodebug before trying to
#   contact the debugger.
#
# Args:
#   val "timout value in ms"
#
# Returns:
#   previous value of the timeout
#
proc snpsTclPro::set_debugger_start_timeout { {val ""} } {
    variable debuggerStartWait
    set oldVal $debuggerStartWait
    if { [string is integer -strict $val] && $val >= 0 } {
        set debuggerStartWait $val
    }
    return $oldVal
}

#--------------------------------------------------------------------------
#
# Abstract:
#   Return the full path to the TclPro bin directory, based on the
#   environment variables SNPS_TCLPRO_HOME and SNPS_TCLPRO_BIN. If both
#   are specified then the SNPS_TCLPRO_BIN variable is used.
#
# Args:
#   none
#
# Returns:
#   full path to the TclPro platform-specific bin directory
#
proc snpsTclPro::get_tclpro_bin {} {

    set tclProBin ""
    if { [info exists ::env(SNPS_TCLPRO_BIN)] } {
        set tclProBin $::env(SNPS_TCLPRO_BIN)
    } elseif { [info exists ::env(SNPS_TCLPRO_HOME)] } {
        set plat ""
        switch -- $::sh_arch {
            sparcOS5          { set plat "solaris-sparc" }
            sparc64           { set plat "solaris-sparc" }
            hp32              { set plat "hpux-parisc" }
            hp64              { set plat "hpux-parisc" }
            linux             { set plat "linux-ix86" }
            linuxipf          { set plat "linux-ia64" }
            gccsparcOS5       { set plat "solaris-sparc" }
            hpux10            { set plat "hpux-parisc" }
            sgimips           { set plat "irix-mips"}
            msvc50            { set plat "win32-ix86"}
        }
        if { ! [string equal $plat ""] } {
            set tclProBin [file join $::env(SNPS_TCLPRO_HOME) $plat bin]
        }
    }

    if { [string equal $tclProBin ""] } {
        error "Could not find TclPro directory settting from environment variables SNPS_TCLPRO_HOME or SNPS_TCLPRO_BIN"
    }

    if { ![file isdirectory $tclProBin] } {
        error "TCLPRO bin directory $tclProBin is not a directory"
    }
    return $tclProBin
}
#--------------------------------------------------------------------------
#
# Abstract:
#   Find a writable directory and generate a file name which does not
#   collide with an existing file in that directory.
#
# Args:
#   namebase   "basename of the file to be generated"
#   defaultDir "first directory to try"
#
# Returns:
#   full path name to use for a temporary file
#
proc snpsTclPro::getTempFileName { {nameBase ""} {defaultDir ""}} {

    if { [string equal $nameBase ""] } {
        set nameBase "tmp"
        append nameBase [pid]
    }

    #
    # Setup a list of dirs to check for one which
    # exists and is writable
    #

    # setup some arch-specific dirs to be searched
    global sh_arch
    if { $sh_arch == "x86NT" || $sh_arch == "msvc50" } {
        set tmpDirList {
            "."
        }
        set envVars "TMP TEMP"
    } else {
        set tmpDirList {
            "/usr/tmp"
            "/var/tmp"
            "."
        }
        set envVars "TMPDIR"
    }
    # add dirs from env vars
    global env
    foreach envVar $envVars {
        if { [info exists env($envVars)] } {
            set tmpDirList [concat $env($envVars) $tmpDirList]
        }
    }
    # add the dir from the switch
    if { $defaultDir != "" } {
        set tmpDirList [concat $defaultDir $tmpDirList]
    }

    #
    # search the dirs in the list for one which is writable
    set tmpdir ""
    foreach dir $tmpDirList {
        set fullDirName ""
        catch {set fullDirName [glob $dir]}
        if { [file isdirectory $fullDirName] &&
            [file writable $fullDirName] } {
            set tmpdir $fullDirName
            break
        }
    }
    if { $tmpdir == "" } {
        return -code error "Could not find a writable tmp directory"
    }

    #
    # found a writable dir now gen a tmp name
    #
    set tmpName $nameBase
    set cnt ""
    while { [file exists [file join $fullDirName $tmpName$cnt]] } {
        if { $cnt ==  "" } {
            set tmpName "$tmpName[pid]"
            set cnt 0
        } else {
            incr cnt
        }
    }
    set tmpName [file join $fullDirName $tmpName$cnt]
    return $tmpName
}

#--------------------------------------------------------------------------
#
# Abstract:
#   Execute prodebug and connect it to this process. This proc tracks
#   the status of the debugger connection and it a noop if we are
#   already connected to the debugger.  If the default specified port is
#   busy then the routine will search for an unused port before
#   launching the debugger.
#
# Args:
#   port   "initial port to try to connect to the debugger"
#
# Returns:
#   none
#
proc snpsTclPro::run_prodebug { {port "2576"}} {
    variable debugger_initialized
    variable debuggerStartWait
    set host localhost

    if { [debugger_alive] || $debugger_initialized } {
        return
    }

    variable debuggerPipe
    set tclProBin [get_tclpro_bin]
    set prodebug [file join $tclProBin prodebug]
    if { ![file executable $prodebug] } {
        error "Could not find prodebug executable $prodebug"
    }

    #
    # find a free port
    set initPort $port
    set maxPort [expr {$initPort + 50}]
    set sock ""
    while { ![catch {set sock [socket $host $port]}] && $port < $maxPort } {
        catch {close $sock}
        incr port
    }
    if { $port < $maxPort } {
        echo "Selected port $port on host $host"
    } else {
        error "Could not find unused port on $host from $initPort - $maxPort"
    }

    #
    # generate the dynamic project file
    set tmpFile [getTempFileName Synopsys-${::synopsys_program_name}-prodebug]
    append tmpFile ".tpj"
    set f [open $tmpFile w]
    puts $f "appType remote"
    puts $f "portRemote $port"
    #puts $f "appInterp $exec"
    close $f

    #
    # set the TCLPRO_LOCAL env variable to pick up
    # any pdx files which may be available for the app
    #
    addSynopsysProdebugExtentions

    # now launch the debugger
    echo "launching prodebug"
    set prodebugPipe [open "| $prodebug $tmpFile" r]
    fconfigure $prodebugPipe -blocking 0

    # wait for process to start in ms
    after $debuggerStartWait
    file delete -force $tmpFile

    #
    # now connect to the process we just launched
    eval init_prodebug $port
}
#--------------------------------------------------------------------------
#
# Abstract:
#   check to see if the debugger we launched is still alive
#
# Args:
#   none
#
# Returns:
#   true if the debugger is still alive
#
proc snpsTclPro::debugger_alive {} {
    variable debuggerPipe
    variable debugger_initialized
    if { !$debuggerPipe } {
        return 0
    }

    # read any pending output
    while { ![eof $debuggerPipe] } {
        gets $debuggerPipe line
    }
    # if we got eof then the debugger was killed
    if { [eof $debuggerPipe] } {
        catch {close $debuggerPipe}
        set debuggerPipe 0
        set debugger_initialized 0
    }

    return $debuggerPipe
}

#--------------------------------------------------------------------------
#
# Abstract:
#   Setup a connection to a running debugger if we don't have one already.
#
# Args:
#   port   "initial port to try to connect to the debugger"
#   host   "Host the debugger is running on"
#
# Returns:
#   none
#
proc snpsTclPro::init_prodebug { {port ""} {host "localhost"} } {
    variable debugger_initialized
    if { $debugger_initialized } {
        return ""
    }

    #
    # source the prodebug.tcl file
    set tclProBin [get_tclpro_bin]
    set initFile [file join $tclProBin prodebug.tcl]
    if { ![file readable $initFile] } {
        error "Could not read prodebug initialization file $initFile"
    }
    if { [catch {uplevel \#0 source $initFile} errmsg] } {
        set sav_error_info $::errorInfo
        error "Sourcing prodebug initialization file $initFile generated the following error: $errmsg" $sav_error_info
    }

    #
    # connect to the debugger
    if { ![uplevel \#0 debugger_init $host $port] } {
        if { [string equal $host ""] } { set host localhost }
        if { [string equal $port ""] } { set port prodebug_default_port }
        error "debugger_init failed for prodebug on host $host port $port"
    }

    set debugger_initialized 1
    return ""
}
#--------------------------------------------------------------------------
#
#  Abstract:
#   Connect to an existing debugger or launch one and then source the
#   specified script so that it can be debugged.
#
#  Args:
#  {script "Tcl script to be sourced and instrumented for debugging"
#          script string}
#  {port "TCP/IP port to use to connect to the debugger" port
#        int {optional}}
#  {host "TCP/IP host where the debugger is running" host
#        string {optional}}
#
# Returns:
#   none
#
proc snpsTclPro::debug_script { args } {
    global _sh_rename_f
    set argVals(port) 2576
    set argVals(host) localhost
    parse_proc_arguments -args $args argVals
    set script $argVals(script)
    set port $argVals(port)
    set host $argVals(host)
    set _sh_rename_f 1

    if { [catch {init_prodebug $port $host}] } {
        run_prodebug $port
    }
    if { ! [string equal $script ""] } {
        uplevel #0 source $script
    }
    set _sh_rename_f 0
}
define_proc_attributes snpsTclPro::debug_script \
        -info \
        {Connect to an existing debugger or launch one and then source the
specified script so that it can be debugged.} \
        -define_args {
    {script "Tcl script to be sourced and instrumented for debugging"
    script string}
    {port "TCP/IP port to use to connect to the debugger" port
    int {optional}}
    {host "TCP/IP host where the debugger is running" host
    string {optional}}
}

#--------------------------------------------------------------------------
#
# Abstract:
#   add the -pcx and -use line to the procheck cmd in cmdVar
#   for the procheck extension specified, if it can be found
#   in the tool installation.
#
# Args:
#   cmdVar - variable name of variable containing the procheck cmd
#   name   - name of the procheck extenstion
#
# Returns:
#   true - if found
#
proc snpsTclPro::addSynopsysProcheckExtention { cmdVar name } {
    upvar $cmdVar cmd
    set found 0
    if { [info exists ::synopsys_root] } {
        if { [findAppTclDirnames root snps_tclDir appDir] } {
            set searchList {}
            lappend searchList [file join $root $appDir]
            lappend searchList [file join $root $snps_tclDir]
            set pcxNames [list ${name}]
            foreach dir $searchList {
                foreach pcxName $pcxNames {
                    set f [file join $dir ${pcxName}.pcx]
                    if { [file exists [file join $dir ${pcxName}.pcx]] } {
                        append cmd " -pcx $dir -use ${pcxName}1.0"
                        incr found
                        break;
                    }
                }
            }
        }

        if { ! $found } {
            echo "Warning: could not find $name procheck extensions"
            echo "         $name extension commands will not be checked."
        }
    }
    return $found
}

#--------------------------------------------------------------------------
#
# Abstract:
#   return the root of the tcllib dir and the directories under the root
#   for synopsys wide and application specific tcl info if they exist.
#
# Args:
#   rootDirVar     - returns the rootDir for Tcl extensions
#   snps_tclDirVar - returns the snps_tcl dir under the root for
#                    synopsys-wide Tcl extensions
#   appDirVar      - returns the dir under the root for application-specific
#                    Tcl extensions
# Returns:
#   1 - if either snps_tcl or appDir are found
#
proc snpsTclPro::findAppTclDirnames  { rootDirVar snps_tclDirVar appDirVar } {
    upvar $rootDirVar rootDir
    upvar $snps_tclDirVar snps_tclDir
    upvar $appDirVar appDir

    set rootDir     ""
    set snps_tclDir ""
    set appDir      ""
    set found 0

    if { [info exists ::synopsys_root]     &&
        [info exists ::sh_product_version] } {
        # synopsys-wide extensions are in snps_tcl dir
        set rootDir [file join  $::synopsys_root auxx tcllib]
        set dirNames [list snps_tcl${::sh_product_version} snps_tcl]
        foreach dirName $dirNames {
            if { [file isdirectory [file join $rootDir $dirName]] } {
                set snps_tclDir $dirName
                incr found
                break
            }
        }
        # application-specific extensions are in ::sh_tcllib_app_dirname
        if { [info exists ::sh_tcllib_app_dirname] } {
            set dirNames [list ${::sh_tcllib_app_dirname}${::sh_product_version} \
                    ${::sh_tcllib_app_dirname}]
            foreach dirName $dirNames {
                if { [file isdirectory [file join $rootDir $dirName]] } {
                    set appDir $dirName
                    incr found
                    break
                }
            }
        }
    }
    return $found
}

#--------------------------------------------------------------------------
#
# Abstract:
#   This proc set the TCLPRO_LOCAL env variable to point to synopsys
#   defined prodebug extensions (pdx files).  These files allow the
#   debugger to debug inside of our control constructs.
#
# Args:
#   none
#
# Returns:
#   void
#
proc snpsTclPro::addSynopsysProdebugExtentions { } {
    if { [findAppTclDirnames root snps_tclDir appDir] } {
        set dirs ""
        if { [string equal $snps_tclDir ""] } {
            set dirs $appDir
        } elseif { [string equal $appDir ""] } {
            set dirs $snps_tclDir
        } else {
            set dirs [format "\{%s,%s\}" $snps_tclDir $appDir]
        }
        set ::env(TCLPRO_LOCAL) [file join $root $dirs]
    }
    return
}

#--------------------------------------------------------------------------
#
#  ABSTRACT
#   Run snps_checker_exec with the synopsys extensions for this
#   application on the scripts specified.  If synopsys_root is not
#   defined, we'll try to find TclPro procheck in the old (pre-S)
#   location
#
# ARGS
#   {-nologo   "suppress copyright banner" "" boolean optional}
#   {-quiet    "prints minimal error information" "" boolean optional}
#   {-onepass  "perform a single pass without checking proc args" ""
#               boolean optional}
#   {-verbose  "prints summary information" "" boolean optional}
#   {-suppress "prevent given messageIDs from being printed" "messageID"
#               string optional}
#   {-use      "specify specific versions & packages to check"
#              "<package><version>" string optional}
#   {-pcx      "directory which contains checker (.pcx) files" pcxdir string
#               {optional hidden}}
#   {-W1       "print only error messages" "" boolean optional}
#   {-W2       "print only error and usage warnings" "" boolean optional}
#   {-W3       "print all errors and warnings" "" boolean optional}
#   {-Wall     "print all types of messages (same as W3)" "" boolean optional}
#   {filePattern  "file(s) to be checked" "filePattern" string}
#
#
# Returns:
#   none
#
proc snpsTclPro::check_script { args } {
    # just parse the args to get the checking
    parse_proc_arguments -args $args argVals

    if { [info exists ::synopsys_root] && [info exists ::sh_arch]} {
        set procheck [file join ${::synopsys_root} ${::sh_arch} \
                tcl bin snps_checker_exec]
    } else {
        set tclProBin [get_tclpro_bin]
        set procheck [file join $tclProBin procheck]
    }
    if { ![file executable $procheck] } {
        error "Could not find procheck executable $procheck"
    }

    if {[info exists ::env(synopsys_root)]} {
        set save_snps_root ${::env(synopsys_root)}
        set saved 1
    } else {
        set saved 0
    }
    set cmd "$procheck"
    set scDir [file join $::synopsys_root auxx tcllib snps_tcl snps_checker]
    append cmd " "
    append cmd [file join $scDir "snps_checker.tbc"]

    if { [addSynopsysProcheckExtention cmd "snps_tcl"] } {
        if { [info exists ::sh_tcllib_app_dirname] } {
            addSynopsysProcheckExtention cmd $::sh_tcllib_app_dirname
        }
    }

    # run through args and expand any glob patterns
    set newArgs ""
    foreach arg $args {
        set newArg $arg
        catch {set newArg [glob -- $arg]}
        set newArgs [concat $newArgs $newArg]
    }
    set ::env(synopsys_root) ${::synopsys_root}
    set result [catch {eval exec $cmd $newArgs} msg]
    if {$saved} {
        set ::env(synopsys_root) $save_snps_root
    } else {
        unset ::env(synopsys_root)
    }

    if {$result} {
        return -code error $msg
    }
    return $msg
}

define_proc_attributes snpsTclPro::check_script \
        -info \
        {Run Synopsys syntax checker with the Synopsys extensions for this
application on the scripts specified.} \
        -define_args {
    {-nologo   "suppress copyright banner" "" boolean optional}
    {-quiet    "prints minimal error information" "" boolean optional}
    {-onepass  "perform a single pass without checking proc args" ""
    boolean optional}
    {-verbose  "prints summary information" "" boolean optional}
    {-suppress "prevent given messageIDs from being printed" "messageID"
    string optional}
    {-use      "specify specific versions & packages to check"
    "<package><version>" string optional}
    {-pcx      "directory which contains checker (.pcx) files" pcxdir string
    {optional hidden}}
    {-W1       "print only error messages" "" boolean optional}
    {-W2       "print only error and usage warnings" "" boolean optional}
    {-W3       "print all errors and warnings" "" boolean optional}
    {-Wall     "print all types of messages (same as W3)" "" boolean optional}
    {filePattern  "file(s) to be checked" "filePattern" string}
}


#--------------------------------------------------------------------------
# import the commands into the root namespace
#--------------------------------------------------------------------------
namespace import snpsTclPro::check_script snpsTclPro::debug_script
