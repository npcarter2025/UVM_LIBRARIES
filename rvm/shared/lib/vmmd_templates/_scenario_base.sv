
class dut_name_scenario_base extends vmm_ms_scenario;

  dut_name_tb_env env;
  if_name_subenv if_name;
  ral_block_dut_name ral_model;

  function new(vmm_ms_scenario parent=null);
     bit is_set;
     super.new(parent);
     this.set_object_name("dut_name_scenario");
     $cast(env, vmm_opts::get_object_obj(is_set,this,"env"));
     if_name = env.if_name;
     //todo if_name if_name == null
  endfunction

  virtual task do_run();
    //should be overridden 
  endtask

  virtual task execute(ref int n);
    do_run();
  endtask

endclass

