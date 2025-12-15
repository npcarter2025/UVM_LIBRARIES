
`include "vmm.sv"
`include "vmmd_macros.sv"
`include "dut_name_macros.sv"
`include "if_name_subenv.sv"
`include "dut_name_scenario_base.sv"
`include "dut_name_test_base.sv"
`include "dut_name_tests.incl"
`include "ral_dut_name.sv"

program dut_name_tb;
  
  if_name_subenv       if_name;
  if_name_port_wrapper if_name_port;
  dut_name_ral_env     ral_env;

  initial begin
    if_name = new("if_name");
    if_name_port = new("if_name_port", xmr_path_to_inst);
    ral_env = new("dut_name_ral_env");
    vmm_opts::set_object("%*:if_name", if_name);
    vmm_opts::set_object("%*:ral_model", ral_env.ral_model);
    vmm_opts::set_object("%if_name:if_name_drvr:if_name_port", if_name_port);
    vmm_simulation::run_tests();
  end
endprogram

