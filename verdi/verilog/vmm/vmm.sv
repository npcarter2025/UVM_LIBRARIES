`ifndef VMM__SV
`define VMM__SV

`ifndef VMM_DATA
   `define VMM_DATA vmm_data
`endif
`ifndef VMM_XACTOR
   `define VMM_XACTOR vmm_xactor
`endif
`ifndef VMM_ENV
   `define VMM_ENV vmm_env
`endif


`ifndef VMM_INCL_XVC
`undef VMM_INCL_XVC   
`endif


import "DPI-C" function int vmm_str_match(input string str1, input string regex);
import "DPI-C" function string vmm_str_prematch();
import "DPI-C" function string vmm_str_postmatch();
import "DPI-C" function string vmm_str_backref(int n);

`define vmm_str_match(str, regex) vmm_str_match(str, regex)
`define vmm_str_prematch(str)     vmm_str_prematch()
`define vmm_str_postmatch(str)    vmm_str_postmatch()
`define vmm_str_backref(str, n)   vmm_str_backref(n+1)

`define vmm_delQ(q) if (q.size() > 0) begin \
end

//
// VMM Standard Library
//


`define vmm_callback(facade, call)    



package vmm;


`define VMM_VERSION_1_0

class vmm_version;
   function int major();
   endfunction: major

   function int minor();
   endfunction: minor

   function int patch();
   endfunction: patch

   function string vendor();
   endfunction: vendor

   function void display(string prefix = "");
   endfunction: display

   function string psdisplay(string prefix = "");
   endfunction: psdisplay
endclass: vmm_version


`define foreach(array, idx) for (int idx = 0; idx < $size(array, 1); idx++)


`include "vmm_log.sv"
`include "vmm_notify.sv"
`include "vmm_data.sv"
`include "vmm_channel.sv"
`include "vmm_env.sv"
`include "vmm_xactor.sv"
`include "vmm_atomic_gen.sv"
`include "vmm_scenario_gen.sv"
`include "vmm_broadcast.sv"
`include "vmm_scheduler.sv"
`ifdef VMM_INCL_XVC
`include "xvc_action.sv"
`include "xvc_xactor.sv"
`include "xvc_manager.sv"
`ifdef VMM_XVC_MANAGER
`include "vmm_xvc_manager.sv"
`endif
`endif


endpackage: vmm
`endif

import vmm::*;
