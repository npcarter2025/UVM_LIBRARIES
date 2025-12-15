class vmm_broadcast extends `VMM_XACTOR;

      typedef enum {AFAP = 1,
                    ALAP = 2} bcast_mode_e;
   
   function new(string      name,
                string      inst,
                vmm_channel source,
                bit         use_references = 1,
                int         mode           = AFAP);
   endfunction : new
   
   
   virtual task broadcast_mode(bcast_mode_e mode);
   endtask : broadcast_mode
   
   
   virtual function int     new_output(vmm_channel channel,
                                       logic use_references = 1'bx);
   endfunction : new_output

   virtual function void bcast_on(int unsigned output_id);
   endfunction: bcast_on   

   virtual function void bcast_off(int unsigned output_id);
   endfunction: bcast_off

   local function void bcast_on_off(int     channel_id,
                                    int     on_off);
   endfunction: bcast_on_off
   
   
   virtual protected function bit add_to_output(int unsigned decision_id,
                                             int unsigned output_id,
                                             vmm_channel       channel,
                                             vmm_data          obj);
   endfunction : add_to_output
   
   
   virtual function void start_xactor();
   endfunction : start_xactor
   
   
   virtual function void stop_xactor();
   endfunction : stop_xactor
   
   
   virtual function void reset_xactor(reset_e rst_typ = SOFT_RST);
   endfunction : reset_xactor
   
   
   protected virtual task main();
   endtask : main

endclass : vmm_broadcast 
