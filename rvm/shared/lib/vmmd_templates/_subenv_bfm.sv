`include "if_name_trans.sv"
// `include "if_name_port_wrapper.sv"
`include "if_name_driver.sv"
`include "if_name_cov_model.sv"
`include "if_name_ral_xactor.sv"

class if_name_subenv extends vmm_group;
  if_name_trans_channel   if_name_chan;
  if_name_cov_model       if_name_cov;
  if_name_driver          if_name_drv;
  if_name_ral_xactor      if_name_ral_xact;

  function new(string name = "", vmm_group parent=null);
     super.new("if_name_subenv", name, parent);
  endfunction

  virtual function void build_ph();
      if_name_chan = new("if_name_chan", "if_name_chan");
      if_name_drv  = new("if_name_drvr", this);
      if_name_cov  = new("if_name_cov", , if_name_drv.analysis_port);
      if_name_ral_xact = new("if_name_ral_xact");
      if_name_ral_xact.set_parent_object(this);
  endfunction

  virtual function void connect_ph();
      if_name_drv.chan = if_name_chan;
  endfunction

   virtual task if_name_taskName(TaskArgs);
      if_name_trans tr = new;
      tr.task_args = task_args;
      tr.kind = if_name_trans::if_name_taskName;
      if_name_chan.put(tr);
   endtask /*TASKNAME*/

   task do_random(if_name_trans if_name_tr=null);
      if (if_name_tr == null) begin
         if_name_trans tr = new; void'(tr.randomize());
         if_name_chan.put(tr);
      end
      else  if_name_chan.put(if_name_tr);
   endtask

endclass

