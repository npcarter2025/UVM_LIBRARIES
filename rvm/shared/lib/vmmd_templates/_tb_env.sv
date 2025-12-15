`include "vmm.sv"
`include "vmm_ral.sv"
`include "ral_dut_name.sv"
`include "if_name_subenv.sv"

class dut_name_tb_env extends vmm_group;
    vmm_ral_access ral;
    ral_block_dut_name ral_model;
    if_name_subenv if_name;

   function new(string inst="", vmm_group parent=null);
      super.new("dut_name_tb_env", inst, parent);
      this.ral = new;
      ral_model = new();
      this.ral.set_model(ral_model);
   endfunction

   virtual function void build_ph();
     if_name = new("if_name", this);
   endfunction

   virtual function void connect_ph();
     bit is_set;
      //Domain name should be added if exists
     ral.add_xactor(if_name.if_name_ral_xact);
   endfunction

   task automatic reset_ph();
      `vmm_note(log, "Starting Reset...");
      fork
        //Call Reset tasks here
      join
      `vmm_note(log, "Reset done successfully...");
   endtask

endclass

