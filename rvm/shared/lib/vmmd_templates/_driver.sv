
class if_name_driver_callbacks extends vmm_xactor_callbacks;
   virtual task post_trans(if_name_trans tr);
   endtask
endclass

class if_name_driver extends vmm_xactor;
  virtual if_name vif;
  if_name_port_wrapper if_name_port;
  if_name_trans_channel chan;
  vmm_tlm_analysis_port#(if_name_driver, if_name_trans) analysis_port;

  function new(string inst="", vmm_group parent=null);
     super.new("if_name_driver", inst, , parent);
     analysis_port = new(this, {get_object_name(), "_an_port"});
  endfunction

  virtual function void connect_ph();
   bit is_set;
       if ($cast(if_name_port, vmm_opts::get_object_obj(is_set,this,"if_name_port"))) begin
          if (if_name_port!= null) begin
           this.vif = if_name_port.iport;
          end
          else
           `vmm_fatal(log, "Virtual port wrapper not initialized");
       end
  endfunction

  virtual function void start_of_sim_ph();
    if (chan == null) `vmm_fatal(log, "if_name_chan is null");
  endfunction

  task main();
    if_name_trans tr;
    super.main();
    forever begin
       chan.peek(tr);
       wait_if_stopped();
       case (tr.kind)
          if_name_trans::taskName: vif.taskName(tr.task_args);
          default: `vmm_error(log, "Unknown task call");
       endcase
       chan.get(tr);
       this.analysis_port.write(tr);
    end
  endtask

endclass

