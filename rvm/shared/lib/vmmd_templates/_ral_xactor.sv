
class if_name_ral_xactor extends vmm_rw_xactor;

   if_name_trans_channel chan;

   function new(string name);
     super.new("if_name_ral_xactor", name);
   endfunction

   virtual task execute_single(vmm_rw_access tr);
     //TODO - Based on tr.kind as READ / WRITE
     //       Corresponding mapping kind of if_name_trans will be set
     //       and the transaction put in the channel
   endtask

  virtual function void start_of_sim_ph();
     this.start_xactor();
  endfunction

endclass

 
