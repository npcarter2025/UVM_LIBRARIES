/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/

`ifndef TLI_GLOBAL_PKG
`define TLI_GLOBAL_PKG

`ifdef TLI_MSGALIGN_UVM
   import uvm_pkg::*;
`endif

`include "tli_packunpack.sv"

//****************************************************************
//    @package:           Global Package
//    @details:
//    This package is imported by all SV packages.
//    This package provides an interface between SV and TLI
//    using class methods. All SV packages should use these 
//    interface functions to communicate to the SC
//****************************************************************

package global_pkg;

`include "tli_messages.sv"

//import dpi functions
import "DPI" context function void tli_tlm_register_id_to_dpi(input string instname, input string scope, inout int methodology);
import "DPI" context function void tli_tlm_send_rsp_to_fifo(input chandle sysc_obj, input string port_name, input int delay);

import "DPI" context function void tli_write(input string port_name, input chandle sysc_obj);
import "DPI" context function int tli_nb_transport_fw(input string port_name,input chandle sysc_obj,inout int phase, inout int delay);
import "DPI" context function int tli_nb_transport_bw(input string port_name,input chandle sysc_obj,inout int phase, inout int delay);
import "DPI" context function chandle tli_get_nb_obj_id(input string port_name);
import "DPI" context function chandle tli_get_write_obj_id(input string port_name);

export "DPI" function tli_tlm_sc2sv_dpi_write;
export "DPI" function tli_tlm_nb_transport_bw;
export "DPI" function tli_tlm_nb_transport_fw;
// include files
`include "tli_type_tlmgp.sv"

// This function should be called by user defined bind function
// in the user package to register its id to the TLI DPI

function register_unique_id(string id, int methodology);   
   string scope = "$unit";
   tli_tlm_register_id_to_dpi(id, scope, methodology);
endfunction

//interface class which provides methods to be used by SV packages
class tli_interconnect;
//--------------------------------------------------------------------------
//             SV package helper functions (SV Producer - SC Consumer flow)
//--------------------------------------------------------------------------


   task put_data(tlmpkt obj , string id, bit is_tlm_blocking = 0 );
      data_arr[id].push_back(obj);
      ->put_ev;
      if(is_tlm_blocking)
         delay_arr[id].push_back(obj.delay);
      while(0 == rcvd_arr.exists(id)) begin
         @rcvd_ev;
      end
      rcvd_arr.delete(id);
   endtask

   function void put_data_func(tlmpkt obj , string id, int methodology );
      chandle sc_obj;
      sc_obj = tli_get_write_obj_id(id); 
      if(methodology == 0)
         tli_vmm_packunpack::tli_upload(obj.PBA, sc_obj);
      else
         tli_uvm_packunpack::tli_upload(obj.UBA, sc_obj);
// DPI C function implmented in gloabl which calls SC write()
      tli_write(id, sc_obj);
   endfunction


   function int gbl_nb_transport_fw(string id,tlmpkt obj,ref int ph, ref int delay, input int methodology);
      int sync;
      chandle sc_obj;
      if(sysc_ref_arr.exists(obj))
      begin
         sc_obj = sysc_ref_arr[obj];
      end
      else
      begin
         sc_obj = tli_get_nb_obj_id(id);
         tlmpkt_ref_arr[sc_obj] = obj; 
         sysc_ref_arr[obj] = sc_obj;
      end
`ifdef TLI_BYTE_VIEW_DEBUG
      print("In global pkg, (SV->SC) SV upload fw transaction\n",obj);
`endif
      if(methodology == 0)
         tli_vmm_packunpack::tli_upload(obj.PBA,sc_obj); 
      else
         tli_uvm_packunpack::tli_upload(obj.UBA,sc_obj);
   
// DPI C function implemented in global which calls SC transport fw
      sync = tli_nb_transport_fw(id,sc_obj,ph,delay);      
      if(methodology == 0)
         tli_vmm_packunpack::tli_download(obj.PBA,sc_obj); 
      else
         tli_uvm_packunpack::tli_download(obj.UBA, sc_obj);

      return sync;
   endfunction


   function int gbl_nb_transport_bw(string id, tlmpkt obj,ref int ph, ref int delay, input int methodology);
      int sync;
      chandle sc_obj;
      if(sysc_ref_arr.exists(obj)) begin
         sc_obj = sysc_ref_arr[obj];
      end
      else begin
         `TLI_ERROR_MSG("(SC->SV BW call)"," TLMPKT obj not found !!!");   
      end
`ifdef TLI_BYTE_VIEW_DEBUG
   print("In global pkg, (SC->SV)  SV upload bw transaction\n",obj);
`endif
if(methodology == 0)
      tli_vmm_packunpack::tli_upload(obj.PBA,sc_obj);
else
      tli_uvm_packunpack::tli_upload(obj.UBA,sc_obj);

     // sysc_ref_arr.delete(obj);
      sync = tli_nb_transport_bw(id,sc_obj,ph,delay);
if(methodology == 0)
      tli_vmm_packunpack::tli_download(obj.PBA,sc_obj); 
else
      tli_uvm_packunpack::tli_download(obj.UBA,sc_obj); 
      return sync;
   endfunction
   
   task automatic get_resp(ref tlmpkt obj, string id);
      while(0 == resp_arr[id].size()) begin
         @put_resp_ev;
      end
      obj = resp_arr[id].pop_front();
   endtask

//-------------------------------------------------------------------------
//             SV package helper functions (SC Producer - SV Consumer flow)
//-------------------------------------------------------------------------
   task automatic get_data(ref tlmpkt obj, string id );
      while(0 == data_arr[id].size()) begin
         @put_ev;
      end
      obj = data_arr[id].pop_front();
   endtask

   function put_resp(tlmpkt obj, string id, int methodology);
// Get system c obj from assoc array
      chandle sc_obj = sysc_ref_arr[obj];
// Upload the response using tli_upload (defined by tli_packunpack package)
if(methodology == 0)
      tli_vmm_packunpack::tli_upload(obj.PBA,sc_obj);
else
      tli_uvm_packunpack::tli_upload(obj.UBA,sc_obj);

// Call the import function push_fifo(sysc obj)
      tli_tlm_send_rsp_to_fifo(sc_obj,id,obj.delay);
      sysc_ref_arr.delete(obj);
   endfunction

//----------------------------------------------------------------------
//             Functions internal to TLI used by DPI exported tasks
//----------------------------------------------------------------------

// Used in SV2SC ,will be called in the dpi exported task peek_1() 
   task automatic get_data_for_dpi_tf(ref tlmpkt obj, string id );
      while(0 == data_arr[id].size()) begin
         @put_ev;
      end
      obj = data_arr[id].pop_front();
   endtask

// Used in SV2SC to get the delay, called by dpi exported task peek()
   task automatic get_delay_for_dpi_tf(ref int d, string id);
      if(0 == delay_arr[id].size())
         d = 0;
      else //vmmtlm blocking
         d = delay_arr[id].pop_front();
   endtask
   
// Used in SV2SC, will be called in the dpi exported task pop_1()
   function rcvd_data_for_dpi_tf(bit ev,string id);
      rcvd_arr[id] = ev;
      ->rcvd_ev;
   endfunction


// Used in SV2SC ,will be called in the dpi exported task update_1() 
   function put_resp_for_dpi_tf(tlmpkt obj, string id); 
      resp_arr[id].push_back(obj);
      ->put_resp_ev;
   endfunction

// Used in SC2SV ,will be called in the dpi exported task put_1()
   function put_data_for_dpi_tf(tlmpkt obj, string id, chandle sysc_obj);
      data_arr[id].push_back(obj);
      sysc_ref_arr[obj] = sysc_obj;
      ->put_ev; 
   endfunction
// Note:
// SC2SV, get_resp_for_dpi_tf(..) is not needed as put_resp by SV packages
// update the internal fifo using imported DPI method.
// Check put_resp function above.


//-------------------------------------------------------------------
//  Declaration of local associative arrays for data storage
//-------------------------------------------------------------------
typedef tlmpkt my_type[$];
typedef int my_int[$];
   local my_type data_arr[string];
   local my_int delay_arr[string];
   local bit rcvd_arr[string];
   local my_type resp_arr[string];
   local event put_ev;
   local event rcvd_ev;
   local event put_resp_ev;
// used in SC-SV flow for sending response to SystemC
   chandle sysc_ref_arr[tlmpkt];
   tlmpkt tlmpkt_ref_arr[chandle];
   
endclass

static tli_interconnect tli_imc = new();

class tli_tlm_nb_base;

   virtual function int nb_transport_bw_call(string id,tlmpkt tli_resp,ref int phase,ref int delay);
   endfunction

   virtual function int nb_transport_fw_call(string id,tlmpkt tli_data,ref int phase,ref int delay);
   endfunction

   virtual function void write_call(string id, tlmpkt tli_data);
   endfunction

endclass

tli_tlm_nb_base nb_obj[string];
tli_tlm_nb_base nb_obj_uvm[string];

// DPI exported function to call bw transport from C
function tli_tlm_nb_transport_bw(input string id,inout int sync,input chandle sysc_obj, inout int phase, int delay, int methodology);
   tlmpkt tli_resp;
   
   if(tli_imc.tlmpkt_ref_arr.exists(sysc_obj))  begin
      tli_resp = tli_imc.tlmpkt_ref_arr[sysc_obj];
   end   
   else begin
     `TLI_ERROR_MSG(" (SV->SC BW call)", " TLMPKT obj not found !!!");   
   end

if(methodology == 0) 
   tli_vmm_packunpack::tli_download(tli_resp.PBA,sysc_obj);
else
   tli_uvm_packunpack::tli_download(tli_resp.UBA, sysc_obj);

`ifdef TLI_BYTE_VIEW_DEBUG
   print("In global pkg, (SV->SC) SV download bw transaction\n",tli_resp);
`endif


if(methodology == 0) begin
   if (nb_obj[id] == null) begin
      `TLI_ERROR_MSG("SV/SC/NB/BADPRT: ", "NO SV proxy found for SC port ");
   end
   sync = nb_obj[id].nb_transport_bw_call(id,tli_resp,phase,delay);
   tli_vmm_packunpack::tli_upload(tli_resp.PBA,sysc_obj);  
end
else begin
   if (nb_obj_uvm[id] == null) begin
      `TLI_ERROR_MSG("SV/SC/NB/BADPRT: ", "NO SV proxy found for SC port ");
   end
   sync = nb_obj_uvm[id].nb_transport_bw_call(id,tli_resp,phase,delay);
   tli_uvm_packunpack::tli_upload(tli_resp.UBA,sysc_obj);  
end

endfunction

function tli_tlm_nb_transport_fw(input string id,inout int sync, input chandle sysc_obj, inout int phase, int delay, int methodology);
   tlmpkt tr;

   if(tli_imc.tlmpkt_ref_arr.exists(sysc_obj))
   begin
      tr = tli_imc.tlmpkt_ref_arr[sysc_obj];
   end
   else
   begin
      tr = new;
      tli_imc.sysc_ref_arr[tr] = sysc_obj;
      tli_imc.tlmpkt_ref_arr[sysc_obj] = tr;
   end

if(methodology == 0) 
   tli_vmm_packunpack::tli_download(tr.PBA,sysc_obj);
else
   tli_uvm_packunpack::tli_download(tr.UBA,sysc_obj);

`ifdef TLI_BYTE_VIEW_DEBUG
   print("In global pkg, (SC->SV) SV download fw transaction\n",tr);
`endif

if(methodology == 0) begin
   if (nb_obj[id] == null) begin
      `TLI_ERROR_MSG("SV/SC/NB/BADPRT:" , "NO SV proxy found for SC port ");
   end
   sync = nb_obj[id].nb_transport_fw_call(id,tr,phase,delay);
   tli_vmm_packunpack::tli_upload(tr.PBA,sysc_obj);  
end
else begin
   if (nb_obj_uvm[id] == null) begin
      `TLI_ERROR_MSG("SV/SC/NB/BADPRT:" , "NO SV proxy found for SC port ");
   end
   sync = nb_obj_uvm[id].nb_transport_fw_call(id,tr,phase,delay);
   tli_uvm_packunpack::tli_upload(tr.UBA,sysc_obj);
end
endfunction

function tli_tlm_sc2sv_dpi_write(input string id, input chandle sysc_obj, int methodology);
   tlmpkt tr;
   tr = new;
   if(methodology == 0) begin
      tli_vmm_packunpack::tli_download(tr.PBA, sysc_obj);
      if (nb_obj[id] == null) begin
         `TLI_ERROR_MSG("SV/SC/NB/BADPRT:" , "NO SV proxy found for SC analysis port ");
      end
      nb_obj[id].write_call(id, tr);
   end
   else begin
      tli_uvm_packunpack::tli_download(tr.UBA, sysc_obj); 
      if (nb_obj_uvm[id] == null) begin
         `TLI_ERROR_MSG("SV/SC/NB/BADPRT:" , "NO SV proxy found for SC analysis port ");
      end
      nb_obj_uvm[id].write_call(id, tr);
   end

`ifdef TLI_BYTE_VIEW_DEBUG
   print("In global pkg, (SC->SV) download write() transaction\n", tr);
`endif

endfunction

task automatic print(input string msg,tlmpkt pkt);
   int i;
   int size = pkt.PBA.size;   
   $display("%s",msg);
   i=0;
   $display("total num of bytes in SV: %d",size);
   while(i < size)
   begin
      $write("%d:      ",i);
      repeat(16) begin
         if(i != size) begin
            $write("%h ",pkt.PBA[i]);
            i=i+1;
         end
      end
      $display("");
      $display("");
   end
endtask
`include "tli_tlm_dpi.sv"
endpackage //Global package
`endif
