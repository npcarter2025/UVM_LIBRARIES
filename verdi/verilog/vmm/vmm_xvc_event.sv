typedef class vmm_xvc_event;
typedef class xvc_xactor;
typedef class vmm_xvc_scenario;
typedef class vmm_xvc_manager;

class vmm_xvc_event_all;
   string     idQ[$];
   int        ev_idQ[$];
   vmm_notify notifyQ[$]; //these handles are computed at run-time from idQ
 
   vmm_xvc_manager xvc_mgr;                     
   vmm_xvc_scenario sc;
   vmm_log log;

   function bit split(string     command,
                      string     splt,
                      ref string tok[$]);
   endfunction: split


   task get_event_handles();
   endtask: get_event_handles

   task wait_for();
   endtask: wait_for
  
   function new(string s, vmm_xvc_manager xvcm, vmm_xvc_scenario sc, vmm_log log) ;
   endfunction: new

endclass: vmm_xvc_event_all

class vmm_xvc_event_any_all extends vmm_xvc_event;
   vmm_xvc_event_all idQ[$];


   virtual task init();
   endtask: init
   
   virtual task wait_for();
   endtask: wait_for

   function new(int id, 
                string descr, 
                string map_str,
                bit is_global, 
                bit is_oneshot, 
                vmm_log log, 
                vmm_notify notify,
                vmm_xvc_scenario sc,
                vmm_xvc_manager xvcm);
   endfunction: new

endclass: vmm_xvc_event_any_all


class vmm_xvc_event_local;
  int id;
  xvc_xactor xvc;
   
  task wait_for() ;
  endtask: wait_for

  function new(xvc_xactor xvc, int id);
  endfunction: new

endclass: vmm_xvc_event_local

class vmm_xvc_event;
   int id;
   bit is_global;  //1 if this is global
   bit is_oneshot; //1 if this is oneshot 
   string descr;
   vmm_log    log;
   vmm_notify notify;
   vmm_xvc_scenario sc;
   vmm_xvc_manager xvc_mgr;                     


   virtual task init();
   endtask: init

   virtual task wait_for();
   endtask: wait_for

   virtual task indicate();
   endtask: indicate

   virtual task start();
   endtask: start

   virtual task terminate();
   endtask: terminate

   function new(int id, 
                string descr, 
                bit is_global, 
                bit is_oneshot, 
                vmm_log log, 
                vmm_notify notify,
                vmm_xvc_scenario sc,
                vmm_xvc_manager xvcm);
   endfunction: new
endclass: vmm_xvc_event

class vmm_xvc_event_mapped extends vmm_xvc_event;
   vmm_xvc_event_local xvcQ[$];  

   virtual task wait_for();
   endtask: wait_for

   function new(int id, 
                string descr, 
                bit is_global, 
                bit is_oneshot, 
                vmm_log log, 
                vmm_notify notify,
                vmm_xvc_scenario sc,
                vmm_xvc_manager xvcm);
   endfunction: new

endclass: vmm_xvc_event_mapped

