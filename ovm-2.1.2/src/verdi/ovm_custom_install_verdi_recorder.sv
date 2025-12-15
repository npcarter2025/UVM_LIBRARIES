//-------------------------------------------------------------
//    Copyright 2011 Synopsys, Inc.
//    All Rights Reserved Worldwide
//
// SYNOPSYS CONFIDENTIAL - This is an unpublished, proprietary work of 
// Synopsys, Inc., and is fully protected under copyright and trade 
// secret laws. You may not view, use, disclose, copy, or distribute this 
// file or any information contained herein except pursuant to a valid 
// written license from Synopsys. 
//
//-------------------------------------------------------------

`ifndef OVM_CUSTOM_INSTALL_VERDI_RECORDER
`define OVM_CUSTOM_INSTALL_VERDI_RECORDER

module ovm_custom_install_verdi_recording;
 import ovm_pkg::*;
`include "./ovm_verdi_pli.svh"
//`include "ovm_verdi_record_interface.sv" 
`include "./dpi/ovm_verdi_dpi.svh"
 static ovm_verdi_pli pli_inst;


class ovm_dhier_component extends ovm_component;
      `ovm_component_utils(ovm_dhier_component)

      virtual function void start_of_simulation();
         int is_verdi_vif_debug = 0; 
         ovm_component top_comp, root;
         string name;
         root = ovm_root::get();

             //root.get_children(top_comps);
             if ($test$plusargs("VERDI_VIF_DEBUG")) begin
                 is_verdi_vif_debug = 1;
             end else if ($test$plusargs("VERDI_NF_CLASS_DEBUG")) begin
                 is_verdi_vif_debug = 2;
             end
             if (root.get_first_child(name)) begin
               do begin
                 top_comp = root.get_child(name);
                 if (is_verdi_vif_debug==1)
                     $display("VERDI:verdi_dhier_interface is called!");

`ifdef VERDI_DHIER_INTERFACE_BY_CLASS_DEFN
                /* New flow: 
                   Retrieve ovm_component's classdefn from its derived class uvm_dhier_component
                   Then, iterate classdefn to get all ovm_components */
                if(name == "DHIER_COMP") 
                  ovm_verdi_dhier_interface_by_classdefn("top_comp", is_verdi_vif_debug);
`else
                /* Old flow (Default)
                   Get ovm components by traverse the whole hierarchy from test_top */
                if(name != "DHIER_COMP") // name == ovm_test_top 
                  ovm_verdi_dhier_interface_by_comp_hier("top_comp", is_verdi_vif_debug);
`endif
               end
               while (root.get_next_child(name));
             end
      endfunction

      function new (string name="DHIER", ovm_component parent);
         super.new(name, parent);
      endfunction
endclass
//
   process p;
   string rand_state;

   initial begin
     p = process::self();
     if (p != null)
         rand_state = p.get_randstate();

       pli_inst = ovm_verdi_pli::get_inst();
       if (is_ovm_hier_trace1())begin
           ovm_dhier_component dhier_comp;

           dhier_comp = new("DHIER_COMP", ovm_root::get());
       end

     if ($test$plusargs("OVM_TR_RECORD")) begin
         set_config_int("*", "recording_detail", OVM_FULL);
     end
     if (p != null)
         p.set_randstate(rand_state);
   end
 endmodule

`endif // UVM_CUSTOM_INSTALL_VERDI_RECORDER
