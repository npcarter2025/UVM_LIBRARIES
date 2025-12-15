class vmm_env;
   vmm_log log;

   vmm_notify notify;
   typedef enum int unsigned {GEN_CFG = 1,
                              BUILD,
                              RESET_DUT,
                              CFG_DUT,
                              START,
                              RESTART,
                              WAIT_FOR_END,
                              STOP,
                              CLEANUP,
                              REPORT} notifications_e;

   event end_test;

   function new(string name = "Verif Env");
   endfunction: new


   task run();
   endtask: run


   task pre_test();
   endtask: pre_test


   virtual function void gen_cfg();
   endfunction: gen_cfg


   virtual function void build();
   endfunction: build


   virtual task reset_dut();
   endtask: reset_dut


   virtual task cfg_dut();
   endtask: cfg_dut


   virtual task start();
   endtask: start


   virtual task wait_for_end();
   endtask: wait_for_end

   virtual task stop();
   endtask: stop

   virtual task cleanup();
   endtask: cleanup


   virtual task restart(bit reconfig = 0);
   endtask: restart


   virtual task report();
   endtask: report
   
   virtual protected function void save_rng_state();
   endfunction: save_rng_state


   virtual protected function void restore_rng_state();
   endfunction: restore_rng_state
endclass
