# Common functions for ATE utillity
# ATE is a utillity that clone design as they compile. 
# For each commad the involve files the utillity store the file name in an associative map array and copy the file to the clone directory.
# When re-compiling the design, the map array is loaded. Each file name in the compilation is then swapped with its clone.

#Disable wrappers from cpp while ATE_common.tcl is ran
set ::env(SNPS_VCS_ATE_DISABLE_TCL_INTERNAL_) 0
if { [info exists ::env(SNPS_VCS_ATE_COLLECT)] || [info exists ::env(SNPS_VCS_ATE_BUILD)] } {
    puts "Sourcing ATE_common.tcl"
    # For Debugging - set this env variable and look in the file ATE_DEBUG.log that is created after compilation.
    if { [info exists ::env(ATE_DEBUG) ] } {
        set UTF_SYMBOLS_DB(ATE::debug) 1
    } else {
        set UTF_SYMBOLS_DB(ATE::debug) 0
    }
    if { [info exists ::env(SNPS_VCS_ATE_BUILD) ] } {
        set UTF_SYMBOLS_DB(ATE::ATE_flag) BUILD
    }

    if { [info exists ::env(SNPS_VCS_ATE_COLLECT) ] } {
        set UTF_SYMBOLS_DB(ATE::ATE_flag) COLLECT
    }

    namespace eval ATE {
        variable ATE_Map
        # Sets Exceptions as entries in the map hash table.
        set ATE_Map(lib_zTopBuild_common.tcl) ATE__exception
        set ATE_Map(post_zTopBuild_common.tcl) ATE__exception
        set ATE_Map(common.tcl) ATE__exception
        set ATE_Map(.ATE_map.tcl) ATE__exception
        set ATE_Map(UTF_Commands_Doxygen.txt) ATE__exception
        set ATE_Map(tclIndex) ATE__exception
        set ATE_Map(ate_com.sh) ATE__exception
        set ATE_Map(default_commands.utf) ATE__exception
    }

    ## \internal
    # Returns the file name of a given path.
    # \endinternal
    proc ATE::get_fname {path} {
        set path_length [string length $path]
        # J is the last occarance of "/" in $path
        set j [string last "/" $path $path_length]
        if { $j == 0 || $j == -1 } {
            return $path
        } else {
            return [string range $path [incr j 1] $path_length]
        }
    }

    ## \internal
    # Store files in an associative map array
    # \endinternal
    proc ATE::ATE_store {item} {
        if { $item == "" } { return }
        set fileName [ ATE::get_fname [ normalize $item ] ]
        # search Map for the file if existing - or an exception or already inserted to map file.
        if { ! [info exists ::ATE::ATE_Map($fileName) ] } {
            # If doesnt exists - append it and append the fullPath as well
            switch -glob -- $item {
                /* {
                    set ::ATE::ATE_Map($item) "ate_lib_tcl/$fileName"
                    if { $::UTF_SYMBOLS_DB(ATE::debug) == "1" } {
                        set ATE_Debug_fid [open ATE_DEBUG.log a+]
                        puts $ATE_Debug_fid "\[ATE-DEBUG\]: Storing $item in map.\n"
                        close $ATE_Debug_fid
                    }
                    set curDir $::env(PWD)
                    set curDir_length [string length $curDir]
                    set relPath [string range $item [expr $curDir_length+1] [string length $item]]
                    set relDir [string range $item 0 [expr $curDir_length-1]]
                    if { [string match $relDir $curDir] } { 
                        set ::ATE::ATE_Map($relPath) "ate_lib_tcl/$fileName"
                        if { $::UTF_SYMBOLS_DB(ATE::debug) == "1" } {
                            set ATE_Debug_fid [open ATE_DEBUG.log a+]
                            puts $ATE_Debug_fid "\[ATE-DEBUG\]: Storing $relPath in map.\n"
                            close $ATE_Debug_fid
                        }
                    }
                }
                default {
                    set itemFullPath $::env(PWD)/$item
                    set ::ATE::ATE_Map($item) "ate_lib_tcl/$fileName"
                    set ::ATE::ATE_Map($itemFullPath) "ate_lib_tcl/$fileName"
                    if { $::UTF_SYMBOLS_DB(ATE::debug) == "1" } {
                        set ATE_Debug_fid [open ATE_DEBUG.log a+]
                        puts $ATE_Debug_fid "\[ATE-DEBUG\]: Storing $item in map.\n"
                        puts $ATE_Debug_fid "\[ATE-DEBUG\]: Storing $itemFullPath in map.\n"
                        close $ATE_Debug_fid
                    }
                }
            }
        } 
    }
    ## \internal
    # Return physical path of input, and resolves symbolic links
    proc ATE::normalize { path } {
        if { [catch {set type [file type $path]} res ] } {
            set type "dont_exists"
        }
        switch -exact -- $type {
            link { return [file normalize [exec readlink -f $path]] }
            dont_exists -
            directory -
            file { return [file normalize $path] }
            default { error }
        }
    }

    ## \internal
    #Takes the associative array and dump it to .ATE.Map.tcl file
    # \endinternal
    proc ATE::ATE_dumpMap {args} {
        set mapFile $::UTF_SYMBOLS_DB(ATE::ATE_path)/.ATE_map.tcl
        set utfFileList $::UTF_SYMBOLS_DB(ATE::ATE_path)/ate_utf_filelist
        set curDir $::env(PWD)
        set ATE_Map_fid [ utf__ATE__open $mapFile a+ ]
        set ATE_UTF_list_fid [utf__ATE__open $utfFileList a+]
        puts $ATE_Map_fid "namespace eval ATE { variable ATE_Map } "
        puts $ATE_Map_fid "set ::ATE::ATE_Map(UTF__ATE_OLD_PWD) $curDir"
        puts $ATE_Map_fid "set ::ATE::ATE_Map(ATE_CLONE_PATH) \[file normalize \$::env(SNPS_VCS_ATE_BUILD) \]\n"
        puts $ATE_Map_fid "set UTF_SYMBOLS_DB(ATE::ATE_flag) BUILD"
        if {[info exists ::env(ATE_DEBUG) ]} {
            set ATE_debug 1
        } else {
            set ATE_debug 0
        }
        puts $ATE_Map_fid "set UTF_SYMBOLS_DB(ATE::debug) $ATE_debug"
        set cmd ""
        set keys [array names ::ATE::ATE_Map]
        foreach key $keys {
            set cmd "set ::ATE::ATE_Map"
            append cmd "($key) "
            set cloneName $::ATE::ATE_Map($key)
            if { $cloneName != "ATE__exception" } {
                append cmd "\$::ATE::ATE_Map(ATE_CLONE_PATH)/$cloneName\n"
            } else {
                append cmd "$cloneName\n"
            }
            puts $ATE_Map_fid $cmd
            # Copy the tcl files.
            if { ! [file exists $cloneName ] &&  $cloneName != "ATE__exception" } { 
                # Make sure we copy the real file and not just the link.
                set key_realPath [ normalize $key ]
                file copy -force $key_realPath "$::UTF_SYMBOLS_DB(ATE::ATE_path)/ate_lib_tcl"
                puts $ATE_UTF_list_fid "$key_realPath $cloneName"
            }
        }
        close $ATE_Map_fid
        close $ATE_UTF_list_fid
        if { $::UTF_SYMBOLS_DB(ATE::debug) == "1" } {
            set ATE_Debug_fid [open ATE_DEBUG.log a+]
            puts $ATE_Debug_fid "\[ATE-DEBUG\]: Dumping map to $mapFile\n"
            close $ATE_Debug_fid
        }
    }

    ## \internal
    # ate_mapping_assist - store and restore from ate mapping.
    # \endinternal
    proc ate_mapping_assist {name} {
        upvar $name map_item
        if { $::UTF_SYMBOLS_DB(ATE::ATE_flag) == "BUILD" } {
            # Build Mode - load Map and swap file name with clone name if exists
            switch -glob -- $map_item {
                /* {
                    if { [info exists ::ATE::ATE_Map($map_item)] } {
                        if { $::ATE::ATE_Map($map_item) != "ATE__exception" } {
                            set old_fileName $map_item
                            set map_item $::ATE::ATE_Map($map_item)
                        }
                    } else {
                        # check if relative path exists in map
                        set curDir $::env(PWD)
                        set curDir_length [string length $curDir]
                        set relPath [string range $map_item [expr $curDir_length+1] [string length $map_item]]
                        set relDir [string range $map_item 0 [expr $curDir_length-1]]
                        if { [string match $relDir $curDir] } {
                            if { [info exists ::ATE::ATE_Map($relPath)] } {
                                if { $::ATE::ATE_Map($relPath) != "ATE__exception" } {
                                    set old_fileName $map_item
                                    set map_item $::ATE::ATE_Map($relPath)
                                }
                            }
                        }
                    }
                    if { $::UTF_SYMBOLS_DB(ATE::debug) == "1" && [info exists old_fileName] } {
                        set ATE_Debug_fid [open ATE_DEBUG.log a+]
                        puts $ATE_Debug_fid "\[ATE-DEBUG\]: Swapped $old_fileName with $map_item \n"
                        close $ATE_Debug_fid
                    }
                }
                default {
                    if { [info exists ::ATE::ATE_Map($map_item)] } {
                        if { $::ATE::ATE_Map($map_item) != "ATE__exception" } {
                            set old_fileName $map_item
                            set map_item $::ATE::ATE_Map($map_item)
                            if { $::UTF_SYMBOLS_DB(ATE::debug) == "1" } {
                                set ATE_Debug_fid [open ATE_DEBUG.log a+]
                                puts $ATE_Debug_fid "\[ATE-DEBUG\]: Swapped $old_fileName with $map_item \n"
                                close $ATE_Debug_fid
                            }
                        }
                    }
                }
            }
        } elseif { $::UTF_SYMBOLS_DB(ATE::ATE_flag) == "COLLECT"} {
            if { $::UTF_SYMBOLS_DB(ATE::debug) == "1" } {
                # in ATE COLLECT mode - store file name
                set ATE_Debug_fid [open ATE_DEBUG.log a+]
                puts $ATE_Debug_fid "\[ATE-DEBUG\]: Verify file got file - $map_item (COLLECT mode)\n"
                close $ATE_Debug_fid
            }
            ATE::ATE_store $map_item
        }
    }

    ############
    # Wrappers #
    ############

    ## \internal
    # Wrapper for source cmd for ATE
    # \endinternal
    rename source utf__ATE__source
    proc source { _file } {
        global env
        if { [info exists ::env(SNPS_VCS_ATE_BUILD)] && [ info exists ::UTF__IN_UTF_PRE_EVAL ] } {
            # In build mode and in pre_eval - do nothing
        } else {
            ate_mapping_assist _file
            uplevel 1 utf__ATE__source $_file
        }
    }

    ## \internal
    # Wrapper for open cmd for ATE
    # \endinternal
    rename open utf__ATE__open
    proc open { _file args} {
        global env
        if { $args == "r" || $args == "r+" } { ate_mapping_assist _file }
        uplevel 1 utf__ATE__open $_file $args
    } 

    ## \internal
    # Wrapper for exec cmd for ATE
    # \endinternal
    rename exec utf__ATE__exec
    proc exec {args} {
        global env
        set _file [lindex $args 0]
        # In collect mode
        if {[info exists ::env(SNPS_VCS_ATE_COLLECT)]} {
            # Only if first arg of exec command is a file
            if {[file exists $_file]} {
                ate_mapping_assist _file
                set args [lreplace $args 0 0 $_file]
                uplevel 1 utf__ATE__exec $args
            } else {
                uplevel 1 utf__ATE__exec $args
            }
        } elseif {[info exists ::env(SNPS_VCS_ATE_BUILD)]} {
            # In build mode
            ate_mapping_assist _file
            set args [lreplace $args 0 0 $_file]
            uplevel 1 utf__ATE__exec $args
        }
    }


    # end ATE if statement
}

###
# The following code regarding ATE utillity
#
# check ATE state
if { [ info exists ::env(SNPS_VCS_ATE_COLLECT) ] &&  ! [info exists ::env(SNPS_VCS_ATE_BUILD) ] } {
    # In COLLECT mode
    set ATE_dir_tmp [string trim $::env(SNPS_VCS_ATE_COLLECT) " "]
    switch -glob -- $ATE_dir_tmp {
        /*        { set ATE_path $ATE_dir_tmp }
        default   { set ATE_path $::env(PWD)/$ATE_dir_tmp }
    }
    if { $ATE_dir_tmp == "" } {
        append errMsg "\[ATE-Error\]: ATE Path is empty !"
        error $errMsg
    }
    if {[info commands writeConfig] == "writeConfig" && [info exists UTF__IN_UTF_PRE_EVAL]} {
        writeConfig "set UTF_SYMBOLS_DB(ATE::ATE_path) $ATE_path \n"
        writeConfig "set UTF_SYMBOLS_DB(ATE::ATE_flag) COLLECT \n "
    }
    set UTF_SYMBOLS_DB(ATE::ATE_path) $ATE_path
    set UTF_SYMBOLS_DB(ATE::ATE_flag) COLLECT

    # Create the clone Directory
    file mkdir $ATE_path/ate_lib_tcl
}

if { [info exists ::env(SNPS_VCS_ATE_BUILD) ] } {
    # In BUILD mode
    set ATE_dir_tmp [string trim $::env(SNPS_VCS_ATE_BUILD) " "]
    switch -glob -- $ATE_dir_tmp {
        /*       { set ATE_path $ATE_dir_tmp }
        default  { set ATE_path $::env(PWD)/$ATE_dir_tmp }
    }

    if {[info commands writeConfig] == "writeConfig" && [info exists UTF__IN_UTF_PRE_EVAL]} {
        writeConfig "set UTF_SYMBOLS_DB(ATE::ATE_path) $ATE_path \n"
        writeConfig "set UTF_SYMBOLS_DB(ATE::ATE_flag) BUILD \n"
    }
    set UTF_SYMBOLS_DB(ATE::ATE_path) $ATE_path
    set UTF_SYMBOLS_DB(ATE::ATE_flag) BUILD
    # If both modes are decleared - assume BUILD mode.
    if { [info exists ::env(SNPS_VCS_ATE_COLLECT)] } {
        puts "\[ATE_Warning\]: Both ATE_COLLECT and ATE_BUILD are decleared"
        puts "\[ATE-Warning\]: Assuming ATE_BUILD..."
    }
    # load map file
    global errorInfo
    set mapName $ATE_path/.ATE_map.tcl
    if { [ file exists $mapName ] } {
        if [catch {set fid [ utf__ATE__open $mapName r] } ] {
            puts "\[ATE-Error\]:Cannot open $mapName for reading"
            error $errorInfo
        }
        if {[info commands writeConfig] == "writeConfig" && [info exists UTF__IN_UTF_PRE_EVAL]} {
            writeConfig "source $mapName \n"
        }
        source $mapName
    } elseif { [info exists UTF_SYMBOLS_DB(ATE::IS_UTF_FLOW)] } {
        append errMsg "\[ATE-Error\]:Cannot open $mapName - file doesnt exists "
        error $errMsg
    }
}
#End of disabling
set ::env(SNPS_VCS_ATE_DISABLE_TCL_INTERNAL_) 1

#
# End - ATE utillity
###
