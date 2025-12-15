import "DPI" function int vmm_xvc_get_next_cmd(output int argc,
                                               output string argv_array[0:99],
                                               output string testfile,
                                               output string linec,
                                               output string errmsg);

import "DPI" function void vmm_xvc_tcl_execute_file(string filename);



`include "vmm_xvc_event.sv"
typedef class vmm_xvc_scenario;
typedef class vmm_xvc_stop_on_event;
class vmm_xvc_manager extends xvc_manager;

   /*local*/ vmm_xvc_event      events[*];

   extern function new(string name = "VMM XVC Manager");
   extern task run(string testfile);



   extern /*local*/ function vmm_xvc_scenario lookup_scenario(string name);


endclass: vmm_xvc_manager


class vmm_xvc_action_block;

    xvc_action       action;
    string           descr;
    xvc_xactor       xvc;
    vmm_xvc_scenario sc;
    vmm_xvc_manager  xvc_mgr;
    int              wait_id; //-1 if there is nothing to wait on
    int              emitQ[$];

    bit is_interrupt;
    bit is_interrupt_oneshot;


    extern task emit();
    extern task wait_for();
    extern function void terminate();
    extern function void set_emit(ref string emit_ids[$]);
    extern function void set_wait(string wait_str);
endclass: vmm_xvc_action_block


class vmm_xvc_stop_on_event;
  
   int    count;      //no. of occurences to wait before stopping
   int    immediate;  //1 if immediate termination, 0 if wait until scn end
   string fname;      //fname where cmd was seen
   int    linec;      //lineno. where cmd was seen
  
   extern function new(int    count,
                       int    immediate,
                       string fname,
                       int    linec);
endclass: vmm_xvc_stop_on_event


class vmm_xvc_scenario;
   static vmm_log log = new("vmm_xvc_scenario", "class");
   
   string name;
   string descr;

   string testfile;
   int linec;

   vmm_notify notify;
   vmm_xvc_event events[*];

   vmm_xvc_action_block actionQ[$];

   typedef enum {STARTED, DONE} notify_e;

   extern function new(string name);
endclass: vmm_xvc_scenario






function vmm_xvc_scenario::new(string name);
endfunction: new





function vmm_xvc_manager::new(string name);
endfunction: new


task vmm_xvc_manager::run(string testfile);
endtask: run



task vmm_xvc_action_block::wait_for();
endtask: wait_for


function void vmm_xvc_action_block::terminate();
endfunction: terminate


function void vmm_xvc_action_block::set_emit(ref string emit_ids[$]);
endfunction: set_emit


function void vmm_xvc_action_block::set_wait(string wait_str);
endfunction: set_wait

    


function vmm_xvc_stop_on_event::new(int    count,
                                    int    immediate,
                                    string fname,
                                    int    linec);
endfunction: new


function vmm_xvc_scenario vmm_xvc_manager::lookup_scenario(string name);
endfunction: lookup_scenario

