#This file contains the default commands for utf.
##
# \internal
#grid_cmd defaults.
# \endinternal
proc utf__reset_grid_cmd {args} {
    grid_cmd -queue DEFAULT_QUEUE -njobs 1 -local
    grid_cmd -queue Zebu -njobs 0 -local
    grid_cmd -queue ZebuIse -njobs 20 -local
    grid_cmd -queue ZebuSynthesis -njobs 7 -local
}
utf__reset_grid_cmd

#default BE commands
clocks -localize_clock_tree FPGA
fpga -inter_die_tdm f -inter_die_tdm_params {strategy=PDM_DIRECT}
timing_analysis -use_hdl_names f  -delay_min_zfilter_skew 40000 -advanced_async_set_reset_analysis f -pre_fpga CONSTANTS_BASE_DELAY_MODEL
#clock_config -share_clock_bus t
utf__evaluate_default_generated_commands

#eco default value
eco -reserve_qiwc 2048 -reserve_fwc 1152 -reserve_force 32 -reserve_monitor 0 -enable false

#default zebu coverage commands
coverage -auto_bin_max 64

# VFS default flag
synthesis -use_vfs false


#source zebu default command file if enabled
if { [info exists ::env(SNPS_ZEBU_ADDITIONAL_DEFAULT_COMMANDS)] } {
    set additionalCommands $::env(SNPS_ZEBU_ADDITIONAL_DEFAULT_COMMANDS)
    if [file exists $additionalCommands] {
        source $additionalCommands
    }
}

