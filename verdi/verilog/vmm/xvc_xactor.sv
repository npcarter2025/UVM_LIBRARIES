typedef class xvc_action_channel;

class xvc_xactor extends `VMM_XACTOR;

   vmm_log trace;

   xvc_action_channel action_chan;
   xvc_action_channel interrupt_chan;
   
   protected vmm_channel exec_chan;
   protected vmm_xactor  xactors[];


   extern function new(string             name,
                       string             inst,
                       int                stream_id = -1,
                       xvc_action_channel action_chan = null,
                       xvc_action_channel interrupt_chan = null);

   extern function void add_action(xvc_action action);
   extern function xvc_action parse(string argv[]);

   extern virtual function void start_xactor();
   extern virtual function void stop_xactor();
   extern virtual function void reset_xactor(reset_e rst_typ = SOFT_RST);

   extern virtual function void xactor_status(string prefix = "");

   extern virtual task main();

   extern task wait_if_interrupted();


   extern virtual function void save_rng_state();
   extern virtual function void restore_rng_state();
endclass: xvc_xactor


function xvc_xactor::new(string             name,
                         string             inst,
                         int                stream_id,
                         xvc_action_channel action_chan,
                         xvc_action_channel interrupt_chan);
endfunction: new


function void xvc_xactor::add_action(xvc_action action);
endfunction: add_action


function xvc_action xvc_xactor::parse(string argv[]);
endfunction: parse


function void xvc_xactor::start_xactor();
endfunction: start_xactor


function void xvc_xactor::stop_xactor();
endfunction: stop_xactor


function void xvc_xactor::reset_xactor(reset_e rst_typ);
endfunction: reset_xactor


function void xvc_xactor::xactor_status(string prefix);
endfunction: xactor_status


task xvc_xactor::main();
endtask: main


        


task xvc_xactor::wait_if_interrupted();
endtask: wait_if_interrupted



function void xvc_xactor::save_rng_state();
endfunction: save_rng_state


function void xvc_xactor::restore_rng_state();
endfunction: restore_rng_state
