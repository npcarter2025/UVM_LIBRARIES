class vmm_scheduler_election;
   int     instance_id;
   int unsigned election_id;

   int unsigned      n_sources;   
   vmm_channel       sources[$];
   int unsigned      ids[$];
   int unsigned      id_history[$];
   vmm_data          obj_history[$];
   int unsigned      next_idx;

   rand int unsigned source_idx;
   rand int unsigned obj_offset;

   constraint vmm_scheduler_election_valid;

   constraint default_round_robin;
endclass


class vmm_scheduler extends `VMM_XACTOR;

   vmm_scheduler_election randomized_sched;
   
   protected vmm_channel out_chan;

 

   function new(string       name,
                string       inst,
                vmm_channel  destination,
                int          instance_id = -1);
   endfunction : new
   
   
   virtual function int     new_source(vmm_channel channel);
    endfunction : new_source
   
   
   virtual task sched_from_input(int     channel_id,
                                 int     on_off);
   endtask : sched_from_input
   
   
   virtual protected task schedule(output vmm_data obj,
                                                input  vmm_channel sources[$],
                                                input  int unsigned input_ids[$]);
   endtask : schedule
   
   
   virtual protected task get_object( output vmm_data obj,
                                               input vmm_channel source,
                                               input int unsigned    input_id,
                                               input int     offset);
   endtask : get_object
   
   
   virtual function void start_xactor();
   endfunction : start_xactor
   
   
   virtual function void stop_xactor();
   endfunction : stop_xactor
   
   
   virtual function void reset_xactor(reset_e rst_typ = SOFT_RST);
   endfunction
   
   
   protected virtual task main();
   endtask
   
   
endclass
   
