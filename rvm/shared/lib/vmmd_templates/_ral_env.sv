
class dut_name_ral_env extends vmm_group;
   ral_sys_dut_name ral_model;
   vmm_ral_access ral;

   function new(string name = "", vmm_group parent=null);
      super.new("dut_name_ral_env", name, parent);
      this.ral = new;
      ral_model = new();
      this.ral.set_model(ral_model);
   endfunction

   virtual function void connect_ph();
     bit is_set;
     if_name_subenv if_name;
     $cast(if_name, vmm_opts::get_object_obj(is_set,this,"if_name"));
     this.ral.add_xactor(if_name.if_name_ral_xact);
      //Domain name should be added if exists
   endfunction
   
endclass
