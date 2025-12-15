## \file
#zMem translation script file.

source "$UTF_PATH/common.tcl"

set UTF_SYMBOLS_DB(MANAGE_DUAL_PORT_BRAM_ACCESS) 0

## \ingroup memory_preferences
proc memory_preferences {args} {
    set errMsg "\n"
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg "\n" [parseRC $rc] "\n"
        get_proc_documentation_from_doxygen memory_preferences
        error $errMsg
    }

    global UTF_SYMBOLS_DB

    set curDir [pwd]

    set cmd ""
    set use_scan_path 0
    set use_zmem_clock_frequency 0
    set use_advanced_command 0
    set use_manage_dual_port_bram_access 0 
    set use_max_uram_blocks 0
    set use_bram_to_uram_threshold 0

    # Note: Many of the memory_preferences arguments that are skipped here are handled in lib_zCui.tcl
    #       using legacy .zpf file dumping. They should also be moved here in future.

    set argc [llength $args]
    if {$argc < 1} {
        exit_usage 3
    }
    set i 0
    while {$i < $argc} {
        set arg [lindex $args $i]
        switch -exact -- $arg {
            -help -
            -h {
                exit_usage 0
            }
            -advanced_command_file  {
                set cmd "source "
                set cmdVal [lindex $args [incr i]]
                set cmdVal [process_file_or_directory_name $curDir $cmdVal]
                #now we need to check if the file exist:
                verify_file_name cmdVal
                append cmd "{$cmdVal}"
                writeConfig "$cmd\n"
            }
            -advanced_command {
                set adv_cmd [utf__process__string "advanced_command" use_advanced_command i args errMsg ValueOnly]
                writeConfig "$adv_cmd\n"
            }
            -zmem_clock_frequency {
                set zmem_clock_frequency_val [utf__process__enum "zmem_clock_frequency" {auto 25 50 100 200} use_zmem_clock_frequency i args errMsg ValueOnly]
                if {$zmem_clock_frequency_val != "auto"} {
                    set zmem_clock_frequency_val "clk_$zmem_clock_frequency_val"
                }
                writeConfig "set_max_sys_freq $zmem_clock_frequency_val\n"
            }
            -manage_dual_port_bram_access {
                set val [utf__process__bool "manage_dual_port_bram_access" use_manage_dual_port_bram_access i args errMsg ValueOnly]
                if {$val == "t"} {
                    set UTF_SYMBOLS_DB(MANAGE_DUAL_PORT_BRAM_ACCESS) 1
                } else {
                    set UTF_SYMBOLS_DB(MANAGE_DUAL_PORT_BRAM_ACCESS) 0
                }
            } 
            -max_uram_blocks {
                set max_uram_blocks_val [utf__process__none_neg_int_or_other_value "max_uram_blocks" use_max_uram_blocks i args errMsg "default" ValueOnly]
                if {$max_uram_blocks_val == "default"} {
                    set max_uram_blocks_val 100
                }
                writeConfig "automatic_selection -uram -max_blocs $max_uram_blocks_val\n"
            }
            -bram_to_uram_threshold {
                set bram_to_uram_threshold_val [utf__process__none_neg_int_or_other_value "bram_to_uram_threshold" use_bram_to_uram_threshold i args errMsg "default" ValueOnly]
                if {$bram_to_uram_threshold_val == "default"} {
                    set bram_to_uram_threshold_val 25
                }
                writeConfig "automatic_selection -bram_to_uram $bram_to_uram_threshold_val\n"
            }
            -scan_path -
            -max_bram_blocks -
            -max_lutram_blocks -
            -max_ramlut_blocks -
            -lutram_to_bram_threshold  -
            -ramlut_to_bram_threshold  {
                #skip value:
                incr i
            }
            default {
                # unrecognized option
                append errMsg "\"$arg\" "
                exit_usage 16
            }
        }
        incr i
    }
}

