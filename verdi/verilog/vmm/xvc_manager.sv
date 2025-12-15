
class xvc_manager;

   vmm_log    log;
   vmm_log    trace;

   vmm_notify notify;

   protected xvc_xactor xvcQ[$];

   extern function new(string inst = "Main");

   extern function bit add_xvc(xvc_xactor xvc);
   extern function bit remove_xvc(xvc_xactor xvc);

   extern function bit split(string     command,
                             ref string argv[]);

endclass: xvc_manager


function xvc_manager::new(string inst);
endfunction: new
   

function bit xvc_manager::add_xvc(xvc_xactor xvc);
endfunction: add_xvc
      

function bit xvc_manager::remove_xvc(xvc_xactor xvc);
endfunction: remove_xvc


function bit xvc_manager::split(string     command,
                                ref string argv[]);
endfunction: split
