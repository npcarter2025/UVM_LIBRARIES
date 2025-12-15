virtual class vmm_xactor_callbacks;
endclass

class vmm_xactor;
   vmm_log  log;

   int stream_id;

   vmm_notify notify;
   typedef enum int {XACTOR_IDLE = 999990,
                     XACTOR_BUSY,
                     XACTOR_STARTED,
                     XACTOR_STOPPED,
                     XACTOR_RESET} notifications_e;

   typedef enum int {SOFT_RST,
                     PROTOCOL_RST,
                     FIRM_RST,
                     HARD_RST} reset_e;


   protected vmm_xactor_callbacks callbacks[$];

   function new(string name,
	    	string inst,
		int    stream_id = -1);
   endfunction: new

   virtual function string get_name();
   endfunction:get_name

   virtual function string get_instance();
   endfunction: get_instance

   virtual function void start_xactor();
   endfunction: start_xactor

   virtual function void stop_xactor();
   endfunction: stop_xactor

   virtual function void reset_xactor(reset_e rst_typ = SOFT_RST);
   endfunction: reset_xactor

   virtual function void save_rng_state();
   endfunction: save_rng_state

   virtual function void restore_rng_state();
   endfunction: restore_rng_state

   virtual function void xactor_status(string prefix = "");
   endfunction: xactor_status

   virtual protected task main();
   endtask: main

   protected task wait_if_stopped();
   endtask: wait_if_stopped

   protected task wait_if_stopped_or_empty(vmm_channel chan);
   endtask: wait_if_stopped_or_empty

   virtual function void prepend_callback(vmm_xactor_callbacks cb);
   endfunction: prepend_callback

   virtual function void append_callback(vmm_xactor_callbacks cb);
   endfunction: append_callback

   virtual function void unregister_callback(vmm_xactor_callbacks cb);
   endfunction: unregister_callback
endclass
