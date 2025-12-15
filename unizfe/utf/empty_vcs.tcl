## \file
#VCS empty procedures file. The procedures are implemented in VCS itself.

# SYNOPSYS CONFIDENTIAL -- This is an unpublished, proprietary work
# of Synopsys, Inc., and is fully protected under copyright and trade
# secret laws. You may not view, use, disclose, copy, or distribute
# this file or any information contained herein except pursuant to a
# valid written license from Synopsys.

## file  This file defines empty stubs for the TCL commands supported by Vcs
# in UC flow.

##Obsolete. implementasflops command is obsolete: please use memories -flops -module #modules -instance #instances
proc implementasflops { args } {
    error "\nimplementasflops command is obsolete: please use memories -flops -module #modules -instance #instances \n"
}
##Obsolete. implementasmemory command is obsolete: please use memories -zmem -module #modules -instance #instances
proc implementasmemory { args } {
    error "\nimplementasmemory command is obsolete: please use memories -zmem -module #modules -instance #instances \n"
}
##Obsolete. inline_readmem command is obsolete: please use memories -flops -inline_readmem \[-exclude #instances\] -module #modules -instance #instances
proc inline_readmem { args } {
    error "\ninline_readmem command is obsolete: please use memories -flops -inline_readmem \[-exclude #instances\] -module #modules -instance #instances \n"
}
##Obsolete. zmem -input_scripts \<zmem tcl script list\> is obsolete: please use: memories -zmem_scripts \<zmem tcl script list\> instead
proc zmem { args } {
    error "UTF command \n\tzmem -input_scripts <zmem tcl script list>\n is not supported anymore. Please use:\n\tmemories -zmem_scripts <zmem tcl script list>\n in your UTF file.\n"
}
##Obsolete. memorytype command is obsolete: please use memories -zmem -instance #instances \[-type LUT|BRAM|ZRM|READ_AFTER_WRITE|READ_BEFORE_WRITE|NO_READ_ON_WRITE|OPTIMIZE_CAPACITY|OPTIMIZE_PERFORMANCE|WORD_LENGTH|AUTO\]
proc memorytype { args } {
    error "\memorytype command is obsolete: please use memories -zmem -instance #instances \[-type LUT|BRAM|ZRM|READ_AFTER_WRITE|READ_BEFORE_WRITE|NO_READ_ON_WRITE|OPTIMIZE_CAPACITY|OPTIMIZE_PERFORMANCE|WORD_LENGTH|AUTO\] \n"
}
##Obsolete. makesyncwrites command is obsolete: please use memories -zmem -instance #instances [-make_sync_writes_specific FALSE|DRIVER|DRIVER_NEGEDGE|COMPOSITE|COMPOSITE_NEGEDGE|DUAL\]
proc makesyncwrites { args } {
    error "\makesyncwrites command is obsolete: please use memories -zmem -instance #instances [-make_sync_writes_specific FALSE|DRIVER|DRIVER_NEGEDGE|COMPOSITE|COMPOSITE_NEGEDGE|DUAL\] \n"
}
##Obsolete. cellsize command is obsolete: please use optimization -cell_size \<int\> -instance {list of target href}
proc cellsize { args } {
    error "\ncellsize command is obsolete: please use optimization -cell_size <int> -instance {list of target href}\n"
}
##Obsolete. plyencmuxthreshold command is obsolete: please use optimization -enc_mux_threshold \<int\> -instance {list of target href}  \[-regex\]
proc plyencmuxthreshold { args } {
    error "\nplyencmuxthreshold command is obsolete: please use optimization -enc_mux_threshold <int> -instance {list of target href}  \[-regex\]\n"
}
##Obsolete. expanddspmulthreshold command is obsolete: please use optimization -expand_dsp_mult_threshold \<int\> -instance {list of target href}  \[-regex\]
proc expanddspmulthreshold { args } {
    error "\nexpanddspmulthreshold command is obsolete: please use optimization -expand_dsp_mult_threshold <int> -instance {list of target href}  \[-regex\]\n"
}
##Obsolete. dropdeadlogic command is obsolete: please use optimization -drop_dead_logic \<bool\> -instance {list of target href}  \[-regex]
proc dropdeadlogic { args } {
    error "\ndropdeadlogic command is obsolete: please use optimization -drop_dead_logic <bool> -instance {list of target href}  \[-regex]\n"
}
##Obsolete. setUserHcsrcFile command is obsolete: please use synthesis -advanced_command_file \<file\>
proc setUserHcsrcFile {str} {
    error "\nsetUserHcsrcFile command is obsolete: please use synthesis -advanced_command_file <file>\n"
}
