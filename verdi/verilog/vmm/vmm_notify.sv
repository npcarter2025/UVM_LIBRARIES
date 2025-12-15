typedef class vmm_data;
typedef class vmm_log;

virtual class vmm_notification;
   virtual task indicate(ref vmm_data status);
   endtask

   virtual task reset();
   endtask
endclass


class vmm_notification_config;
   event      the_event;	
   bit        the_event_bit; 
   time       stamp;
   int        n_waiting_for;
   event      reset;
   event      abort;
   vmm_notification watch;
   int unsigned     trig_mode;
   vmm_data         status;
endclass


class vmm_notify;
   vmm_log log;

   typedef enum int {ONE_SHOT = 2,
                     BLAST    = 3,
                     ON_OFF   = 5} sync_e;

   typedef enum bit {SOFT,
                     HARD} reset_e;
 


   function new(vmm_log log);
   endfunction

   virtual function void display(string prefix = "");
   endfunction

   virtual function string psdisplay(string prefix = "");
   endfunction: psdisplay

      
   virtual function vmm_notify copy(vmm_notify to = null);
   endfunction : copy

      
   virtual function int configure(int notification_id = -1,
        			  sync_e sync = ONE_SHOT);
   endfunction: configure   

      
   virtual function int is_configured(int notification_id);
   endfunction: is_configured


   virtual function bit is_on(int notification_id);
   endfunction: is_on

      
   virtual task wait_for(int notification_id);
   endtask: wait_for

   virtual task wait_for_off(int notification_id);
   endtask: wait_for_off

   virtual function bit is_waited_for(int notification_id);
   endfunction: is_waited_for

      
   virtual function void terminated(int notification_id);
   endfunction: terminated 

   virtual function vmm_data status(int notification_id);
   endfunction: status

   virtual function time timestamp(int notification_id);
   endfunction: timestamp

   virtual function void indicate(int notification_id,
	            		  vmm_data status = null);
   endfunction: indicate

   virtual function void set_notification(int          notification_id,
    				          vmm_notification ntfy = null);
   endfunction: set_notification

      
   virtual function vmm_notification get_notification(int notification_id);
   endfunction: get_notification


   virtual function void reset(int     notification_id = -1,
                               reset_e rst_typ         = SOFT);
   endfunction: reset

endclass
