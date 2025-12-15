

class dut_name_test_base extends vmm_test;
  
  dut_name_tb_env env;
  if_name_subenv if_name;
  ral_block_dut_name ral_model;

  function new(string name="");
    super.new(name);
  endfunction

  virtual function void configure_ph();
     bit is_set;
     $cast(env, vmm_opts::get_object_obj(is_set,this,"env"));
     if_name = env.if_name;
     ral_model = env.ral_model;

     //todo if if_name == null
  endfunction

  virtual task run_ph();
     do_run();
  endtask

  virtual task do_run();
    //to be overridden
  endtask

endclass

