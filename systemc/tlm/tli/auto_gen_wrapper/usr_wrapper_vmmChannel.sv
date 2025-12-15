/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/


`ifndef TLI_SV_BINDINGS
`define TLI_SV_BINDINGS

`include "tli_packunpack.sv"
//****************************************************************
//    @package:           vmm_channel_binds
//    @details:
//    This package is provided for VMM channel SV interface.
//    This package provides tli_channel_bind function which 
//    binds to a local channel and forks off process to poll
//    for data/resp on the channel.
//    This pacakge uses interface class methods of
//    global package to communicate data/response to the SC.
//****************************************************************

package vmm_channel_binds;
import global_pkg::*;

`include "vmm.sv"
`include "payload.sv"
typedef enum {SV_2_SC_B = 0, SV_2_SC_NB, SC_2_SV_B, SC_2_SV_NB } direction_e;

vmm_tlm_generic_payload_channel chan_obj_arr[string]; 
string chans_id_q[$];
vmm_tlm_generic_payload map_usrdata_tlmpkt_key[tlmpkt];
tlmpkt map_tlmpkt_usrdata_key[vmm_tlm_generic_payload];
//-------------------------------------------------------------
//  @function      tli_channel_bind
//  @brief
// This function should be called by SV producer/consumer
//-------------------------------------------------------------
function tli_channel_bind(vmm_tlm_generic_payload_channel out, string channel_id, direction_e dir);
   string scope;
   vmm_tlm_generic_payload_channel in;
   in = new("tli","chan0",out.full_level,out.empty_level);
   out.connect(in);
// Register the ID with global package
   register_unique_id(channel_id);

   chan_obj_arr[channel_id] = out;
   chans_id_q.push_back(channel_id);  

   case(dir)
      SV_2_SC_B:
      begin
         fork
            channel_get_b_process();
         join_none
      end 
      SV_2_SC_NB:
      begin
         fork
            channel_get_nb_process();
         join_none
      end
      SC_2_SV_B:
      begin
         fork
            channel_put_b_process();
         join_none
      end
      SC_2_SV_NB:
      begin
         fork
            channel_put_nb_process();
         join_none
      end
    endcase
   
endfunction

//---------------------------------------------------------------------------
//   @fn:   conv_userdata_to_tlmpkt
//   @brief:   Converts userdata to tlmpkt type
//
//   @details:  if tlmpkt obj is null, then only this function allocates new
//    tlmpkt obj, otherwise it converts userdata into the existed tlmpkt
//    obj which is required to update the response fields 
//---------------------------------------------------------------------------
function tlmpkt conv_userdata_to_tlmpkt(vmm_tlm_generic_payload userdata, tlmpkt tli_data = null);
   if(tli_data == null)
      tli_data = new();

//$display("TLI dbg: pack on SV/VMM side");
   userdata.byte_pack(tli_data.PBA);  

   return tli_data;

endfunction

//---------------------------------------------------------------------------
//   @fn:   conv_tlmpkt_to_userdata
//   @brief:   Converts tlmpkt to usrdata type
//
//   @details:  This function is required in SC Producer to SV consumer flow
//    if usrdata obj is null, then only this function allocates new
//    usrdata obj,otherwise it converts tlmpkt obj into the existed 
//    usrdata obj which is required to update the response fields 
//---------------------------------------------------------------------------
function vmm_tlm_generic_payload conv_tlmpkt_to_userdata(tlmpkt tli_data, vmm_tlm_generic_payload userdata = null);

   if(userdata == null)
      userdata = new();
 // $display("TLI dbg: unpack on SV/VMM side");
   userdata.byte_unpack(tli_data.PBA);
   return userdata;
endfunction

//-------------------------------------------------------------
//  @task     channel_get_process
//  @brief
// a thread which gets data from SV and calls global interface methods
// to send data to SC.
// Also updates the data object with vmm_data::ENDED after response
// has come form SC.
//-------------------------------------------------------------
task automatic channel_get_b_process();
   tlmpkt data_obj;
   vmm_tlm_generic_payload usr_data_obj;
   string id = chans_id_q.pop_front();
   vmm_tlm_generic_payload_channel chan = chan_obj_arr[id];

   forever begin
// Read the userdata from the channel
      chan.peek(usr_data_obj);
//convert the data to tlmpkt
      data_obj = conv_userdata_to_tlmpkt(usr_data_obj);
//call the interface method to put the transaction obj
      tli_imc.put_data(data_obj, id);
//store the tlmpkt obj with corresponding user obj in assoc array
      map_usrdata_tlmpkt_key[data_obj] = usr_data_obj;
//process to indicate the Data ENDED of user obj
      get_resp_process(id);
//Delete the obj from the channel
      chan.get(usr_data_obj);
   end
endtask

task automatic channel_get_nb_process();
   tlmpkt data_obj;
   vmm_tlm_generic_payload usr_data_obj;
   string id = chans_id_q.pop_front();
   vmm_tlm_generic_payload_channel chan = chan_obj_arr[id];

   forever begin
//Read the userdata from the channel
      chan.peek(usr_data_obj);
//convert the data to tlmpkt
      data_obj = conv_userdata_to_tlmpkt(usr_data_obj);
//call the interface method to put the transaction obj
      tli_imc.put_data(data_obj, id);
//Delete the obj from the channel
      chan.get(usr_data_obj);
//store the tlmpkt obj with corresponding user obj in assoc array
      map_usrdata_tlmpkt_key[data_obj] = usr_data_obj;
      fork
//get the response obj, which indicates the Data ENDED of user obj
         get_resp_process(id);
      join_none
   end
endtask


task automatic get_resp_process(string id);
   tlmpkt data_obj;
   vmm_tlm_generic_payload usr_obj;
//call the interface method to get the response obj
   tli_imc.get_resp(data_obj,id);
//get the corresponsging user obj from assoc array
   usr_obj = map_usrdata_tlmpkt_key[data_obj];
//delete the obj entry from the assoc array
   map_usrdata_tlmpkt_key.delete(data_obj);
//call the convert function to convert the response
   usr_obj = conv_tlmpkt_to_userdata(data_obj,usr_obj);
//Indicate data ENDED for the user obj
   usr_obj.notify.indicate(vmm_data::ENDED);
endtask

//-------------------------------------------------------------
//  @task     channel_put_process
//  @brief
// a thread which gets data from SC through global interface methods
// and put the data into channel to send data to SV.
// Also waits for vmm_data::ENDED and updates the rsponse to SC through
// global interface methods.
//-------------------------------------------------------------
task automatic channel_put_b_process();
   tlmpkt data_obj;
   vmm_tlm_generic_payload usr_data_obj;
   string id = chans_id_q.pop_front();
   vmm_tlm_generic_payload_channel chan = chan_obj_arr[id];

   forever begin
//call the interface method to get the    transaction data  
      tli_imc.get_data(data_obj,id);
//convert the tlmpkt data to userdata
      usr_data_obj = conv_tlmpkt_to_userdata(data_obj);
//put the data obj into the channel
      chan.put(usr_data_obj);
//convert the usr data to tlmpkt
      data_obj = conv_userdata_to_tlmpkt(usr_data_obj,data_obj);
//call the interface method to put the response 
      tli_imc.put_resp(data_obj,id);
      
   end
endtask

task automatic channel_put_nb_process();
   tlmpkt data_obj;
   vmm_tlm_generic_payload usr_data_obj;
   string id = chans_id_q.pop_front();
   vmm_tlm_generic_payload_channel chan = chan_obj_arr[id];

   forever begin
//call the interface method to get the    transaction data  
      tli_imc.get_data(data_obj,id);
//convert the tlmpkt data to userdata
      usr_data_obj = conv_tlmpkt_to_userdata(data_obj);
//put the data obj into the channel
      chan.put(usr_data_obj);
//store the tlmpkt obj with corresponding user obj in assoc array
      map_tlmpkt_usrdata_key[usr_data_obj] = data_obj;
      fork 
//process to wait for data::ENDED
         put_resp_process(usr_data_obj,id);
      join_none
      
   end
endtask

task automatic put_resp_process(vmm_tlm_generic_payload data, string id);
   tlmpkt data_obj;
//wait for the data ended
   data.notify.wait_for(vmm_data::ENDED);
//get the corresponsging user obj from assoc array
   data_obj = map_tlmpkt_usrdata_key[data];
//delete the obj entry from the assoc array
   map_tlmpkt_usrdata_key.delete(data);
//convert the usrdata to tlmpkt
   data_obj = conv_userdata_to_tlmpkt(data,data_obj);
//call the interface method to put the response 
   tli_imc.put_resp(data_obj,id);
endtask

endpackage //channel package

`endif
