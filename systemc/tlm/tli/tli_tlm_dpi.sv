/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/


`ifndef TLI_TLM_DPI_SV
`define TLI_TLM_DPI_SV
`define VMM_12

// -------------------------------------------------------------------------
// tli_tlm_dpi: TLI methods making VMM interface available to SystemC
// See file tli_tlm_dpi.h for full details.
// ------------------------------------------------------------------------

//-----------------------------------------------------------------------------
//-- channel administration API for SystemC connection
//-----------------------------------------------------------------------------
import "DPI" context function tli_tlm_dpi_notify(chandle ready);
 
//-----------------------------------------------------------------------------
//-- channel API to/from SystemC
//-----------------------------------------------------------------------------
export "DPI" task tli_tlm_sv2sc_dpi_peek;
export "DPI" task tli_tlm_sv2sc_dpi_peek_delay;
export "DPI" task tli_tlm_sv2sc_dpi_pop;
export "DPI" task tli_tlm_sc2sv_dpi_put;
export "DPI" task tli_tlm_sv2sc_dpi_update;

//This is to store every systemc handle correspondign to the SV object
tlmpkt G_tlmpkt[chandle]; 

// This task is added to store each tlmpkt reference with the 
// corresponsding SC handle
task automatic store_tlmpkt_references(chandle sc_data, tlmpkt ref_data);
   $cast(G_tlmpkt[sc_data],ref_data);
endtask

// This task is added to get systemc handle from the corresponding 
// tlmpkt reference.
task automatic get_tlmpkt_references(chandle sc_data, output tlmpkt ref_data);
   if(G_tlmpkt.exists(sc_data)) 
   begin
      ref_data = G_tlmpkt[sc_data];  
      G_tlmpkt.delete(sc_data);
   end
   else
      $display("tli_mirror:: ERROR!!!! Invalid Transaction Object response !! at :");
      
endtask

task automatic tli_tlm_sv2sc_dpi_peek_delay(input string id,inout int delay);
      tli_imc.get_delay_for_dpi_tf(delay, id);   
endtask
   
task automatic tli_tlm_sv2sc_dpi_peek(input string id,chandle sysc_obj,chandle ready,inout int delay, input int methodology);
   fork
      tli_tlm_sv2sc_dpi_peek_1(id, sysc_obj, ready, methodology);
   join_none;
endtask

task automatic tli_tlm_sv2sc_dpi_peek_1(
   input string id,
   chandle sysc_obj,
   chandle ready,
   int methodology);
   tlmpkt ref_tr;
// Call to Global pkg api to get packed data
   tli_imc.get_data_for_dpi_tf(ref_tr, id);   
// Store the transaction references into the associative array
   store_tlmpkt_references(sysc_obj,ref_tr);  
// Upload the packed data
if(methodology == 0)
   tli_vmm_packunpack::tli_upload(ref_tr.PBA, sysc_obj);   
else
   tli_uvm_packunpack::tli_upload(ref_tr.UBA, sysc_obj);   

`ifdef TLI_BYTE_VIEW_DEBUG
   debug_print("Upload on SV side",ref_tr,methodology);
`endif
   tli_tlm_dpi_notify(ready);
endtask


task automatic tli_tlm_sv2sc_dpi_pop(
   input string id,
   chandle ready,
   int methodology);
   fork
      tli_tlm_sv2sc_dpi_pop_1(id, ready, methodology);
   join_none;
endtask

task automatic tli_tlm_sv2sc_dpi_pop_1(
   input string id,
   chandle ready,
   int methodology);

// Call to Global pkg api, always set 1 to the corresponding id
   tli_imc.rcvd_data_for_dpi_tf(1,id);  
   tli_tlm_dpi_notify(ready);
endtask

task automatic tli_tlm_sc2sv_dpi_put(
   input string id,
   chandle sysc_obj,
   chandle ready,
   int delay,
   int methodology);
   fork
      tli_tlm_sc2sv_dpi_put_1(id, sysc_obj, ready,delay, methodology);
   join_none;
endtask

task automatic tli_tlm_sc2sv_dpi_put_1(
   input string id,
   chandle sysc_obj,
   chandle ready,
   int delay,
   int methodology);

   tlmpkt tr;
   tr = new;
// Download the packed data   
if(methodology == 0) 
   tli_vmm_packunpack::tli_download(tr.PBA,sysc_obj);
else
   tli_uvm_packunpack::tli_download(tr.UBA,sysc_obj);

`ifdef TLI_BYTE_VIEW_DEBUG
   debug_print("Download on SV side",tr,methodology);
`endif
   tr.delay = delay;
// Call the global pkg apis to transfer the packed data
   tli_imc.put_data_for_dpi_tf(tr, id, sysc_obj);
   tli_tlm_dpi_notify(ready);
endtask



task automatic tli_tlm_sv2sc_dpi_update(
   input string id,
   chandle sysc_obj,
   chandle ready,
   int delay,
   int methodology);
   fork
      tli_tlm_sv2sc_dpi_update_1(id, sysc_obj, ready,delay, methodology);
   join_none;
endtask

task automatic tli_tlm_sv2sc_dpi_update_1(
   input string id,
   chandle sysc_obj,
   chandle ready,
   int delay,
   int methodology);

   tlmpkt ref_tr,ref_conv;
// get the sv packet handle to update the response
   get_tlmpkt_references(sysc_obj,ref_tr);

   ref_conv = ref_tr;   
// Download the packed data into the above handle
if(methodology == 0) 
   tli_vmm_packunpack::tli_download(ref_conv.PBA,sysc_obj);
else
   tli_uvm_packunpack::tli_download(ref_conv.UBA,sysc_obj);

`ifdef TLI_BYTE_VIEW_DEBUG
   debug_print("Download on SV side",ref_conv, methodology);
`endif
// Assign the delay to tlmpkt
   ref_conv.delay = delay;
// Call the global pkg api to transfer the response
   tli_imc.put_resp_for_dpi_tf(ref_conv,id); 

   tli_tlm_dpi_notify(ready);
endtask

`endif

task automatic debug_print(input string msg,tlmpkt pkt, int is_uvm);
   int i;
   int size = pkt.PBA.size; 
   if(is_uvm)
      size = pkt.UBA.size;   
   $display("%s",msg);
   i=0;
   $display("total num of bytes in SV: %d",size);
   while(i < size)
   begin
      $write("%d:      ",i);
      repeat(16) begin
         if(i != size) begin
            if(is_uvm) begin
               $write("%h ",pkt.UBA[i]);
            end else begin
               $write("%h ",pkt.PBA[i]);
            end
            i=i+1;
         end
      end
      $display("");
      $display("");
   end
endtask
