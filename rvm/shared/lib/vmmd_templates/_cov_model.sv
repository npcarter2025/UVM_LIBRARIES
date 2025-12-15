class if_name_cov_model extends vmm_object;
   if_name_trans if_name_tr;
   `vmm_tlm_analysis_export(_if_name)
   vmm_tlm_analysis_export_if_name  #(if_name_cov_model, if_name_trans) if_name_export 
       = new(this, "if_name_an_port", 10, 0);

   covergroup cg_if_name;
      cp_kind        : coverpoint if_name_tr.kind;
      cp_task_args     : coverpoint if_name_tr.task_args;
      cc_if_name_trans   : cross cp_kind, cp_task_args;
   endgroup

   function new(string name = "", vmm_object parent = null, vmm_tlm_analysis_port_base#(if_name_trans) an_port);
      super.new(parent, name);
      cg_if_name = new;
      an_port.tlm_bind(if_name_export);
   endfunction

   virtual function void write_if_name(int id=-1, if_name_trans tr);
     this.if_name_tr = tr;
     cg_if_name.sample();
   endfunction

endclass

