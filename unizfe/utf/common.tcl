## \file
#Common functions and documentation.

#Common Documentation:


#Command: blackbox

## \defgroup blackbox blackbox
#
# \verbatim 
#     blackbox <ALGO> <MODULE> [-fnmatch] [-new_module <string>] 
#              [-object_not_found [fatal|warning]] [-out [log|report]] [-port <list>]
#              [-reg_init [0|1]] [-select [is_terminal]] [-value [0|1|NONE|REG|Z]] [-verbose]
# \endverbatim
#
#   COMMAND DESCRIPTION: 
#
#    Specifies the behavior of blackboxes in the design.
#
# MANDATORY ARGUMENTS:
#
# \arg <tt>\<ALGO\></tt>
#    Specifies the processing to apply on a blackbox module. 
#    <br/>Details about allowed values: 
#      <br/><tt>define</tt>: Specifies a module as a known blackbox. 
#      <br/><tt>disconnect</tt>: Disconnects the ports of the blackbox.
#      You may use a per-port command with the '<tt>-port</tt>' option. In case the
#      '<tt>-value</tt>' option is specified, outputs or inouts will be driven by the 
#      given value. Otherwise the wire will be left dangling. 
#      <br/><tt>drive</tt>: Specifies a value that will drive the outputs/inouts of the blackbox.
#      You may assign different values to different ports with the
#      '<tt>-port</tt>' option. 
#      <br/><tt>ignore</tt>: Discards a module from future processings specified by the following commands. 
#      <br/><tt>remove</tt>: \[Will be DEPRECATED\] Deletes all instantiations of the blackbox 
#      module given in an argument. Please use '<tt>blackbox drive bbox -value none</tt>' 
#      instead '<tt>blackbox remove</tt>' command. 
#      <br/><tt>replace</tt>: Replaces all instantiations of a blackbox module with those of  
#      another module specified with the '<tt>-new_module</tt>' option. 
#      The original module and its replacement module should have the same 
#      interface.
#      <br/><tt>fatal</tt>: Reports fatal error if unexpected blackboxes are found.
#    On the next release <tt>-algo <ALGO></tt> may replace <tt><ALGO></tt>
#
# \arg <tt>\<MODULE\></tt>
#    Blackbox module name. To search a blackbox module into a specific EDIF library, use the following syntax: 
#    \<edif_library_name\>\@\<blackbox_module_name\>. Both edif_library_name and 
#    blackbox_module_name can contain wildcards. 
#    Type: <tt>\<MODULE\></tt> is a string. <br/>
#    On the next release <tt>-module \<MODULE\></tt> may replace <tt>\<MODULE\></tt>   
#    <br/><tt>unexpected</tt>: Use 'unexpected' as module name with blackbox fatal command to report fatal error if unexpected blackboxes are found
#
#
# OPTIONAL ARGUMENTS:
#
# \arg <tt>-fnmatch</tt>
#    Indicates that object pathnames can contains wildcards. This option 
#    applies to both module name and port names.
#
# \arg <tt>-new_module \<string\></tt>
#    Specifies one module to replace blackbox. Wildcards are not 
#    allowed for this option. The module name can be specified with the 
#    following format 'Library@Module'. Ex: replace -new_module=<name> 
#
# \arg <tt>-object_not_found \[fatal|warning\]</tt>
#    Specifies the error policy when objects cannot be found. 
#    <br/>Available policies: 
#      <br/><tt>fatal</tt>: Default value. A fatal error is displayed. 
#      <br/><tt>warning</tt>: A warning is displayed instead of an error. 
#    <br/>Default value: fatal.
#
# \arg <tt>-out \[log|report\]</tt>
#    Speficies the log output (logfile / file / report). 
#    Available values are 'log' or 'report'.
#
# \arg <tt>-port \<list\></tt>
#    Specifies a list of ports or port vectors upon which to apply the command. If 
#    not specified, the command is applied to all output and inouts ports. The 
#    fnmatch option can be also used to match port names. 
#
# \arg <tt>-reg_init \[0|1\]</tt>
#    Specifies the register initial value \[0|1\]. 
#    <br/>Default value is O (only needed when <tt>-value REG</tt>).
#    <br/>Ex: <tt>drive -value REG -reg_init 1</tt>. 
#    <br/>Available values are '0' or '1'.
#
# \arg <tt>-select \[is_terminal\]</tt>
#    Selects the objects to be processed according to some criteria (valid value is 'is_terminal'). 
#    <br/>Available value: 
#      <br/><tt>is_terminal</tt>: Selects the module having all its instantiation ports
#      unconnected.
#
# \arg <tt>-value \<VALUE\></tt> Specifies the driver value \[0|1|NONE|REG|Z\]. This option is meaningful only for drive,
#    disconnect or remove commands. Ex: drive -value 1. 
#    <br/>Available values: 
#      <br/><tt>0</tt>: A constant 0 will be inserted as a driver. 
#      <br/><tt>1</tt>: A constant 1 will be inserted as a driver. 
#      <br/><tt>NONE</tt>: No driver is inserted. This is mostly useful for the 'blackbox drive' 
#      command. 
#      <br/><tt>REG</tt>: A register writable at runtime will be inserted as a driver. 
#      <br/><tt>Z</tt>: A disabled tristate signal will be inserted as a driver. This 
#      signal can be controlled at runtime (enable and value are writable). 
#
# \arg <tt>-verbose</tt>
#    Verbosity level. 
#
#\verbatim
#   COMMAND USAGE EXAMPLES:
#   -----------------------
#
#    - Example 1: 
#      - blackbox disconnect BB18 -port {PV_OUT[0:12]} -value Z 
#        Disconnects a subset of an array of ports in blackbox module BB18 and 
#        drives them with a disabled high impedance signal.
#
#    - Example 2: 
#      - blackbox disconnect bbox -port io -value Z -reg_init 1 
#        Disconnects the 'io' port of all instantiations of the blackbox module and 
#        drives the wires with high-impedance signal. This signal can be controlled 
#        from zSelectProbes in the blackbox hierarchy. 
#        <top>.<pathtobackbox>.io.zBB_enable and 
#        <top>.<pathtobackbox>.io.zBB_value 
#
#    - Example 3: 
#      - blackbox drive bbox -value REG -reg_init 1 
#        Drives all the outputs and inouts of the blackbox module with registers initializied to 1. 
#        Their names can be found in the zSelectProbes hierarchy of the blackbox. 
#
#    - Example 4: 
#      - blackbox drive work@BB30 -port {P*\[1[0-9]\]} -value REG -reg_init 1 -fnmatch 
#        Drives ports matching wildcards in blackbox module BB30 from the  
#        EDIF library 'work' with a register value. Register initial value will 
#        be 1.
#    - Example 5: 
#      - blackbox fatal unexpected 
#        Report fatal error if unexpected blackboxes are encountered in the design  
# \endverbatim


#Command: converged_flow

## \defgroup converged_flow converged_flow
# \Command is no longer supported - please specify a Taurus architecture file to enable the flow.

#Command: set_app_var

## \defgroup set_app_var set_app_var
# \arg <tt> name \<string\></tt> #name of variable in optionsDB
# \arg <tt> value \<string\></tt>#value of a variable in optionsDB
# \arg <tt> -lock hard|soft\<enum\></tt>#lock type over name
 

#Command: set_sram_trace

## \defgroup set_sram_trace set_sram_trace
# set_sram_trace options
# \arg <tt> -clock driverClk|compositeClk|\<clock rtlname\></tt> Specify the clock type.
# \note \c The command should be used only in Taurus flow, otherwise ignored.


#Command: clocks

## \defgroup clocks clocks
# Clock handling options 
# \arg <tt> -skew_offset NONE | ALL </tt> enable global skew offset
# \arg <tt> -skew_offset_synchronous \<bool\> </tt> sync/async skew offset
# \arg <tt> -skew_offset_delay_in_ns \<int\> </tt> async skew offset delay, but not currently in ns. zCui uses 24ns steps.
# \arg <tt> -localize_clock_tree NONE | FPGA | ZCORE </tt> Localize clock tree
# \arg <tt> -glitches NOFILTER | FILTER | DELAY_ENABLES \[-detect_clock_delay\] </tt> Filter glitches
# \note \c -detect_clock_delay is only valid with with <tt> -glitches DELAY_ENABLES</tt>
# \arg <tt> -direct_routing \<bool\> </tt> Direct routing
# \arg <tt> -add_internal_clk \#clock_signal </tt> Specify internal clock path
# \arg <tt> -add_internal_data \#data_signal </tt> Specify internal data path
# \arg <tt> -clear_internal_clk_data \<bool\></tt> Clears all paths previously declared using "-add_internal_clk"  and "-add_internal_data" options
# \arg <tt> -advanced_command_file \#filename </tt> Specify advanced clock handling commands


#Command: keep_rtl_read

## \defgroup keep_rtl_read keep_rtl_read
# Enable read access.


#Command: keep_rtl_write

## \defgroup keep_rtl_write keep_rtl_write
# Enable write access.


#Command: optimization

## \defgroup optimization optimization
# \arg \c -aggressive|-maxopt|-max_opt \[\c -module \<module list>\]\[\c -instance \<instance list\>\] Aggressive optimization 
#           if \c -module or \c -instance are present the optimization directive is per the instance/module list 
#                   (regex patterns can be used e.g. all modules which begin with 'a' \c -module {a.*}
#           if \c -module or \c -instance are not present this is a global directive (legacy zFast:zview)
# \arg \c -normal|-keep_registers \[-module \<module list>\]\[\c -instance \<instance list\>\] Medium optimization (legacy zFast:zview)
#           if \c -module or \c -instance are present the optimization directive is per the instance/module list
#           if \c -module or \c -instance are not present this is a global directive (legacy zFast:zview)
#                   (regex patterns can be used e.g. all modules which begin with 'a' \c -module {a.*}
# \arg \c -no|-noopt|-no_opt No optimization (legacy zFast:zview)
#           if \c -module or \c -instance are present the optimization directive is per the instance/module list
#           if \c -module or \c -instance are not present this is a global directive (legacy zFast:zview)
#                   (regex patterns can be used e.g. all modules which begin with 'a' \c -module {a.*}
# \arg \c -pass_opt_levels \<bool\> Specify whether WLS (Word Level Synthesis) should use the optimization levels specified by -aggressive, -normal, -no_opt, etc.
#                   Default is true.
# \arg <tt> -dsp_mult_threshold \<int\> </tt> Synthesize DSP for mults when total bits of args are greater than nb (legacy zFast:DSPMulThreshold)
# \arg <tt> -dsp_limit \<int\> </tt>  Limit the maximum number of DSPs in any module (legacy Compile:DSPLimit).
#                   Acceptable values are >= 0.  When set to 0, this gives the default, which is no limit.
#                   Note that this is not exactly a limit for the modules.
#                   Rather, this is the maximum number of DSPs in any module, but after all of the inlining has happened into the modules.
#                   If you have used "optimization -top_down_roots <module_list>", it is a bit different.
#                   Call each module in the \<module_list\> a root module.
#                   Each root module is synthesized together with a sub-hierarchy below it.
#                   The DSP limit, in this case, is the limit on the number of DSPs in each root module together with that root module's own sub-hierarchy.
# \arg \c -remove_unconnected_blackboxes \<bool\> Specify removal of unconnected blackboxes
# \arg \c -latch_clocks \<bool\> Enable clock analysis on mem instances and latches.
# \arg \c -boundary_opt \<bool\>  Deprecated. Boundary optimization: performs ports merging for ports with same/opposite phase and cross-modules constant propagation. WLS flow option. Currently default false.
#            Cannot be combined with the newer -qor_opt_enable or -qor_opt_disable options.
# \arg <tt> -number_of_threads \<int\></tt> Specify number of threads for WLS (Word Level Synthesis).  Default is 16.
# \arg \c -qor_opt_enable \<list of sub-options\> The sub-options are INLINE, BOUNDARY, THREADED_GLOBAL, and ALL. These enable the specified WLS (Word Level Synthesis) global optimizations.
#                   Default is currently for the global optimizations to be off.
# \arg \c -qor_opt_disable \<list of sub-options\> The sub-options are INLINE, BOUNDARY, THREADED_GLOBAL, and ALL. These disable the specified WLS (Word Level Synthesis) global optimizations.
#                   Default is currently for the global optimizations to be off.
# \arg \c -inline \<module_list\> Performs module inlining for a list of modules
#                   (this can get also pattern: * matches everything, ? matches any single character, \[seq\] matches any character in seq, \[!seq\] matches any character not in seq>\]
# \arg <tt> -auto_inline_limit \<limit\> </tt> auto inline all modules with cost \<= limit (Legacy zFast:Compile:AutoInseparableLimit)
# \arg <tt> -auto_inline_port_size_threshold \<Threshold\> </tt> auto inline all modules with total port size \>= Threshold (Legacy zFast:Compile:AutoInseparablePortSizeThreshold)
# \arg \c -auto_inline_cost_refine \<bool\> auto inling optimization in calculating inlining cost. 
# \arg \c -auto_inline_params \<seq_modules\>=\<bool\>. Enable/disable auto inling parameters. seq_modules enables inlining of sequential blocks. Default value is false.  
# \note Avoid counting simple assignments (buffers) towards inlining cost. 
# \arg \c -cell_size \<int\> \c -instance|-module \<list\> Specifies the maximum cell size that PLAyer will create.
# \arg \c  -lut_costs \<list\> \[\c -module \<module list>\]\[\c -instance \<instance list\>\]  Specifies the relative costs of the different sized LUTs.
#           This is a list of non-negative LUT costs giving the relative costs for LUT2 up through LUT6.
#           if \c -module or \c -instance are present the optimization directive is per the instance/module list 
#           if \c -module or \c -instance are not present this is a global directive.  (legacy Compile:PLY:LUTcost)
#       <br/> For example, with the following UTF commands
#       <br/> optimization -lut_costs {10 10 10 50 100}
#       <br/> optimization -lut_costs {10 12 15 20 30}  -module {my_hw_top}
#       <br/> optimization -lut_costs {10 10 12 15 20}  -module {dut}
#       <br/> The list {10 10 10 50 100} will be the global default, while the list {10 12 15 20 30} will be used for module my_hw_top, and the list {10 10 12 15 20} will be used for module dut.
# \arg \c  -enhanced_loop_xform \<bool\> \[\c -module \<module list>\]  Specifies whether or not to use WLS's enhanced loop transformation.
#           Default is true.  Specify false to turn off this transformation.
#           If \c -module is present the optimization directive is per the module list. 
#           If \c -module is not present this is a global directive.
# \arg \c -enc_mux_threshold \<int\> \c -instance \<list\> [-regex] Controls technology mapping of encoded muxes in terms of the min. 
#                   number of selector pins in an encoded mux (e.g. a vector indexing operation or a case statement) required
#                   for the mux to be mapped as FPGA fabric mux vs dissolved into LUTs. This is intended to be used by CAEs during bringup rather than the end user.
# \arg \c -expand_dsp_mult_threshold \<int\> \c -instance \<list\> [-regex] Specifies the max size of multiplier ops that do not use DSP
# \arg \c -drop_dead_logic \<int\> \c -instance \<list\> [-regex] 
#           Eliminate stateful logic that doesn't contribute to functionality of a module (at the expense of losing visibility on removed logic). True when using full optimization
# \arg \c -share_level \<0|2\> \c -module \<list\> [-regex]  (legacy zFast: Compile:ShareLevel:PerModule=(modulename 0|2))
# \arg \c -inline_disable \<module_list\> disable inline on list of modules
# \note              (this can get also pattern: * matches everything, ? matches any single character, \[seq\] matches any character in seq, \[!seq\] matches any character not in seq>\]
# \arg \c -never_inline \<module_list\> set list of modules to be never inlined
# \note              (this can get also pattern: * matches everything, ? matches any single character, \[seq\] matches any character in seq, \[!seq\] matches any character not in seq>\]
# \arg \c -never_inline_disable \<module_list\> disable never inline on list of modules
# \note              (this can get also pattern: * matches everything, ? matches any single character, \[seq\] matches any character in seq, \[!seq\] matches any character not in seq>\]
# \arg \c -top_down_roots \<module_list\> List of modules as top for limited top-down approach (Legacy Compile:TopDownRoots)
# \arg \c -celldefine \<bool\> treate module in `celldefine block as UDP for cost computation when auto inlining. 
# \note \c -celldefine option should only be used with \c -auto_inline_limit or \c -auto_inline_port_size_threshold. Default value is t.
# \arg <tt> -area_effort \<DEFAULT|LOW|MEDIUM|HIGH\> </tt>
# \arg \c -tree \<module\>. This specifies as that this module and all below will be optimized and mapped together.
# \note \c For Synplify Mapping, optimizations work better when the complete module tree is optimized together.
# \arg <tt> -techmapping \<REGULAR|TDS\></tt>. This option is used to specity Timing Driven Synthesis using Synplify Mapping Technology.
#      <br/> For example:
#      <br/> optimization -tree {critical_module} -techmapping {TDS}
#      <br/> This will run technology mapping using Synplify Timing Driven Synthesis on critical_module and the tree below.
# \note \c -techmapping should only be used with \c -tree. Default value is REGULAR.
# \arg \c -techmapping_constraints_file \<constraints for this module\>
# \note \c -techmapping_constraints_file should only be used with \c -techmapping {TDS}. This should contain
#          FDC constraints for this module tree.
# \arg \c -techmapping_advanced_command_file \<additional option to be passed to synplify\>
# \note \c -techmapping_advanced_command_file should only be used with \c -techmapping {TDS}. This should contain
#          additional options for Synplify Timing Driven Synthesis.


#Command: power_profile

## \defgroup power_profile power_profile
# Enable power profile and debug dumping. The debug dumping signals can be specified by $dumpvars calls in design, and the power profiled signals are specified by power weighted profile, and all these power profiled signals are also debug signals.
# <br/>power_profile -weight_profile \<file\> [-optimize CAPACITY|BALANCED|PERFORMANCE]
# \n \param args
# \arg <tt> -weight_profile \<file\> </tt> Specify the power weight file generated by Spyglass to enable power profile and debug dumping. All the signals used by power profile are also debug dump signals.
# \arg <tt> -optimize CAPACITY | BALANCED | PERFORMANCE </tt> Specify the optimization strategy for debug dump.
#    <br/>CAPACITY:    allocate the largest number of debug resources.
#    <br/>BALANCED:    allocate the resource to balanced performance and capacity (default).
#    <br/>PERFORMANCE: allocate the resource for best performance.
# \arg <tt> -smash_hierarchy NONE | CRITNET | MEMORY | BOTH </tt> Specify to smash the instrumented memory or critical net instance hierarchy.
#    <br/>NONE:    do not smash any instrumented power profile instances (default).
#    <br/>CRITNET: smash all the instrumented critical net power profile instances.
#    <br/>MEMORY:  smash all the instrumented memory power profile instances.
#    <br/>BOTH:    smash both critical net and memory power profile instances.
# \arg <tt> -missing_bucket_signal_threshold \<int\> </tt> Specify the tolerance threshold for missing bucket signals. Default is 0.
# \arg <tt> -missing_critical_net_threshold \<int\> </tt> Specify the tolerance threshold for missing critical nets. Default is 0.
## \internal
# \arg <tt> -udp_width 32 | 16 </tt> Specify the UDP bit width. Default is 16 which means each UDP bit width is 16k bits.
# \arg <tt> -udp_num \<int\> </tt> Specify the UDP number of the UIP. Default is 16.
# \endinternal
#
# Examples:
# \arg <tt>power_profile -weight_profile {./bucket.txt} -optimize CAPACITY </tt>


#Command: set_global_false_path

## \defgroup set_global_false_path set_global_false_path
#  Specifies global false path constraints to a given node
#
# \verbatim
#Usage:
#  set_global_false_path [-match=<string>]
# \endverbatim
#
#This command is used to specify global false path constraints on each port and wire names
#that match a given pattern.
#
#This command supports Unix wildcards. The '-match' option is used to specify a match pattern.
#
# \arg <tt>-match=\<string\></tt> Matching pattern using the form Ins_pattern/Port_pattern
# \arg <tt>-case_sens=\<bool\></tt> Matching pattern is case sensitive
# \arg <tt>-verbose=\<bool\></tt> Displays the name of false paths found


#Command: set_power_estimation

## \defgroup set_power_estimation set_power_estimation
#
# \verbatim
#   set_power_estimation [-fnmatch] [-object_not_found [fatal|warning]] [-rtlname_file <filename>] 
#           [-type [dynamic|fwc]] [-wire_file <filename>]
# \endverbatim
#
#   COMMAND DESCRIPTION: 
#
#    Configures the behavior of the Power Estimation feature. 
#
#
#   OPTIONAL ARGUMENTS:
#
# \arg <tt>-fnmatch</tt>
#    Indicates that object pathnames can contain wildcards. 
#
# \arg <tt>-object_not_found \[fatal|warning\]</tt>
#    Specifies the error policy when objects cannot be found.
#
#    - Available policies: 
#      <br/><tt>fatal</tt>: Default value. A fatal error is displayed. 
#      <br/><tt>warning</tt>: A warning is displayed instead of an error. 
#
# \arg <tt>-rtlname_file \<filename\></tt>
#    Specifies the file containing the names of wires used for Power Estimation (one bit per line).
#
# \arg <tt>-type \[dynamic|fwc\]</tt>
#    Specifies the capture mechanism used by Power Estimation. If not specified, fast- waveform-capture will be preferred.
#
#    - Details about allowed values: 
#      <br/><tt>dynamic</tt>: Power Estimation will be performed via dynamic-probes. 
#      <br/><tt>fwc</tt>: Power Estimation will be done through fast waveform captures. 
#
# \arg <tt>-wire_file \<filename\></tt>
#    Specifies the file containing the EDIF names of wires used for Power Estimation (one bit per line).
#
# \verbatim
#   COMMAND USAGE EXAMPLES:
#   -----------------------
#
#    - Example 1: 
#
#      - set_power_estimation -type fwc -rtlname_file ../../src/power_est.txt
#        Power estimation will be performed via the signals found 
#        in file ../../src/power_est.txt
# \endverbatim


#Command: synplifypro_synthesis

## \defgroup synplifypro_synthesis synplifypro_synthesis
# Specify synplifypro synthesis groups
# \arg <tt> \#name | +tree \#name | -tree \#name</tt> Specify hierarchy to be synthesized with synplifypro
# \arg <tt> -groupname \#group_name</tt> synthesis group name
# \arg <tt> -options {name=value ... nameN=valueN}</tt> Synthesis options


#Command: synthesis

## \defgroup synthesis synthesis
# Synthesis options 
# \arg <tt> -advanced_command_file \<filename\> </tt> Specify legacy zFast command file which will effect DUT and all Xtors.
# \arg <tt> -advanced_command_file_dut_only \<filename\> </tt> Specify legacy zFast command file will effect DUT only.
# \arg <tt> -advanced_command {\<zFast_attribute\>} </tt> Specify any legacy zFast command
# \arg <tt> -blackbox \<blackbox_names\> </tt> Specify units to be forced as blackboxes
# \arg <tt> -full_blackbox \<blackbox_names\> </tt> Specify units to be forced as blackboxes already from elaboration stage
# \arg <tt> -dont_make_bbox  \<blackbox_names\> </tt> Specify units not to be treated as blackboxes
# \arg <tt> -blackbox_path \<instance_names\> </tt> Specify instances to be forced as blackboxes
# \arg <tt> -ignore_unique_case \<bool\> </tt> Ignore unique keyword in unique case statement (legacy Compile:IgnoreUniqueCase)
# \arg <tt> -check_utf_vs_advanced_command_file \<bool\> </tt> In WLS flow, do some consistency checks between UTF commands and synthesis advanced commands.
# \arg <tt> -wls_option {\<wls_option\>} </tt> Specify one wls option.
# \note \c -wls_option and -wls_option_file will be applied in the order in which the two of them are found in the UTF file.
# \arg <tt> -wls_option_file \<filename\> </tt> Specify additional wls option file 
# \note \c -wls_option_file : option file can be set once throughout the utf file
# \arg <tt> -simon_option_file \<filename\> </tt> Deprecated. Specify additional simon option file.
# \note \c -simon_option_file : option file can be set once throughout the utf file
# \note \c Instead, use the newer option -wls_option_file.
# \arg <tt> -generate_db_for_fmcheck \<bool\> </tt> Generate db in WLS (Word Level Synthesis) flow for fmcheck
# \arg <tt> -generate_db_for_fmcheck_modules \<module_names\> </tt> Generate db in WLS (Word Level Synthesis) flow for specified units for fmcheck.
# \arg <tt> -generate_db_for_fmcheck_module_file \<module_file\> </tt> Generate db in WLS (Word Level Synthesis) flow for the units specifed in the module file for fmcheck.
# \arg <tt> -allow_unresolved_xmr </tt> Allow unresolved xmr and transform them to blackbox.
# \arg <tt> -resolve_force_xmr_be </tt> Allow force on xmr to be resolved after global-stich phase in protocompiler bottom-up compile flow.
# \arg <tt> -dont_bbox_for_xmr_on_output </tt> Disable blackboxing the module if there are drive XMR on blackbox output.
# \arg <tt> -enable_xmr_check \<bool\> </tt> Enable the XMR connectivity check in WLS (Word Level Synthesis) flow, disabled by default
# \arg <tt> -disable_rtlname_check \<bool\> </tt> Disable the rtlname check in WLS (Word Level Synthesis) flow, disabled by default
# \arg <tt> -allow_upward_xmr_inside_interface \<bool\> </tt> Enable the upward XMR support inside interface.(-Xshwetag=0x8000000)
# \arg <tt> -max_loop_iterations \<int\></tt> Specify maximum loop iterations limit.(legacy Compile:MaxLoopIterations=<int>) 
# \arg <tt> -allow_implementasflops_on_utf_target \<bool\></tt> For utf commands like zforce/zgate/probe_signals if target is memory under this option it will be bit-blasted. 
# \arg <tt> -set_stack_ctrl_val \<int\></tt> Set stack controller value while tracing xtor. 
# \internal
# \arg <tt> -rdb_enable 0|1|2|3 </tt> 0 for all (compile, dumpvars in zTopBuild, optimization in zTopBuild, simzilla)  disabled, 1 for all enabled, 2 for all enabled without optimization, 3 for all enabled without Simzilla
# \endinternal
# \arg <tt> -use_vfs \<bool\> </tt> Enable the use of VFS (virtual file system)
# \arg <tt> -real_number_modeling \<bool\> </tt> Enable synthesis of real data type with floating point format; default false.
# \arg <tt> -fp_perf_mode \<int\> </tt> Enable performance optimization on floating point, different value means different levels; default 0.
# \arg <tt> -fp_perf_mode_diag \<bool\> </tt> Enable diagnostic performance optimization on floating point; default false.
# \arg <tt> -synthesize_shortreal_with_32bits \<bool\> </tt> Enable synthesis of shortreal in 32-bits floating point format; default false.
# \arg <tt> -enhanced_sv_interface_support \<bool\> </tt> Enable enhanced sv interface support in WLS (Word Level Synthesis) flow.
# \arg <tt> -enable_xmr_threads \<bool\> </tt> Enable multi-threaded support in native XMR processing. Enabled by default.
# \arg <tt> -hierarchy_info \<path\> </tt> Hierarchical path for each module in the design dump directory for bottom up compile 
# \arg <tt> -enhanced_var_select_xmr \<bool\> </tt> avoid module splitting for read XMR with variable select.
# \arg <tt> -disable_bidir_native_xmr \<bool\> </tt> process bidirect XMR at back-end compile.
# \arg <tt> -handle_complex_vh_xmr \<bool\> </tt> resolve complex read vh XMRs.
# \arg <tt> -user_override_fpga_prims \<bool\> </tt> allow xilinx primitives definition by user
# \arg <tt> -consistency_check \<bool\> </tt> Check the synthesis data structures for consistency.
# \arg <tt> -dwbb_fpga_check_usage \<bool\> </tt> Check that all DesignWare Building Block components use FPGA (synthesis) models, and not simulation models.
# \arg <tt> -dwbb_fpga_use_library \<directory_path\> </tt> Use the DWBB FPGA logical libraries at <directory_path>.
# \arg <tt> -dwbb_fpga_ \<bool\> </tt> Use the DWBB FPGA logical libraries that are shipped with VCS.  This uses $VCS_HOME/bin/synopsys_sim.setup, the lowest priority setup file.


#Command: system_tasks

## \defgroup system_tasks system_tasks
# Specifies list of hierarchies under which system task/function calls are NOT removed, and are given to synthesis.
# \note All system task/function calls are removed by defult except for SVA calls
# \arg <tt> -task \#task_name"</tt> Specify system task
# \arg <tt> -replace \#replace_value</tt> Replace system task with given string
# \arg <tt> -exclude \#list_of_hierarchies_to_exclude</tt> Specify list of hierarchies to exclude
# \arg <tt> -remove SVA</tt> Global option to remove all system tasks from SVAs
# \arg <tt> -enable</tt> Enable built-in support for system task. Currently only supports \$display, \$displayh, \$displayb.
# \arg <tt> -module \#list_of_modules</tt> Specify list of modules under which system task are not removed and are given to synthesis.
# \note One of the following options -task, -remove must be used.
# \note Option -task cannot be used without one of the following options -enable, -replace, -module.
# \note -enable and -module are mutual exclusive, either enabling on all design or on selective modules.


#Command: csa

## \defgroup csa csa
# usage: <tt> csa \[-disable\] </tt>
# \arg <tt> -disable </tt> disable csa command
# \note <tt> csa </tt> command will force optimization to be noopt (same as using optimization -no|-noopt|-no_opt)
# \note <tt> csa </tt> command will also implicitly enable <tt> debug -set_dyn_probes_on_dut_ios t</tt>


#Command: zcei

## \defgroup zcei zcei
# ZCEI transactor options
# \arg <tt> -module {list_of_zcei_transactors_modules} </tt>
# \arg <tt> -instance \<xmr path to xtor\> </tt> (at least one of)[<tt> -debug \<bool\>|-edge_enable \<bool\>|-disable \<xmr to signal\> </tt>\]
# \arg <tt> -debug \<bool\> </tt>Specifies whether visibility must be added inside the transactor or not
# \arg <tt> -edge_enable \<bool\> </tt>Specifies whether flops initially synchronized by the input zcei clock are updated with an edge enable block around
# \arg <tt> -disable \<xmr to signal> </tt>Provides a signal that disables the transactor when it is 0
# \arg <tt> -advanced_synth_command_file \<filename\> </tt> Where filename is xtor specific global hcsrc commands file name
# \note <tt> -advanced_synth_command_file </tt> must be used with <tt> -module </tt>, and should not be used with <tt> -instance </tt>


#Command: scemi

## \defgroup scemi scemi
# SCEMI transactor options
# \arg <tt> -module {list_of_scemi_transactors_modules} </tt>
# \arg <tt> -instance \<xmr path to xtor\> </tt> (at least one of)[<tt> -debug \<bool\>|-edge_enable \<bool\>|-disable \<xmr to signal\> </tt>\]
# \arg <tt> -debug \<bool\> </tt>Specifies whether visibility must be added inside the transactor or not
# \arg <tt> -edge_enable \<bool\> </tt>Specifies whether flops initially synchronized by the input zcei clock are updated with an edge enable block around
# \arg <tt> -disable \<xmr to signal> </tt>Provides a signal that disables the transactor when it is 0
# \arg <tt> -time_stamp \[no|uctrl|ctrl\] </tt> Timestamp mode: no timestamp/uncontrolled timestamp/controlled timestamp
# \arg <tt> -time_stamp_clk \<xmr path to clock\> </tt>
# \arg <tt> -advanced_synth_command_file \<filename\> </tt> Where filename is xtor specific global hcsrc commands file name
# \note <tt> -advanced_synth_command_file </tt> must be used with <tt> -module </tt>, and should not be used with <tt> -instance </tt>


#Command: zgate

## \defgroup zgate zgate
# \verbatim
#     zgate <MODULE> [-clock_freq [25Mhz|50Mhz|100Mhz]] [-clock_name <string>] [-fnmatch] 
#           [-hier_sep <string>] [-insertion_mode[downstream|global|parallel|serial]]
#           [-instance_name <string>] [-object_not_found [fatal|warning]] [-reg_init <string>]
#           [-module <name> -signal <list>] [-rtlname <list>] [-rtlname_file <filename>] [-verbose] [-wire <list>]
#           [-wire_file <filename>]
# \endverbatim
#
#   COMMAND DESCRIPTION: 
#
#    Adds a gate in the design. The module interface must be as follows: 
#       <br/>o input port or port-vector named 'D' or 'I'
#       <br/>o input port named 'C' for sequential module
#       <br/>o output port named 'Q' or 'O'. 
#    With port-vectors:
#       <br/>o Input and output must be of equal size
#       <br/>o Have to match the number of instrumented elements
#       <br/>o Must be within the same context
#    <br/>Top input ports as well as inout ports cannot be instrumented. 
#    <br/>This command will not interrupt a tcl script in case of an error; the number of error(s) is returned instead. 
#
#   MANDATORY ARGUMENTS:
#   --------------------
#
# \arg <tt>\<MODULE\></tt>
#    Specifies the name of the module to be added. In case of conflict between 
#    several libraries, the library name can be prepended (library@module). 
#
#
# * OPTIONAL ARGUMENTS:
#   -------------------
#
# \arg <tt>-clock_freq \[25Mhz|50Mhz|100Mhz\]</tt>
#    In case of a macro with a 'C' input port, this option defines the clock 
#    frequency of the system clock that will be connected to this port. 
#
# \arg <tt>-clock_name \<string\></tt>
#    In case of a macro with a 'C' input port, this option defines the wire 
#    hierarchical name that will be connected to this port. If 
#    rtlname/rtlname_file option is specified, the hierarchical primary clock path 
#    must be an RTL path name too. Following special clocks may be specified as 
#    well : <tt>driverClk, zFilterClk, zDelayClk, compositeClk</tt>. 
#
# \arg <tt>-fnmatch</tt>
#    This options applies only to names specified in 'wire/rtlname' and 
#    'wire_file/rtlname_file' options. Only wire or signal names will be matched as 
#    fnmatch expressions. This cannot be used when the input and output ports of 
#    the zgate module are vectors. 
#    Type: switch.
#
# \arg <tt>-hier_sep \<string\></tt>
#    Specifies the hierarchical separator used to parse wire names if specified. 
#    <br/>Default value: ..
#
# \arg <tt>-insertion_mode \[downstream|global|parallel|serial\]</tt>
#    Specifies the way the module will be instantiated. 
#
#    - Details about allowed values: 
#      <br/><tt>downstream</tt>: All downstream readers will be driven by the zgate instance. 
#      zgate instantiation context depends on port direction when using the rtlname option. 
#      <br/><tt>global</tt>: The zgate output will affect the whole hierarchical net on 
#      which it is inserted. 
#      <br/><tt>parallel</tt>: Connects the wires to the inputs of the zgate instance. 
#      <br/><tt>serial</tt>: Direction of the wire will be computed and the zgate inserted 
#      accordingly. In case of multidriver or tristate buses or equipotential 
#      loop, insertion might be impossible. 
#
# \arg <tt>-instance_name \<string\></tt>
#    Specifies the instance name to be given to the zgate. In case of conflict 
#    it will be used as a prefix of the zgate instance name. 
#
# \arg <tt>-object_not_found \[fatal|warning\]</tt>
#    Specifies the error policy when objects cannot be found.
#
#    - Available policies: 
#      <br/><tt>fatal</tt>: Default value. A fatal error is displayed. 
#      <br/><tt>warning</tt>: A warning is displayed instead of an error. 
#
# \arg <tt>-reg_init \<string\></tt>
#    Specifies the initial value of the inserted gate. Value for vectors may be 
#    expressed using Verilog number syntax (e.g {32'hBABEFACE}). 
#
#
# \arg <tt>-rtlname \<list\></tt>
#    Applies the command to a list of hierarchical paths. 
#
# \arg <tt>-rtlname_file \<filename\></tt>
#    Applies the command to hierarchical paths listed in a file defined in argument. File path 
#    is relative to zCui execution directory. 
#
# \arg <tt>-module \<modulename\></tt>
#    Specifies the name of the module under which the command is applied to signals specified by -signal option.
#
# \arg <tt>-signal \<list\></tt>
#    Applies the command to a list signals. Signals are relative to module specified with -module option. 
#
# \arg <tt>-verbose</tt>
#    Verbosity level. 
#
# \arg <tt>-wire \<list\></tt>
#    Applies the command to a list of hierarchical wire patterns. 
#
# \arg <tt>-wire_file \<filename\></tt>
#    Applies the command to hierarchical wire patterns listed in a file defined in argument. File path is relative to 
#    zCui execution directory. 
#
# \verbatim
#   COMMAND USAGE EXAMPLES:
#   -----------------------
#
#    - Example 1: 
#
#      - zgate buf -wire "top.CK_2_CK top.OUT_ins_3mult_gnd_bb_in_io_mod_2_OUT" 
#      -insertion_mode parallel 
#        Adds buffer on several wires in parallel mode. 
#
#    - Example 2: 
#
#      - zgate fd -clock_name compositeClk -verbose -rtlname 
#      {top.instance.in[15:0]} -insertion_mode downstream -reg_init 
#      {16'b1111101011001110} -object_not_found warning 
#        Adds runtime programmable registers synchronized on composite clock, 
#        and initialized with corresponding 16-bit bitfield, to top.instance.in 
#        16-bit width port vector. 
#
#    - Example 3: 
#
#      - zgate fd -wire "top.CK_2_CK top.OUT_ins_3mult_gnd_bb_in_io_mod_2_OUT" 
#      -insertion_mode serial -instance_name zgate_ 
#        Adds register on several wires in serial mode. 
# \endverbatim


#Command: zinject

## \defgroup zinject zinject
# \verbatim
#   zinject [-fnmatch] [-init_value [0|1]] [-mode [dynamic|static]] [-object_not_found [fatal|warning]]
#           [-pin <list>] [-pin_file <filename>] [-module <name>] [-signal <list>] [-rtlname <list>] [-rtlname_file <filename>]
#           [-type [comb|disconnect_driver]] [-wire <list>] [-wire_file <filename>]
# \endverbatim
#
#   COMMAND DESCRIPTION: 
#
#    Assigns signal to a given value at runtime. Automatically released with 
#    an event on its driver. Sequential signals are injectable by default. 
#
#   OPTIONAL ARGUMENTS:
#   -------------------
#
# \arg <tt>-fnmatch</tt>
#    Indicates that object pathnames can contain wildcards. 
#
# \arg <tt>-init_value \[0|1\]</tt>
#    Specifies initialization value [0|1] of registers that are used to inject undriven 
#    wire or injections performed with driver disconnection. Register's initialization 
#    value is set to 0 by default. 
#    <br/>Default value: 0.
#
# \arg <tt>-mode \[dynamic|static\]</tt>
#    zinject command modes. 
#
#    - Details about allowed values: 
#      <br/><tt>dynamic</tt>: 'dynamic' mode is recommended for system resource preservation 
#      over performance. Default mode for injection.
#      <br/><tt>static</tt>: 'static' mode is recommended for signals that are forced hundreds 
#      of times or more during an emulation via dedicated top ports.
#      <br/>Default value: dynamic.
#
#
# \arg <tt>-object_not_found \[fatal|warning\]</tt>
#    Specifies the error policy when objects cannot be found.
#
#    - Available policies: 
#      <br/><tt>fatal</tt>: Default value. A fatal error is displayed. 
#      <br/><tt>warning</tt>: A warning is displayed instead of an error. 
#
# \arg <tt>-pin \<list\></tt>
#    Specifies a list of instance ports. The hierarchical net connected to the 
#    port is injected. 
#
# \arg <tt>-pin_file \<filename\></tt>
#    Specifies whether the command will be applied on pin objects found in a file defined in argument. File 
#    path is relative to the zCui execution directory.
#
# \arg <tt>-rtlname \<list\></tt>
#    Applies the command to a list instance port paths. The hierarchical net 
#    connected to the port is injected. 
#
# \arg <tt>-rtlname_file \<filename\></tt>
#    Applies the command to RTL objects found in a file defined in argument. File 
#    path is relative to zCui execution directory. 
#
# \arg <tt>-module \<modulename\></tt>
#    Specifies the name of the module under which the signals specified by -signal option are injected.
#
# \arg <tt>-signal \<list\></tt>
#    Applies the command to a list signals. Signals are relative to module specified with -module option.
#
# \arg <tt>-type \[comb|disconnect_driver\]</tt>
#    Specifies the injection behavior.
#
#    - Details about allowed values: 
#      <br/><tt>comb</tt>: 
#      <br/>In case of injection into a wire with a pre-existing combinational driver, 
#      logic will be added to the netlist and will hold the injected value until 
#      the next event on the injected wire. Otherwise, injection will be ignored 
#      with a warning.
#      <br/><tt>disconnect_driver</tt>: 
#      <br/>In case of injection into a wire driven by flop or latch, wire may be 
#      disconnected and driven by a new register, initialized to 0 (except when 
#      init_value option is specified). This option allows you to stick a signal 
#      with a runtime-programmable value, and guarantees that the injected signal will 
#      no longer be influenced by its original driver. 
#
# \arg <tt>-wire \<list\></tt>
#    Applies the command to a list of wires. 
#
# \arg <tt>-wire_file \<filename\></tt>
#    Applies the command to wire objects found in a file defined in argument. File 
#    path is relative to zCui execution directory. 
#
# \verbatim
#   COMMAND USAGE EXAMPLES:
#   -----------------------
#
#    - Example 1: 
#
#      - zinject -mode dynamic -rtlname dut.instance.wirename 
#        Injects corresponding wire with a runtime programmable register. 
#
#    - Example 2: 
#
#      - zinject -mode static -rtlname dut.instance.wirename 
#        Injects corresponding wire with a created top port (value), which will 
#        be used as driver of the injection register. 
# \endverbatim


#Command: profile

## \defgroup profile profile
# \n \c At least one of the options:
# \arg \c -compile \<bool\> Enable profiled compile.
# \arg <tt> -xtors \<bool\></tt>. Enable/disable zTune transactional profiler.
# \arg <tt> -xtors_params {param1=val1, param2=val2, ..., paramN=valN>}</tt>. Configure zTune transactional profiler. Valid parameters are:
# \verbatim
#       TYPE=ZEMI_GLOBAL|ZEMI_DPI|ZEMI_GLOBAL_DPI|LEGACY
#           ZEMI_GLOBAL: profile global (sampling/internal/dpi/b2b) clock stopping for ZEMI xtors
#           ZEMI_DPI: profile per DPI clock stopping for ZEMI xtors
#           ZEMI_GLOBAL_DPI: profile both global and per DPI clock stopping for ZEMI xtors
#           LEGACY: legacy profiling (per xtor zceiClockControl)
# \endverbatim
# \arg \c -dumpvars_report \<bool\> Enable dumping of full $dumpvars stats in dump_num_bits.csv.
# \arg \c -dumpports_report \<bool\> Enable dumping of full $dumpports stats in dump_num_bits.csv.


#Command: memory_preferences

## \defgroup memory_preferences memory_preferences
# \arg <tt>  \[-max_bram_blocks \<integer\>|DEFAULT\] </tt> Specify maximum numbers of BRAM blocks or restore to default the previously set value.
# \arg <tt>  \[-max_uram_blocks \<integer\>|DEFAULT\] </tt> Specify maximum numbers of URAM blocks or restore to default the previously set value.
# \arg <tt>  \[-max_ramlut_blocks|-max_lutram_blocks \<integer\>|DEFAULT\] </tt> Specify maximum numbers of RAMLUT blocks or restore to default the previously set value.
# \arg <tt>  \[-ramlut_to_bram_threshold|-lutram_to_bram_threshold \<integer\>|DEFAULT\] </tt> Specify ratio (percentage) of RAMLUTs to BRAMs  or restore to default the previously set value.
# \arg <tt>  \[-bram_to_uram_threshold \<integer\>|DEFAULT\] </tt> Specify ratio (percentage) of BRAMs to URAMs  or restore to default the previously set value.
# \arg <tt>  \[-scan_path \<list\>\] </tt> .
# \arg <tt>  \[-advanced_command_file \#filename\] </tt> Command file for zMem
# \arg <tt>  \[-advanced_command\] \<zMem_command\> </tt> Specify advanced command for zMem
# \arg <tt>  \[-zmem_clock_frequency 25|50|100|200|AUTO\] </tt> The valid values are 25, 50, 100, 200(in MHz) or AUTO. AUTO stands for current default.
# \arg <tt>  \[-manage_dual_port_bram_access <bool>] </tt> Enable/disable simple port ramlut multiplexing.


#Command: assertion_synthesis

## \defgroup assertion_synthesis assertion_synthesis
# \n \c assertion_synthesis [-ignore (<sva_type>)] [-path <mod_inst_path>] [-tree <top_module_name>] [-module <modules list>] [-assert <assertion_name>]
# \n \c sva_type can be: ALL|CONCURRENT|IMMEDIATE|ASSERT|COVER|PACKAGE|PROC|PROC_LOOP|CONCURRENT_PROC_LOOP|IMMEDIATE_PROC_LOOP
# \n \c +assert \#instance_name Synthesize given SVA instance
# \n \c -assert \#instance_name Do not synthesize given SVA instance
# \n \c +module \#module_name Synthesize all SVAs in all instances of given module
# \n \c -module \#module_name Do not synthesize all SVAs in all instances of given module
# \n \c +tree \#hierarchy_name Synthesize all SVAs below given hierarchy
# \n \c -tree \#hierarchy_name Do not synthesize all SVAs below given hierarchy
# \n \c +path \#hierarchy_name Synthesize all SVAs inside given hierarchy instance
# \n \c -path \#hierarchy_name Do not synthesize all SVAs inside given hierarchy instance
# \n \c -ignore ALL|CONCURRENT|IMMEDIATE|ASSERT|COVER|PACKAGE|PROC|PROC_LOOP|CONCURRENT_PROC_LOOP|IMMEDIATE_PROC_LOOP \#assertion_type Do not synthesize all SVAs of given type
# \n \c -enable ALL|ASSERT|COVER Synthesize all/ASSERT/COVER SVAs in a design
# \n \c -verbose \<bool\> Dump removed SVAs into report file 'reportSVA.log'.
# \n \c -dump_state_count \<bool\> Dump SVA state count info. in file 'svaStateCountInfo.log'.
# \n \c -cover_max_states \<int\> Maximum number of states allowed for a Cover property.
# \n \c -enable_ctrl_tasks \<bool\> Handle assertion control tasks in the design.
# \n \c -unique_if_case \<bool\> Enable unique case and unique if transformation to generate violation reports
# \n \c -never_fatal Never use SVA as fatal (do not apply SVA trigger)
# \n \c -auto_disable  Disable assertions after first failure. Improves performance but increases logic 
# \n \c -report_only_failure Only report SVA failures 
# \n \c -fire_all_triggers, generate (zsva_trigger == 1'b1) for static tigger in vcs.dve, ignored if -never_fatal used


#Command: ztopbuild

## \defgroup ztopbuild ztopbuild
# Specify options for Top-Level build (zTopBuild)
# \arg <tt> -edit_netlist_file \#filename</tt> Specify filename with zTopBuild netlist edition commands
# \arg <tt> -advanced_command_file \#filename</tt> Specify advanced command file for zTopBuild
# \arg <tt> -advanced_command {\<zTopBuild_command\>} </tt> Specify any legacy zTopBuild command
# \arg <tt> -advanced_command_netlist {\<zTopBuild_netlist_edition_command\>}</tt> Specify any legacy zTopBuild netlist edition command

#Command: design

## \defgroup design design
# Specify options design option
# \arg <tt> \[-enable_consistency_check <bool>] </tt> enable dumping of side files needed for design consistency checker scalene


#Command: dpi_synthesis

## \defgroup dpi_synthesis dpi_synthesis
# \n \c dpi_synthesis \[+/-module \<modules list\>\] \[+/-dpi \<dpi_name\>\] \[-enable ALL|ALC\] \[-ignore FOR_LOOP\] \[-frequency \<int\>\] \[-enable_wls \<bool\>\] \[-offline \<bool\>\] \[-timestamp \<bool\>\] \[-optimize_width \<bool\>\]
# \n \param args 
# \arg <tt> +dpi \#instance_name   </tt> Synthesize given DPI function
# \arg <tt> -dpi \#instance_name   </tt> Do not synthesize given DPI function
# \arg <tt> +module \#module_name  </tt> Synthesize all DPI calls in all instances of given module
# \arg <tt> -module \#module_name  </tt> Do not synthesize all DPI calls in all instances of given module
# \arg <tt> -enable \[ALL|ALC\] </tt> 
# \note <tt>ALL </tt> means Synthesize all DPI calls in a design. <tt>ALC </tt> means Synthesize DPI calls in always_latch or always_comb.
# \note <tt>ALC </tt> can occur in the same dpi_synthesis command or by itself in a separate dpi_synthesis command, with other dpi_synthesis commands deciding which modules or instances will have their DPI functions synthesized.
# \arg <tt> -ignore for_loop    </tt> Do not synthesize all DPI calls within a for loop
# \arg <tt> -frequency \<int\> </tt> Specify the theoretical DPI frequency (in KHz) to reach at run-time
# \arg <tt> -enable_wls \<bool\> </tt> Synthesize all DPI calls inside initial blocks and all DPI calls with output ports under ZS4 UC2 flow.
# \note   'debug -use_offline_debug true' is incompatible with 'dpi_synthesis -enable_wls true'. Please also add 'debug -offline_debug_params {INCL_XTORS=true}' to the UTF.
# \arg <tt> -offline \<bool\> </tt> Support Offline mode only when used along with -enable_wls true, otherwise this option has no effect
# \arg <tt> -timestamp \<bool\> </tt> Support timestamp only when used along with -enable_wls true, otherwise this option has no effect
# \arg <tt> -optimize_width \<bool\> </tt> Enable optimisation of input bits for DPI call.
#
# \note Duplicated command options are allowed.


#Command: defmapping

## \defgroup defmapping defmapping
# \n \c defmapping \[-path \<mod_inst_name\|top_module_name\>\] \[-use_fpga \<fpga_name\>\] \[-object_source \[rtl\|edif\]\] \[-object_not_found \[fatal\|warning\]\] 
# \n \param args
# \arg <tt> -path \#hierarchy_name </tt> Specify hierarchical path of a design block, could be an instance or top module.
# \note On ZS3 HW configuration, the hierarchical instance cannot be a transactor.
# \arg <tt> -use_fpga \#fpga_name  </tt> Specify FPGA used for given path; fpga_name should be in format: U\[0-31\]\.M\[0-5\]\.F\[0-18\]
# \arg <tt> -object_source \[edif|rtl\]</tt> Specifies the source of objects.
#    - Available policies: 
#      <br/><tt>rtl</tt>: Default value. The object is from Rtl, a fatal error is displayed in VCS if object not found. 
#      <br/><tt>edif</tt>: The object is from Edif, sanity check of path would be performed in ZEBU backend instead of VCS.
# \arg <tt> -object_not_found \[fatal|warning\]</tt> Specifies the mode when invalid path is specified.
#    - Available policies: 
#      <br/><tt>fatal</tt>: Default value. A fatal error is displayed in VCS if the value of option path is not found. 
#      <br/><tt>warning</tt>: Only a warning message is displayed in VCS if the value of option path is not found.
#
# Examples: 
# \arg <tt> defmapping -path Top.inst1 -use_fpga U0.M0.F0 -object_source edif </tt>

## \defgroup create_new_target create_new_target
# \arg <tt> -open_block \<string\></tt> Open target commands block with specific \<name\>.
# \arg <tt> -close_block \<string\></tt> Close target commands block with specific \<name\>.
#
# <br/>Target block cannot be opened inside another target block.
# <br/>You can open and close block with the same name several times.
# <br/>Commands inside blocks with the same name will be assigned to the same target.
#
# <br/>Currently only UTF commands and options which are translated only into BE commands are allowed inside a target block.


#Command: pbuild

## \defgroup pbuild pbuild
# \arg <tt> -user_script #filename  Specify filename. Mutually exclusive from all other options.
# \arg <tt> -advanced_command_file \#filename</tt> Specify advanced command file for pBuild 
# \arg <tt> -advanced_command {\<pBuild_command\>} </tt> Specify any pBuild command


#Command: UCVLibExt

## \defgroup UCVLibExt UCVLibExt
# \arg <tt> library extensions </tt> Specify library extensions for the compilation, separated by '+' mark. 

# Examples: 
# \arg <tt> UCVLibExt .v+.sv </tt>


#Command: UCVcsVerdiFlowNoFSDB

## \defgroup UCVcsVerdiFlowNoFSDB UCVcsVerdiFlowNoFSDB
# \verbatim 
#   UCVcsVerdiFlowNoFSDB <true>/<false>
# \endverbatim
#
#   COMMAND DESCRIPTION:
#
#     Aborts loading of the Verdi library in UC2 dumpvars.
#
#   MANDATORY ARGUMENTS:
#   --------------------
#
# \arg <tt>-true</tt>
#    Chose not to load the Verdi library in UC2 dumpvars.
#
# \arg <tt>-false</tt>
#    Load the Very library and generate the FSDB header. Also the default value.


#Globals
global UTF_PATH
set DOXYGEN_HELP_TEXT_FILE "$UTF_PATH/doc/UTF_Commands_Doxygen.txt"
array set UTF_SYMBOLS_DB {}
set UTF__GENERATED_CMDS [list]
set UTF__DEFAULT_GENERATED_CMDS [list]
#array to be used from C++ infrastructure for backward compatibility issues
array set BACKWARD_COMPATIBILITY_CMDS {}

#target data base
array set UTF__TARGET_DB {}

#Default values for UTF_SYMBOLS_DB:

#Default value for offline_debug handling.
set UTF_SYMBOLS_DB(USE_OFFLINE_DBG) 0
set UTF_SYMBOLS_DB(USE_OFFLINE_DBG_NEW_ZPRD) 0

#Default value for csa handling.
set UTF_SYMBOLS_DB(USE_CSA) 0
set UTF_SYMBOLS_DB(USE_CSA_HEADER) 0
set UTF_SYMBOLS_DB(CSA_CMD) ""

#Default value for hdl_cosim handling
set UTF_SYMBOLS_DB(USE_HDL_COSIM) 0
set UTF_SYMBOLS_DB(HDL_COSIM_CMD) ""

# Variables to ensure that the deprecated -boundary_opt
# is never used with the new -qor_opt_enable or -qor_opt_disable
set UTF_SYMBOLS_DB(USE_BOUNDARY_OPT) 0
set UTF_SYMBOLS_DB(USE_QOR_OPT_ENABLE) 0
set UTF_SYMBOLS_DB(USE_QOR_OPT_DISABLE) 0

# Variable to check single use of option throughout the utf file 
set UTF_SYMBOLS_DB(USE_SIMON_OPTION_FILE) 0
set UTF_SYMBOLS_DB(USE_WLS_OPTION_FILE) 0

# Variable to check auto partitioning is turned on 
# before setting other partitioning options
set UTF_SYMBOLS_DB(USE_AUTO_PARTITIONING) 0

# Source the pre_utf_config.tcl file if exists.
# The pre_utf_config.tcl file contains settings from the utf file pre evaluation 
if {![info exists UTF__IN_UTF_PRE_EVAL] && 
    [file exists $::env(UTF_DUMP_DIR)/pre_utf_config.tcl] == 1} {
    source "$::env(UTF_DUMP_DIR)/pre_utf_config.tcl"
} else {
    set UTF_SYMBOLS_DB(UTF__ZCUI_CWD) [pwd]
    if [info exists ::env(SNPS_VCS_ATE_BUILD)] {
        # User should set SNPS_VCS_INTERNAL_CPP_UTF_TRAN to 0 to use the tcl mechanism
        # SNPS_VCS_ATE_CPP_FRAMEWORK_INTERNAL_ is used to activate the cpp framework
        # see bin/utftran - activates the preloaders
        if { [info exists ::env(SNPS_VCS_INTERNAL_CPP_UTF_TRAN)] } {
            if { $::env(SNPS_VCS_INTERNAL_CPP_UTF_TRAN) == 0 } {
                set ATE_map [file join $::env(SNPS_VCS_ATE_BUILD) .ATE_map.tcl]
                if [file exists $ATE_map] {
                    source $ATE_map
                }
            }
        } elseif { ![info exists ::env(SNPS_VCS_ATE_CPP_FRAMEWORK_INTERNAL_)] } {
            set ATE_map [file join $::env(SNPS_VCS_ATE_BUILD) .ATE_map.tcl]
            if [file exists $ATE_map] {
                source $ATE_map
            }
        }
    }
}

set UTF_SYMBOLS_DB(ATE::IS_UTF_FLOW) 1

#Default values for BACKWARD_COMPATIBILITY_CMDS:
set BACKWARD_COMPATIBILITY_CMDS(DEBUG) 1

#Tcl built in commands ovverides:
proc exit {args} {
    set errMsg "exit was called"
    set argc [llength $args]

    if {$argc > 0} {
        append errMsg " with value [lindex $args 1]."
    }
    append errMsg " Leaving UTF evaluation!"
    error $errMsg
}


#Common Functions

##\internal
# Checks whether the argument is a boolean
# Returns 1 for true, 0 for false, -1 for not boolean
# \endinternal
proc checkBool {args} {
    set lowerArgs [string tolower $args]
    switch -exact -- $lowerArgs {
        "true" -
        "t" -
        "yes" -
        "y" -
        "1" { return 1 }
        "false" -
        "f" -
        "no" -
        "n" -
        "0" { return 0 }
        default { return -1 }
    }
}

## \internal
#parse return codes
# Returns string with return code message
# \endinternal
proc parseRC {rc} {
    switch -exact -- $rc {
        0 { set rmsg "" }
        1 { set rmsg " Option already processed" }
        2 { set rmsg " Invalid argument" }
        3 { set rmsg " Command must have at least one option" }
        4 { set rmsg " Option conflicts with previously processed option" }
        5 { set rmsg " Option is mandatory" }
        6 { set rmsg " Options are mutually exclusive" }
        7 { set rmsg " Option must have at least one list element" }
        8 { set rmsg " Not Yet Implemented!" }
        9 { set rmsg " File does not exist!" }
        10 { set rmsg " File name is a directory!" }
        11 { set rmsg " Directory name is a file!" }
        12 { set rmsg " Directory does not exist!" }
        13 { set rmsg " Option must have an argument!" }
        14 { set rmsg " Unrecognized option!" }
        15 { set rmsg " Argument value is out of range" }
        16 { set rmsg " Invalid option" }
        17 { set rmsg " Options must be used together"}
        18 { set rmsg " Option is obsolete"}
        19 { set rmsg " Unexpected argument count" }
        20 { set rmsg " Invalid usage" }
        21 { set rmsg " Command must have at least one argument" }
        22 { set rmsg " BC usage mixed with current usage" }
        23 { set rmsg " option is not allowed inside create_new_target block!" }
        24 { set rmsg " Invalid enum!" }
        25 { set rmsg " Option is not supported in the product being run." }
        99 { set rmsg " Command is obsolete" }
        default { set rmsg " Unknown/Invalid return code" }
    }
    return $rmsg
}

## \internal
# \endinternal
proc process_file_or_directory_name {curDir name} {
    set str [string trim $name]
    if {[string first "\"" $str] == 0} {
        #remove sorrounding "":
        set str [string trim $str \"]
        #remove sorrounding whitespaces:
        set str [string trim $str]
    }
    if {[string first "/" $str] != 0} {
        #puts "relative path"
        set str "$curDir/$str"
    }
    return $str
}

## \internal
# \endinternal
proc verify_file_name {name} {
    upvar errMsg errMsg
    upvar args args
    upvar $name file_name 
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg "\n[parseRC $rc]\n"
        #get_proc_documentation_from_doxygen verify_file_name
        error $errMsg
    }

    # if in ATE BUILD mode - swap file name
    if { [info exists ::UTF_SYMBOLS_DB(ATE::ATE_flag)] } {
        ate_mapping_assist file_name
    }

    if {[file exists $file_name] != 1} {
        append errMsg "File name:\n$file_name "
        exit_usage 9
    } else {
        if {[file isdirectory $file_name] == 1} {
            append errMsg "File name:\n$file_name "
            exit_usage 10
        }
    }

    writeConfigStoreUsedFile -file $file_name
}

## \internal
# \endinternal
proc verify_directory_name {name} {
    upvar errMsg errMsg
    upvar args args
    upvar $name dir_name
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg "\n[parseRC $rc]\n"
        #get_proc_documentation_from_doxygen verify_directory_name
        error $errMsg
    }

    # if in ATE BUILD mode - swap dir name
    if { [info exists ::UTF_SYMBOLS_DB(ATE::ATE_flag)] } {
        ate_mapping_assist dir_name
    }

    if {[file exists $dir_name] != 1} {
        append errMsg "$dir_name "
        exit_usage 12
    } else {
        if {[file isdirectory $dir_name] != 1} {
            append errMsg "$dir_name "
            exit_usage 11
        }
    }
}

## \internal
# utf__verify_fpga_name
# \endinternal
proc utf__verify_fpga_name {fpga_name args_var error_var} {
    upvar $error_var errMsg
    upvar $args_var  args
    #U[0-31]M[0-5]F[0-18]
    if {! [regexp {^U\d+\.M\d+\.F\d+$} $fpga_name]} {
        # invalid argument
        append errMsg "$fpga_name "
        exit_usage 2
    }
}

## \internal
# utf__verify_argument
# check argument existing
# \endinternal
proc utf__verify_argument {opt_name arg_value index_var args_var error_var {allow_dashed_value Default} } {
    upvar $error_var errMsg
    upvar $args_var  args
    upvar $index_var i

    if {($i >= [llength $args]) || ( ([string first "-" $arg_value] == 0) && ($allow_dashed_value ne "AllowDashedValue") )} {
        # no argument for current option
        append errMsg "\"$opt_name\" "
        exit_usage 13
    }
}

## \internal
# get_proc_documentation_from_doxygen_for_one_command
# \endinternal
proc get_proc_documentation_from_doxygen_for_one_command {cmd print_origargs {help_context 0} } {
    upvar errMsg errMsg
    upvar origargs origargs
    upvar utfDumpDir utfDumpDir
    global DOXYGEN_HELP_TEXT_FILE

    set help_text ""
    if {[file exists $DOXYGEN_HELP_TEXT_FILE] != 1} {
        #Doxygen help file does not exist
        append errMsg "Doxygen help file:$DOXYGEN_HELP_TEXT_FILE does not exist"
        return
    } else {
        #read text file converted from html and get relevant section:
        set fd [open $DOXYGEN_HELP_TEXT_FILE r ]
        set lines [split [read $fd] \n]
        set pre_start 0
        set start 0
        set cmd_text_line "^   "
        append cmd_text_line $cmd
        append cmd_text_line "\$"

        foreach line $lines {
            if {$start && [regexp {     ____} $line]} {
                break
            }
            if {$start} {
                append help_text "$line \n"
            }
            if {[regexp $cmd_text_line $line]} {
                set pre_start 1
            }
            if {$pre_start && [regexp {^Functions} $line]} {
                append help_text "Command:\n"
                set start 1
            }
        }
    }

    if {!$help_context} {
        append errMsg "\nCommand: $cmd"
        if {$print_origargs} {
            append errMsg " $origargs"
        }
        append errMsg "\n\nUsage: \n"
    } else {
        append errMsg "\n"
    }
    append errMsg $help_text
}

## \internal
# get_proc_documentation_summary_from_doxygen_for_all_commands
# \endinternal
proc get_proc_documentation_summary_from_doxygen_for_all_commands {{help_context 1}} {
    upvar errMsg errMsg
    global DOXYGEN_HELP_TEXT_FILE
    set result {}
    set help_text ""
    if {[file exists $DOXYGEN_HELP_TEXT_FILE] != 1} {
        #Doxygen help file does not exist
        append errMsg "Doxygen help file:$DOXYGEN_HELP_TEXT_FILE does not exist"
        return
    } else {

        #read text file converted from html and get relevant section:
        set fd [open $DOXYGEN_HELP_TEXT_FILE r ]
        set lines [split [read $fd] \n]
        set start 0
        foreach line $lines {
            if {$start && [regexp {^     ___________} $line]} {
                break
            }
            if {$start} {
                regsub -all {   [\\o] \[[0-9]+\]} $line "" line
                regsub -all {[ ]*} $line "" line
                append help_text "    $line \n"
                lappend result $line
            }
            if {[regexp {^   Here is a list of all} $line]} {
                append help_text "List of available UTF commands:\n"
                append help_text "-------------------------------\n\n"
                set start 1
            }
        }
        if {$help_context} {
            append errMsg $help_text
            return {}
        } else {
            return $result
        }  
    }
}

## \internal
# get_utf_help_switch_info 
# \endinternal
proc get_utf_help_switch_info {args} {
    upvar errMsg errMsg
    append errMsg "-utf_help usage:\n\n"
    append errMsg "\tvcs -utf_help \n"
    append errMsg "\t\tDisplay this message\n\n"

    append errMsg "\tvcs -utf_help=all \n"
    append errMsg "\t\tDisplay all utf commands names\n\n"

    append errMsg "\tvcs -utf_help=<command name or command name prefix> \n"
    append errMsg "\t\tDisplay information about all commands with the prefix (case insensitive)\n"
    append errMsg "\t\tExample: vcs -utf_help=fpg\n"
    append errMsg "\t\t\t Will display information about all commands which start with fpg\n\n"

    append errMsg "\tvcs -utf_help=\"<some globbing expression>\"\n"
    append errMsg "\t\tDisplay information about all commands selected by the globbing expression (case insensitive)\n"
    append errMsg "\t\tExample: vcs -utf_help=\"sEt*\"\n"
    append errMsg "\t\t\t Will display information about all commands which starts with set (case insensitive)\n"
    append errMsg "\t\tExample: vcs -utf_help=\\*\n"
    append errMsg "\t\t\t Will display detailed information about all commands\n"
    append errMsg "\t\tExample: vcs -utf_help=\"*\"\n"
    append errMsg "\t\t\t Will display detailed information about all commands\n"
}

## \internal
# get_utf_help_switch_info 
# \endinternal
proc get_vcs_help_about_utf_switch_info {args} {
    upvar errMsg errMsg
    append errMsg "-help utf usage:\n\n"
    append errMsg "\tvcs -help utf \n"
    append errMsg "\t\tDisplay this message\n\n"

    append errMsg "\tvcs -help utf+all \n"
    append errMsg "\t\tDisplay all utf commands names\n\n"

    append errMsg "\tvcs -help utf+<command name or command name prefix> \n"
    append errMsg "\t\tDisplay information about all commands with the prefix (case insensitive)\n"
    append errMsg "\t\tExample: vcs -help utf+fpg\n"
    append errMsg "\t\t\t Will display information about all commands which start with fpg\n\n"

    append errMsg "\tvcs -help \"utf+<some globbing expression>\"\n"
    append errMsg "\t\tDisplay information about all commands selected by the globbing expression (case insensitive)\n"
    append errMsg "\t\tExample: vcs -help \"utf+sEt*\"\n"
    append errMsg "\t\t\t Will display information about all commands which starts with set (case insensitive)\n"
    append errMsg "\t\tExample: vcs -help utf+\\*\n"
    append errMsg "\t\t\t Will display detailed information about all commands\n"
    append errMsg "\t\tExample: vcs -help \"utf+*\"\n"
    append errMsg "\t\t\t Will display detailed information about all commands\n"
}

## \internal
# get_proc_documentation_from_doxygen
# \endinternal
proc get_proc_documentation_from_doxygen {cmd {print_origargs 1} {support_globbing_and_completion 0} {help_context 0} {ignore_list [list]}} {

    upvar errMsg errMsg
    upvar 2 args origargs
    set command_found 0

    if {!$help_context} {
        get_proc_documentation_from_doxygen_for_one_command $cmd $print_origargs $help_context
    } else {
        #analyze command text to see if this is a globbing (i.e. contains '*')
        # or command(s) prefix. if so build a list of commands from which 
        # documentation is needed and get help per each.
        set cmd_name $cmd
        if {$cmd_name == "__commands__only__"} {
            get_proc_documentation_summary_from_doxygen_for_all_commands
            return
        } elseif {$cmd_name == "__help_on_utf_help_switch__"} {
            get_vcs_help_about_utf_switch_info            
            #Next line to be uncommented once -utf_help switch is supported:
            # get_utf_help_switch_info
            set command_found 1
            return
        } elseif {$support_globbing_and_completion} {
            if {![string match *{\*}* $cmd_name]} {
                #this is either a command prefix or exact command name
                # in either case we get the list of files by adding * as postfix
                append cmd_name {*}
            }

            #Now get the list of all commands
            set cmd_list [get_proc_documentation_summary_from_doxygen_for_all_commands 0]
            #now get the list of proper html files for commands:
            foreach c [lsort -dictionary $cmd_list] {
                if {[string match -nocase "$cmd_name" $c]} {
                    if {[lsearch $ignore_list $c] == -1} {
                        get_proc_documentation_from_doxygen_for_one_command $c $print_origargs $help_context
                    }
                    set command_found 1
                }
            }
        }
        if {!$command_found} {
            append errMsg "\tNo matching UTF commands found!\n" 
        }
    }
}

## \internal
# get_proc_documentation command_name
# \endinternal
proc get_proc_documentation {args} {
    set errMsg "\n"
    set cmd ""
    set ignore_list [list]
    ##\internal
    #exit_usage
    # \endinternal
    proc exit_usage {rc} {
        upvar errMsg errMsg
        upvar cmd cmd
        upvar ignore_list ignore_list
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen $cmd 0 1 1 $ignore_list
        return $errMsg
    }
    set cmd [lindex $args 0]
    set ignore_list [lindex $args 1]
    set res [exit_usage 0]
    return $res
}

set UTF_SYMBOLS_DB(CREATE_NEW_TARGET_CMD_IN_BLOCK) 0
set UTF_SYMBOLS_DB(CREATE_NEW_TARGET_CMD_IN_BLOCK_NAME) ""

##\internal
#utf__create_new_target_check_options
# \endinternal
proc utf__create_new_target_check_options {name_str use_open_block use_close_block error_var args_var} {
    upvar $error_var errMsg
    upvar $args_var args
    global UTF_SYMBOLS_DB

    if {$use_open_block && $use_close_block} {
        append errMsg " -open_block and -close_block "
        exit_usage 6
    }
    if {!$use_open_block && !$use_close_block} {
        append errMsg " -open_block|-close_block "
        exit_usage 3
    }

    if {$use_open_block} {
        if {$UTF_SYMBOLS_DB(CREATE_NEW_TARGET_CMD_IN_BLOCK)} {
            append errMsg "Cannot use 'create_new_target -open_block' before previous block:\n"
            append errMsg " '$UTF_SYMBOLS_DB(CREATE_NEW_TARGET_CMD_IN_BLOCK_NAME) was closed!"
            exit_usage 20
        }
        set UTF_SYMBOLS_DB(CREATE_NEW_TARGET_CMD_IN_BLOCK) 1
        set UTF_SYMBOLS_DB(CREATE_NEW_TARGET_CMD_IN_BLOCK_NAME) $name_str
    }

    if {$use_close_block} {
        if {!$UTF_SYMBOLS_DB(CREATE_NEW_TARGET_CMD_IN_BLOCK)} {
            append errMsg "Cannot use 'create_new_target -close_block' before using 'create_new_target -open_block'"
            exit_usage 20
        }
        if {[string compare $UTF_SYMBOLS_DB(CREATE_NEW_TARGET_CMD_IN_BLOCK_NAME) $name_str] != 0} {
            append errMsg "Trying to close block '$name_str' but block '$UTF_SYMBOLS_DB(CREATE_NEW_TARGET_CMD_IN_BLOCK_NAME)' is opened!"
            exit_usage 20
        }
        set UTF_SYMBOLS_DB(CREATE_NEW_TARGET_CMD_IN_BLOCK) 0
        set UTF_SYMBOLS_DB(CREATE_NEW_TARGET_CMD_IN_BLOCK_NAME) ""
    }
}

##\internal
#utf__create_new_target_post_check_options
# \endinternal
proc utf__create_new_target_post_check_options {args} {
    set errMsg "\n"
    ##\internal
    #exit_usage
    # \endinternal
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg "\n[parseRC $rc]"
        get_proc_documentation_from_doxygen create_new_target
        error $errMsg
    }
    global UTF_SYMBOLS_DB
    if {$UTF_SYMBOLS_DB(CREATE_NEW_TARGET_CMD_IN_BLOCK)} {
        append errMsg "block name '$UTF_SYMBOLS_DB(CREATE_NEW_TARGET_CMD_IN_BLOCK_NAME)' \n"
        append errMsg " was opened using 'create_new_target -open_block $UTF_SYMBOLS_DB(CREATE_NEW_TARGET_CMD_IN_BLOCK_NAME)'\n"
        append errMsg " but was never closed!"
        exit_usage 20
    }

    global UTF__TARGET_DB
    foreach {key value} [array get UTF__TARGET_DB] {
        create_new_target -open_block $key
        set newPrefix "new_"
        append newPrefix $value
        writeConfig [utf__get_cpp_translator_include_target_config_file_cmd $newPrefix $key]
        writeConfig "\n"
        create_new_target -close_block $key
    }
}

##\internal
#utf__create_new_target_error_if_in_block
# \endinternal
proc utf__create_new_target_error_if_in_block {args} {
    global UTF_SYMBOLS_DB
    if {$UTF_SYMBOLS_DB(CREATE_NEW_TARGET_CMD_IN_BLOCK)} {
        append errMsg "Trying to use a command which is not allowed inside create_new_target block!\n"
        append errMsg "Target block name: '$UTF_SYMBOLS_DB(CREATE_NEW_TARGET_CMD_IN_BLOCK_NAME)'"
        error $errMsg
    }
}

## \internal
# utf__create_new_target_get_config_file_name
# \endinternal
proc utf__create_new_target_get_config_file_name {tool_prefix name {use_wk_dir false}} {
    global UTF__TARGET_DB
    #update target data base
    set UTF__TARGET_DB($name) $tool_prefix

    if {$use_wk_dir} {
        set baseDir $::env(UTF_GENERATE_DIR)
    } else {
        set baseDir $::env(UTF_DUMP_DIR)
    }
    set result "$baseDir/$tool_prefix"
    append result "_config_target_$name.tcl"
    return $result
}

## \internal
# utf__create_new_target_parse_args
# \endinternal
proc utf__create_new_target_parse_args {name_str_var use_open_block_var use_close_block_var args_var error_var} {
    upvar $name_str_var name_str
    upvar $use_open_block_var use_open_block
    upvar $use_close_block_var use_close_block
    upvar $error_var errMsg
    upvar $args_var args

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
            -open_block {
                set name_str [utf__process__string "open_block" use_open_block i args errMsg ValueOnly]
            }
            -close_block {
                set name_str [utf__process__string "close_block" use_close_block i args errMsg ValueOnly]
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

## \internal
# utf__in_target_block 
# Returns 1 if the command in targe block
# Returns 0 otherwise
# \endinternal
proc utf__in_target_block { } {
    global UTF_SYMBOLS_DB
    if {$UTF_SYMBOLS_DB(CREATE_NEW_TARGET_CMD_IN_BLOCK)} {
        return 1
    } else {
        return 0
    }
}

## \ingroup create_new_target
proc create_new_target {args} {
    #This is default implementation for this unique command which need to effect
    # ALL lib_*.tcl file
    set errMsg "\n"
    ##\internal
    #exit_usage
    # \endinternal
    proc exit_usage {rc} {
        upvar errMsg errMsg
        append errMsg [parseRC $rc]
        get_proc_documentation_from_doxygen create_new_target
        error $errMsg
    }

    set name_str ""
    set use_open_block 0
    set use_close_block 0

    utf__create_new_target_parse_args name_str use_open_block use_close_block args errMsg

    utf__create_new_target_check_options $name_str $use_open_block $use_close_block errMsg args
    if {$use_open_block} {
        writeConfigStop
    }
    if {$use_close_block} {
        writeConfigStart
    }
}

## \internal
# utf__process__output_format 
# Returns option name and argument value pair in the desired output format
# The Default format:  " -<opt_name> <arg_value>"
# The ValueOnly format: <arg_value>
# \endinternal
proc utf__process__output_format {opt_name arg_value {output_format Default}} {
    switch -exact -- $output_format {
        ValueOnly {
            return $arg_value
        }
        default {
            # "Default" format
            return " -$opt_name $arg_value"
        }
    }
}


## \internal
# utf__process__list
# \endinternal
proc utf__process__list {opt_name use_var index_var args_var error_var} {
    upvar $error_var errMsg
    upvar $args_var args
    upvar $index_var i
    upvar $use_var use_opt

    if {$use_opt} {
        # already processed/duplicate command
        append errMsg "-$opt_name "
        exit_usage 1
    } else {
        set result " -$opt_name { "
            set list_t [lindex $args [incr i]]
            set nl [llength $list_t]
            if {$nl < 1} {
                append errMsg " -$opt_name "
                exit_usage 7
            }
            append result $list_t
            set use_opt 1
        append result " }"
        return $result
    }
}

## \internal
# utf__process__list__skip_opt_name
# \endinternal
proc utf__process__list__skip_opt_name {opt_name use_var index_var args_var error_var} {
    upvar $error_var errMsg
    upvar $args_var args
    upvar $index_var i
    upvar $use_var use_opt

    if {$use_opt} {
        # already processed/duplicate command
        append errMsg "-$opt_name "
        exit_usage 1
    } else {
        set result " { "
            set list_t [lindex $args [incr i]]
            set nl [llength $list_t]
            if {$nl < 1} {
                append errMsg " -$opt_name "
                exit_usage 7
            }
            append result $list_t
            set use_opt 1
        append result " }"
        return $result
    }
}

## \internal
# utf__process__bool
# \endinternal
proc utf__process__bool {opt_name use_var index_var args_var error_var {output_format Default}} {
    upvar $error_var errMsg
    upvar $args_var args
    upvar $index_var i
    upvar $use_var use_opt

    if {$use_opt} {
        # already processed/duplicate command
        append errMsg "-$opt_name "
        exit_usage 1
    } else {
        set cmdVal ""
        set validBool [checkBool [lindex $args [incr i]]]
        if {$validBool == 1} {
            set cmdVal "t"
        } elseif {$validBool == 0} {
            set cmdVal "f"
        } else {
            # invalid argument
            append errMsg "-$opt_name [lindex $args $i]"
            exit_usage 2
        }
        set use_opt 1
        append result [utf__process__output_format $opt_name $cmdVal $output_format]
        return $result
    }
}

## \internal
# utf__process__no_arg
# \endinternal
proc utf__process__no_arg {opt_name use_var index_var args_var error_var} {
    upvar $error_var errMsg
    upvar $args_var args
    upvar $index_var i
    upvar $use_var use_opt

    if {$use_opt} {
        # already processed/duplicate command
        append errMsg "-$opt_name "
        exit_usage 1
    } else {
        set use_opt 1
        return " -$opt_name"
    }
}

## \internal
# utf__process__string
# \endinternal
proc utf__process__string {opt_name use_var index_var args_var error_var {output_format Default} {allow_dashed_value Default} } {
    upvar $error_var errMsg
    upvar $args_var args
    upvar $index_var i
    upvar $use_var use_opt

    if {$use_opt} {
        # already processed/duplicate command
        append errMsg "-$opt_name "
        exit_usage 1
    } else {
        set use_opt 1
        set arg_value [lindex $args [incr i]]
        #check argument existing
        utf__verify_argument $opt_name $arg_value i args errMsg $allow_dashed_value
        return [utf__process__output_format $opt_name $arg_value $output_format]
    }
}

## \internal
# utf__process__fpga
# \endinternal
proc utf__process__fpga {opt_name use_var index_var args_var error_var {output_format Default}} {
    upvar $error_var errMsg
    upvar $args_var args
    upvar $index_var i
    upvar $use_var use_opt

    if {$use_opt} {
        # already processed/duplicate command
        append errMsg "-$opt_name "
        exit_usage 1
    } else {
        set use_opt 1
        set fpga_val [lindex $args [incr i]]
        #check argument existing
        utf__verify_argument $opt_name $fpga_val i args errMsg
        #check fpga_name valid
        utf__verify_fpga_name $fpga_val args errMsg

        return [utf__process__output_format $opt_name $fpga_val $output_format]
    }
}

## \internal
# utf__process__file
# \endinternal
proc utf__process__file {opt_name use_var index_var args_var error_var {output_format Default}} {
    upvar $error_var errMsg
    upvar $args_var args
    upvar $index_var i
    upvar $use_var use_opt
    global UTF_SYMBOLS_DB

    if {$use_opt} {
        # already processed/duplicate command
        append errMsg "-$opt_name "
        exit_usage 1
    } else {
        set curDir $UTF_SYMBOLS_DB(UTF__ZCUI_CWD)
        set use_opt 1
        set file_val [lindex $args [incr i]] 
        set file_val [process_file_or_directory_name $curDir $file_val]
        #now we need to check if the file exist:
        verify_file_name file_val
        return [utf__process__output_format $opt_name $file_val $output_format]
    }
}

## \internal
# utf__get_file_cmd_with_timestamp
# return remark with file timestamp following command (cmd_name) and the file path.
# \endinternal
proc utf__get_file_cmd_with_timestamp {cmd_name opt_name use_var index_var args_var error_var} {
    upvar $error_var errMsg
    upvar $args_var args
    upvar $index_var i
    upvar $use_var use_opt

    set cmdVal [utf__process__file $opt_name use_opt i args errMsg ValueOnly]
    #Append a modification time to the file in a comment
    set cmd "\# modification time stamp: [file mtime $cmdVal]\n"
    append cmd "$cmd_name {$cmdVal}\n"
    return $cmd
}

## \internal
# utf__process__directory
# \endinternal
proc utf__process__directory {opt_name use_var index_var args_var error_var {output_format Default}} {
    upvar $error_var errMsg
    upvar $args_var args
    upvar $index_var i
    upvar $use_var use_opt
    global UTF_SYMBOLS_DB

    if {$use_opt} {
        # already processed/duplicate command
        append errMsg "-$opt_name "
        exit_usage 1
    } else {
        set curDir $UTF_SYMBOLS_DB(UTF__ZCUI_CWD)
        set use_opt 1
        set path_val [lindex $args [incr i]] 
        set path_val [process_file_or_directory_name $curDir $path_val]
        #now we need to check if the directory exist:
        verify_directory_name path_val
        return [utf__process__output_format $opt_name $path_val $output_format]
    }
}

## \internal
# utf__process__none_neg_int_or_other_value
# The processed argument value could be non negative integer or "$other" value.
# \endinternal
proc utf__process__none_neg_int_or_other_value {opt_name use_var index_var args_var error_var other {output_format Default}} {
    upvar $error_var errMsg
    upvar $args_var args
    upvar $index_var i
    upvar $use_var use_opt

    if {$use_opt} {
        # already processed/duplicate command
        append errMsg "-$opt_name "
        exit_usage 1
    } else {
        set val [string tolower [lindex $args [incr i]]]
        if {$val == [string tolower $other]} {
            set use_opt 1
            return [utf__process__output_format $opt_name $val $output_format]
        }
        set i [incr i -1]
        return [utf__process__none_neg_int $opt_name use_opt i args errMsg $output_format]
    }
}

## \internal
# utf__process__none_neg_int
# \endinternal
proc utf__process__none_neg_int {opt_name use_var index_var args_var error_var {output_format Default}} {
    upvar $error_var errMsg
    upvar $args_var args
    upvar $index_var i
    upvar $use_var use_opt

    if {$use_opt} {
        # already processed/duplicate command
        append errMsg "-$opt_name "
        exit_usage 1
    } else {
        set use_opt 1
        set int_val [lindex $args [incr i]]
        #check that value is a non negative integer
        if {!([string is integer -strict $int_val] && ($int_val >= 0))} {
            append errMsg "$opt_name must be followed by a non-negative number, instead '$int_val' is used!"
            exit_usage 15
        }
        return [utf__process__output_format $opt_name $int_val $output_format]
    }
}

## \internal
# utf__process__pos_int_or_other_value
# The processed argument value could be positive integer or "$other" value.
# \endinternal
proc utf__process__pos_int_or_other_value {opt_name use_var index_var args_var error_var other {output_format Default}} {
    upvar $error_var errMsg
    upvar $args_var args
    upvar $index_var i
    upvar $use_var use_opt

    if {$use_opt} {
        # already processed/duplicate command
        append errMsg "-$opt_name "
        exit_usage 1
    } else {
        set val [string tolower [lindex $args [incr i]]]
        if { $val == [string tolower $other]} {
            set use_opt 1
            return [utf__process__output_format $opt_name $val $output_format]
        }
        set i [incr i -1]
        return [utf__process__pos_int $opt_name use_opt i args errMsg $output_format]
    }
}

## \internal
# utf__process__pos_int
# \endinternal
proc utf__process__pos_int {opt_name use_var index_var args_var error_var {output_format Default}} {
    upvar $error_var errMsg
    upvar $args_var args
    upvar $index_var i
    upvar $use_var use_opt

    if {$use_opt} {
        # already processed/duplicate command
        append errMsg "-$opt_name "
        exit_usage 1
    } else {
        set use_opt 1
        set int_val [lindex $args [incr i]]
        #check that value is a non negative integer
        if {!([string is integer -strict $int_val] && ($int_val > 0))} {
            append errMsg "$opt_name must be followed by a positive number, instead '$int_val' is used!"
            exit_usage 15
        }
        return [utf__process__output_format $opt_name $int_val $output_format]
    }
}

## \internal
# utf__process__pos_double
# \endinternal
proc utf__process__pos_double {opt_name granularity use_var index_var args_var error_var {output_format Default}} {
    upvar $error_var errMsg
    upvar $args_var args
    upvar $index_var i
    upvar $use_var use_opt

    if {$use_opt} {
        # already processed/duplicate command
        append errMsg "-$opt_name "
        exit_usage 1
    } else {
        set use_opt 1
        set double_val [lindex $args [incr i]]
        #check that value is a non negative integer
        if {!([string is double -strict $double_val] && ($double_val > 0))} {
            append errMsg "$opt_name must be followed by a positive number, instead '$double_val' is used!"
            exit_usage 15
        } elseif {[expr {fmod($double_val,$granularity)}] != 0} {
            append errMsg "$opt_name must be a multiple of $granularity, instead '$double_val' is used!"
            exit_usage 15
        }
        return [utf__process__output_format $opt_name $double_val $output_format]
    }
}

## \internal
# utf__process__enum
# \endinternal
proc utf__process__enum {opt_name enum_list use_var index_var args_var error_var {output_format Default}} {
    upvar $error_var errMsg
    upvar $args_var args
    upvar $index_var i
    upvar $use_var use_opt

    if {$use_opt} {
        # already processed/duplicate command
        append errMsg "-$opt_name "
        exit_usage 1
    } else {
        set use_opt 1
        set arg_val [lindex $args [incr i]]
        set arg_value [string tolower $arg_val]

        set lowered_enum_list [list]
        foreach enum_val $enum_list {
            lappend lowered_enum_list [string tolower $enum_val]
        }
        if {[lsearch -exact $lowered_enum_list $arg_value] != -1} {
            return [utf__process__output_format $opt_name $arg_value $output_format]
        } else {
            # the invalid option value is found
            append errMsg "For option -$opt_name \"$arg_val\" "
            exit_usage 15
        }
    }
}

## \internal
# utf__convert_enum_list: converts the list to string in the following format elem1|elem2|elem3...
# returns converted string
# \endinternal
proc utf__convert_enum_list_to_string {enum_list} {
    set str_to_print ""
    foreach enum_val $enum_list {
        append str_to_print "$enum_val|"
    }
    return [string trimright $str_to_print "|"]
}

## \internal
# utf__process__param: handles parameters of the form 
# "param1=<val1>,param2=<val2>,..." 
# or
# "{param1 = <val1>, param2=<val2>, ...}"
# \endinternal
proc utf__process__param {opt_name use_var index_var args_var param_var error_var {enum_list {}}} {
    upvar $error_var errMsg
    upvar $args_var args
    upvar $index_var i
    upvar $use_var use_opt
    upvar $param_var param

    if {$use_opt} {
        # already processed/duplicate command
        append errMsg "-$opt_name "
        exit_usage 1
    } else {
        set use_opt 1
        set check_param_names [expr [llength $enum_list] > 0]
        if {$check_param_names} {
            set lowered_enum_list [list]
            foreach enum_val $enum_list {
                lappend lowered_enum_list [string tolower $enum_val]
            }
        }
        set next_val [lindex $args [incr i]]
        set param_pairs_list [split $next_val ,]
        foreach param_pair $param_pairs_list {
            set vals [split $param_pair =]
            set param_name [lindex $vals 0]
            set trimmed_name [string trim [string tolower $param_name]]
            if {$check_param_names && [lsearch -exact $lowered_enum_list $trimmed_name] == -1} {
                # the invalid param_name is found
                append errMsg "\"$opt_name\" parameter should be one of [utf__convert_enum_list_to_string $enum_list] while using \"$opt_name $param_name\"." 
                exit_usage 15
            }
            set param_val [lindex $vals 1]
            set trimmed_val [string trim $param_val]
            set param($trimmed_name) $trimmed_val
        }
        return
    }
}

## \internal
# utf__process__enum__list
# \endinternal
proc utf__process__enum__list {opt_name enum_list use_var index_var args_var error_var} {
    upvar $error_var errMsg
    upvar $args_var args
    upvar $index_var i
    upvar $use_var use_opt

    if {$use_opt} {
        # already processed/duplicate command
        append errMsg "-$opt_name "
        exit_usage 1
    } else {
        set use_opt 1
        set arg_list [lindex $args [incr i]]

        set nl [llength $arg_list]
        if {$nl < 1} {
            append errMsg " -$opt_name "
            exit_usage 7
        }

        set lowered_enum_list [list]
        foreach enum_val $enum_list {
            lappend lowered_enum_list [string tolower $enum_val]
        }

        set result_list -$opt_name

        set lowered_arg_list [list]
        foreach arg_value $arg_list {
            set arg_value [string tolower $arg_value]
            lappend lowered_arg_list $arg_value
            if {[lsearch -exact $lowered_enum_list $arg_value] == -1} {
                # An invalid option value is found
                append errMsg "For option -$opt_name \"$arg_value\" "
                exit_usage 15
            }
        }

        ;# Just as with utf__process__list, 
        ;# "return [utf__process__output_format $lowered_arg_list $output_format]" does not work.

        lappend result_list $lowered_arg_list
        return $result_list
    }
}

## \internal
# extract enum translation according to enum translation hash table.
# \endinternal
proc utf__process__enum__translation {enum_val enum_translation_arr index_var args_var error_var} {
    upvar $enum_translation_arr t_arr
    upvar $error_var errMsg
    upvar $args_var args
    upvar $index_var i

    set e_val [string tolower $enum_val]
    #Check is enum value exist in the translation hash, if not issue and error:
    if {![info exists t_arr($e_val)]} {
        append errMsg "Invalid enum value $enum_val!"
        append errMsg " Please use one of the following:\n"
        foreach {key value} [array get t_arr] {
            append errMsg "$value| "
        }
        exit_usage 24
    }
    return $t_arr($e_val)
}

## \internal
# transform all appearances of -<opt_name>=<opt_val> to be
# in the standard format: -<opt_name> <opt_val>
# in args_var with argc number of elements
# \endinternal
proc utf__replace_equal_by_space_in_args { args_var argc_var } {
    upvar $args_var args
    upvar $argc_var argc

    set new_argc 0
    set i 0
    while {$i < $argc} { 
        set arg [lindex $args $i]
        # check if -<opt_name>= 
        if {[string match "-*=*" $arg] == 1} {
            set new_pair [split $arg =]
            lappend new_args [lindex $new_pair 0]
            incr new_argc
            #check there is something after =
            set sec_item [lindex $new_pair 1]
            if {$sec_item != ""} {
                lappend new_args $sec_item
                incr new_argc
            }
        } else { 
            if {[string match "=*" $arg] == 1} {
                set new_item [string trimleft $arg "="]
                if {$new_item != ""} {
                    lappend new_args $new_item
                    incr new_argc
                }
            } else {
                lappend new_args $arg
                incr new_argc
            }
        }
        incr i
    }
    set args $new_args
    set argc $new_argc
}

##\internal
# (Internal) Proc for quoting a string to be written to a relevant config tcl file.
# \endinternal
proc utf_quote { str } {
    writeConfig $str
    writeConfig "\n"
}

## \internal
# utf__in_converged_flow 
# Returns 1 if in converged flow
# Returns 0 otherwise
# \endinternal
proc utf__in_converged_flow {} {
    global UTF_SYMBOLS_DB
    if { [info exists UTF_SYMBOLS_DB(CONVERGED_QCOM_FLOW)] && $UTF_SYMBOLS_DB(CONVERGED_QCOM_FLOW) } {
        return 1
    } else {
        return 0
    }
}

##\internal
# This proc removes an element from list by index 
# \endinternal
proc utf__remove_from_list_by_index {lst_arg idx} {
    upvar $lst_arg lst
    if {$idx != -1} {
        set lst [lreplace $lst $idx $idx]
    } 
}

##\internal
# This proc removes from list all elements from which match the prefix string 
# \endinternal
proc utf__remove_all_elems_from_list_by_prefix {lst_arg prefix_str} {
    upvar $lst_arg lst
    set idx_list [lsearch -regexp -all $lst $prefix_str]
    set reverted_idx_list [list]
    for { set i [llength $idx_list]} {[incr i -1]>=0} {} {
        lappend reverted_idx_list [lindex $idx_list $i]
    }
    foreach idx $reverted_idx_list {
        utf__remove_from_list_by_index lst $idx
    }
}

##\internal
# This proc replaces an element in the list which its prefix matches the prefix string if such exist.
# a new element with the same prefix and the new value is then appended to the list.
# \endinternal
proc utf__replace_or_create_element_from_list_by_prefix {lst_arg prefix_str new_value} {
    upvar $lst_arg lst
    set new_elem "$prefix_str $new_value"
    set idx [lsearch $lst "$prefix_str*"]
    if {$idx != -1} {
        lset lst $idx $new_elem
    } else {
        lappend lst $new_elem
    }
}

# This proc returns list element value. The element found in a list by it's prefix
# If there is no element with such prefix in list, "" is returned
proc utf__get_list_element_value {lst_arg prefix_str} {
    upvar $lst_arg lst
    set idx [lsearch $lst "$prefix_str *"]
    if {$idx == -1} {
        return ""
    } 
    set elem [lindex $lst $idx]
    set vals [split $elem " "]
    set val [lindex $vals 2]
    return $val
}

## \internal
# utf__create_config_file_full_path
# \endinternal
proc utf__create_config_file_full_path {name {use_wk_dir false}} {
    if {$use_wk_dir} {
        set baseDir $::env(UTF_GENERATE_DIR)
    } else {
        set baseDir $::env(UTF_DUMP_DIR)
    }
    set result "$baseDir/$name"
    return $result
}

##\internal
# This proc appends or set a value in an array according to a key.
# if key exists it appends the value by this key, otherwise it set the value by
# this key.
# \endinternal
proc utf__array_append_or_set {ar_arg k v} {
    upvar $ar_arg ar
    if {[info exists ar($k)]} {
        append ar($k) $v
    } else {
        set ar($k) $v
    }
}



##\internal
# add ATE utillity to all tools.
# \endinternal
# User should set SNPS_VCS_INTERNAL_CPP_UTF_TRAN to 0 to use the tcl mechanism
# SNPS_VCS_ATE_CPP_FRAMEWORK_INTERNAL_ is used to activate the cpp framework
# see bin/utftran - activates the preloaders
if { [info exists ::env(SNPS_VCS_INTERNAL_CPP_UTF_TRAN)] } {
    if { $::env(SNPS_VCS_INTERNAL_CPP_UTF_TRAN) == 0 } {
        source "$UTF_PATH/ATE_common.tcl"
    }
} elseif { ![info exists ::env(SNPS_VCS_ATE_CPP_FRAMEWORK_INTERNAL_)] } {
    source "$UTF_PATH/ATE_common.tcl"
}


proc utf__evaluate_generated_commands {args} {
    global UTF__GENERATED_CMDS
    foreach cmd $UTF__GENERATED_CMDS {
        eval $cmd
    }
}

proc utf__evaluate_default_generated_commands {args} {
    global UTF__DEFAULT_GENERATED_CMDS
    foreach cmd $UTF__DEFAULT_GENERATED_CMDS {
        eval $cmd
    }
}

proc utf__include_cpp_translator_config {config_file} {
    set utfDumpDir $::env(UTF_DUMP_DIR)
    set file_path [file join $utfDumpDir $config_file]
    if {[file exists $file_path] == 1} {
        writeConfig "source \[file join \[file dirname \[info script\]\] ${config_file}\]"
    } else {
        writeConfig "# unable to source $config_file"
    }
}

proc utf__get_cpp_translator_include_target_config_file_cmd {file_prefix target} {
    set utfDumpDir $::env(UTF_DUMP_DIR)
    set config_file ${file_prefix}_config_target_${target}.tcl
    set file_path [file join $utfDumpDir $config_file]
    if {[file exists $file_path] == 1} {
        return "source \[file join \[file dirname \[info script\]\] ${config_file}\]"
    } else {
        return "# unable to source $config_file"
    }
}

proc compile {args} {
    compile_macro_wrapper utf__internal_compile {*}$args
}

proc utf__internal_compile {args} {
}

proc debug {args} {
    debug_macro_wrapper utf__internal_debug {*}$args
}

proc utf__internal_debug {args} {
    set errMsg "\n"
    global BACKWARD_COMPATIBILITY_CMDS
    set use_all 0
    if {$BACKWARD_COMPATIBILITY_CMDS(DEBUG)} {
        utf__debug {*}$args
    }
}

proc utf__get_cmd_file_line_number {frame_number utf_file line_no} {
    upvar $utf_file file_name
    upvar $line_no line_number
    for {set i $frame_number} {$i >= 1} {incr i -1} {
        set frame_info [info frame $i]
        set frame_type [dict get $frame_info type]
        if {$frame_type eq "source"} {
            set file_name [dict get $frame_info file]
            set line_number [dict get $frame_info line] 
            return
        }
    }
}

proc force_dyn {args} {

    if { [utf__in_converged_flow] } {
        set translationResult [utf__internal_force_dyn {*}$args]
        if {$translationResult == 1} {
            return
        } else {
            error "force_dyn commands must be replaced by zforce commands"
        }
    } else {
        __tl_wrapped_force_dyn {*}$args
    }

}

proc utf__internal_force_dyn {args} {
    set translateOk 1

    set argc [llength $args]
    set zforceCmd zforce
    set objects [list]

    set i 0
    while { $i < $argc} {
        set arg [lindex $args $i]
        switch -exact -- $arg {
            -fnmatch -
            -pin -
            -pin_file -
            -rtlname -
            -rtlname_file -
            -wire -
            -wire_file -
            -quiet -
            -sv_compatible -
            -probe_forced -
            -no_probe_forced {
            }
            -warn_on_clock_tree -
            -source_dve -
            -release_comb_auto -
            -hier_sep -
            -type -
            -object_not_found -
            -enable_dve {
                incr i
            }
            default {
                lappend objects $arg
            }
        }
        incr i
    }

    set i 0
    while { $i < $argc && $translateOk == 1} {
        set arg [lindex $args $i]
        switch -exact -- $arg {
            -fnmatch {
                set zforceCmd "$zforceCmd $arg"
            }
            -object_not_found {
                set j [expr $i + 1]
                if {$j < $argc} {
                    set nextArg [lindex $args $j]
                    set zforceCmd "$zforceCmd $arg {$nextArg}"
                    incr i
                } else {
                    set translateOk 0
                }
            }
            -pin -
            -pin_file -
            -rtlname -
            -rtlname_file -
            -wire -
            -wire_file {
                if { [llength $objects] == 1 } {
                    set zforceCmd "$zforceCmd $arg $objects"
                } else {
                    set zforceCmd "$zforceCmd $arg {$objects}"
                }
            }
            -warn_on_clock_tree -
            -source_dve -
            -release_comb_auto -
            -hier_sep -
            -enable_dve {
                # non mappable option with one value
                set translateOk 0
                incr i
            }
            -quiet -
            -sv_compatible -
            -no_probe_forced {
                # non mappable option without value
                set translateOk 0
            }
            -type {
                set j [expr $i + 1]
                if {$j < $argc} {
                    set nextArg [lindex $args $j]
                    if { [string tolower $nextArg] == "global" } {
                        # silently skipped
                    } else {
                        set translateOk 0
                    }
                    incr i
                } else {
                    set translateOk 0
                }
            }
            -probe_forced {
                # silently skipped
            }
            default {
                # object list item
            }
        }
        incr i
    }

    if {$translateOk == 1} {
        eval "$zforceCmd"
    }

    return $translateOk
}

