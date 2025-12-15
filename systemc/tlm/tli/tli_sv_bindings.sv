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

`include "tli_global_pkg.sv"
//****************************************************************
//    @package:           vmm_tlm_binds
//    @details:
//    This package is provided for SV VMM TLM interface.
//    This package provides a class which implements all 
//    tlm transport calls. Also provides tli_tlm_bind function
//    where all bindings are done here based on the type of the
//    port/export. This pacakge uses interface class methods of
//    global pacakge to communicate data/response to the SC.
//****************************************************************

package vmm_tlm_binds;

`define VMM_12
`include "vmm.sv"
//-------------------------------------------------------------
// Import Global pkg
//-------------------------------------------------------------
import global_pkg::*;
//declare assoc arrays to store userdata and corresponding tlmpkt 
//obj after conversion
vmm_tlm_generic_payload map_usrdata_tlmpkt_key [tlmpkt];

tlmpkt          map_tlmpkt_usrdata_key [vmm_tlm_generic_payload];

//-------------------------------------------------------------
//  @class      vmm_tlm_target
//  @brief
// It provides all vmm tlm transport call implementations
//-------------------------------------------------------------
class vmm_tlm_target;
   vmm_log log = new("log","log_inst");
   string port_name;  

   function new(string name,string inst,string port_inst);
      port_name = port_inst;
   endfunction

// b_transport() implementation for blocking exports
   virtual task b_transport(int id , vmm_tlm_generic_payload trans, 
               ref int delay);
      
      tlmpkt tli_data;
         `vmm_debug(this.log,trans.psdisplay("from target b_transport()"));
// convert userdata to tlmpkt
      tli_data = conv_userdata_to_tlmpkt(trans);
// assign delay to tlmpkt
      tli_data.delay = delay;
// call the interface method to put the transaction data 
      tli_imc.put_data(tli_data,port_name,1); // last argument is true if called from vmm tlm interface
// call the interface method to get the response
      tli_imc.get_resp(tli_data,port_name);
// convert the tlmpkt to userdata
      trans = conv_tlmpkt_to_userdata(tli_data,trans);
// get the delay from tlmpkt
      delay = tli_data.delay; 
   endtask: b_transport      

// nb_transport_fw() implementation for non blocking exports
   virtual function vmm_tlm::sync_e nb_transport_fw(int id, 
            vmm_tlm_generic_payload trans,
               ref vmm_tlm::phase_e ph, 
               ref int delay);
      
      tlmpkt tli_data;
      int sync;
// SV phase enum start from  0, where as SC phase enum starts from 1 
      int phase = ph + 1;
      if(map_tlmpkt_usrdata_key.exists(trans))
         tli_data = map_tlmpkt_usrdata_key[trans];
      else
      begin
         tli_data = new();
         map_usrdata_tlmpkt_key[tli_data] = trans;
         map_tlmpkt_usrdata_key[trans]    = tli_data; 
      end    
      tli_data = conv_userdata_to_tlmpkt(trans,tli_data);
      `vmm_debug(this.log,
      trans.psdisplay("In user package nb_transport_fw()"));
      sync = tli_imc.gbl_nb_transport_fw(port_name,tli_data,phase,delay,0);
      trans = conv_tlmpkt_to_userdata(tli_data,trans);
      $cast(ph,phase-1);
      case(sync)
         0: begin
            return vmm_tlm::TLM_ACCEPTED;
            end   
         1: begin
            return vmm_tlm::TLM_UPDATED;
            end
         2:begin
            return vmm_tlm::TLM_COMPLETED;
            end
      endcase
    endfunction

// nb_transport_bw() implementation for bidirectional ports
// required in SC-SV flow
   virtual function vmm_tlm::sync_e nb_transport_bw(int id, 
               vmm_tlm_generic_payload trans,
               ref vmm_tlm::phase_e ph, 
               ref int delay);
      tlmpkt tli_data;
      int sync,phase;
      `vmm_debug(this.log, 
         trans.psdisplay("from initiator nb_transport_bw()"));
      tli_data = map_tlmpkt_usrdata_key[trans];
      tli_data = conv_userdata_to_tlmpkt(trans,tli_data);   
      //map_tlmpkt_usrdata_key.delete(trans);
      $cast(phase,ph+1);
      sync = tli_imc.gbl_nb_transport_bw(port_name,tli_data,phase,delay,0);
      trans = conv_tlmpkt_to_userdata(tli_data,trans);
      $cast(ph,phase-1);
      case(sync)
         0: begin
            return vmm_tlm::TLM_ACCEPTED;
            end   
         1: begin
            return vmm_tlm::TLM_UPDATED;
            end
         2:begin
            return vmm_tlm::TLM_COMPLETED;
            end
      endcase
   endfunction

// write() implementation for analysis exports
   function write(int id = -1, vmm_tlm_generic_payload trans);
         tlmpkt tli_data;
      `vmm_debug(this.log,trans.psdisplay("from target write()"));
      tli_data = conv_userdata_to_tlmpkt(trans,tli_data);
      tli_imc.put_data_func(tli_data,port_name, 0);
      tli_data = null;
   endfunction

endclass //vmm_tlm_target

class tli_tlm_nb_derived extends tli_tlm_nb_base;
   static tli_tlm_nb_derived objSingleton; 
   local function new();
      super.new();
   endfunction
   
   static function tli_tlm_nb_derived get_singleton_obj();
      if(objSingleton == null) begin
         objSingleton = new();
      end

      return objSingleton;
   endfunction

   function int nb_transport_fw_call(string id,tlmpkt tli_data,ref int phase, ref int delay);
      vmm_tlm_generic_payload tr_data;
      vmm_tlm::phase_e ph;
      vmm_tlm::sync_e sync;
      vmm_tlm_port_base#(vmm_tlm_generic_payload) socket;
      if(nb_port_arr.exists(id)) 
         socket = nb_port_arr[id];
      else
         $display("Port not found !!! %s",id);
      if(map_usrdata_tlmpkt_key.exists(tli_data))
      begin
         tr_data = map_usrdata_tlmpkt_key[tli_data];  
      end
      else
      begin
         tr_data = new();
         map_tlmpkt_usrdata_key[tr_data] = tli_data;
         map_usrdata_tlmpkt_key[tli_data] = tr_data;
      end
      tr_data = conv_tlmpkt_to_userdata(tli_data,tr_data);
      $cast(ph,phase-1);
      sync = socket.nb_transport_fw(tr_data,ph,delay);
      tli_data = conv_userdata_to_tlmpkt(tr_data,tli_data);   
      $cast(phase,ph+1);
      case(sync)
         vmm_tlm::TLM_ACCEPTED:begin
                              return 0;
                              end
         vmm_tlm::TLM_UPDATED:begin
                              return 1;
                              end
         vmm_tlm::TLM_COMPLETED:begin
                              return 2;
                              end 
      endcase
   endfunction
   
   function int nb_transport_bw_call(string id,tlmpkt tli_resp,ref int phase,ref int delay);
      vmm_tlm_generic_payload resp_data;
      vmm_tlm::phase_e ph;
      vmm_tlm::sync_e sync;   
      vmm_tlm_port_base#(vmm_tlm_generic_payload) port;
      if(xport_arr.exists(id))
         port = xport_arr[id];
      else
         $display("Port not found !!!  %s",id);
      if(map_usrdata_tlmpkt_key.exists(tli_resp))  
         resp_data = map_usrdata_tlmpkt_key[tli_resp]; // TODO else error
      resp_data = conv_tlmpkt_to_userdata(tli_resp,resp_data);
      $cast(ph,phase-1);   
      sync = port.nb_transport_bw(resp_data,ph,delay);
      tli_resp = conv_userdata_to_tlmpkt(resp_data,tli_resp);   
      $cast(phase,ph+1);   
// Since SV enum has TLM_REFUSED which takes value 0. But SC doesn't have this.
// So converting into compatible values
      case(sync)
         vmm_tlm::TLM_ACCEPTED:begin
                              return 0;
                              end
         vmm_tlm::TLM_UPDATED:begin
                              return 1;
                              end
         vmm_tlm::TLM_COMPLETED:begin
                              return 2;
                              end 
      endcase
   endfunction

   function void write_call(string id, tlmpkt tli_data);
      vmm_tlm_generic_payload data;
      vmm_tlm_analysis_port_base#(vmm_tlm_generic_payload) port;
      if(ana_port_arr.exists(id))
         port = ana_port_arr[id];
      data = conv_tlmpkt_to_userdata(tli_data,data);
      port.write(data);
   endfunction

endclass


// These arrays are required to get object information 
// in the forked off process get_resp_process()
   vmm_tlm_port_base#(vmm_tlm_generic_payload) xport_arr[string]; 
   string xport_names_q[$];

// These arrays are required to get object information 
// in the forked off process call_transport_process()
   vmm_tlm_port_base#(vmm_tlm_generic_payload) port_arr[string]; 
   string port_names_q[$];

// These arrays are required to get object information 
// in the forked off process call_nb_transport_process()
   vmm_tlm_port_base#(vmm_tlm_generic_payload) nb_port_arr[string]; 
   string nb_port_names_q[$];

// These arrays are required to get object information 
// in the forked off process call_nb_transport_fw_process()
   vmm_tlm_port_base#(vmm_tlm_generic_payload) nb_fw_port_arr[string]; 
   string nb_fw_port_names_q[$];

// These arrays are required to get object information 
// in the forked off process call_write_process()
   vmm_tlm_analysis_port_base#(vmm_tlm_generic_payload) ana_port_arr[string];
   string ana_port_names_q[$];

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
   userdata.byte_unpack(tli_data.PBA);
   return userdata;
endfunction



//-------------------------------------------------------------
//  @function      tli_tlm_bind
//  @brief
// This function should be called by SV producer/consumer
// to get binded to the respective port/export
//-------------------------------------------------------------
function tli_tlm_bind(vmm_tlm_base tlm_intf, vmm_tlm::intf_e port_type , string port_name);

   string scope;
   vmm_tlm_target trgt_inst;

// Register the port name with the scope
   register_unique_id(port_name,0); // Last argumetn 0, if VMM

// Create and Allocate the target class object
   trgt_inst = new("target",port_name,port_name);

// Check the port type and bind it with corresponding export
   case(port_type)

   vmm_tlm::TLM_BLOCKING_EXPORT:
   begin
      vmm_tlm_port_base#(vmm_tlm_generic_payload) m_port; 
      vmm_tlm_b_transport_export#(vmm_tlm_target,vmm_tlm_generic_payload) m_xport;
      m_xport = new(trgt_inst,port_name);
      $cast(m_port,tlm_intf);  
      m_port.tlm_bind(m_xport);
      end
   vmm_tlm::TLM_BLOCKING_PORT:
   begin
      vmm_tlm_export_base#(vmm_tlm_generic_payload) m_xport;
      vmm_tlm_b_transport_port#(vmm_tlm_target,
                                 vmm_tlm_generic_payload
                                 ) m_port;
      m_port = new(trgt_inst,port_name);
      $cast(m_xport,tlm_intf);
      m_port.tlm_bind(m_xport);   
      port_names_q.push_back(port_name);
      port_arr[port_name] = m_port;
// Since this is a blocking export, a process is forked off to call the
// function b_transport()
      fork
         call_transport_process();
      join_none
      end
   vmm_tlm::TLM_NONBLOCKING_FW_PORT:
   begin
      vmm_tlm_export_base#(vmm_tlm_generic_payload) m_xport;
      vmm_tlm_nb_transport_fw_port#(vmm_tlm_target,
                                 vmm_tlm_generic_payload) m_port;
      m_port = new(trgt_inst,port_name);
      $cast(m_xport,tlm_intf);
      m_port.tlm_bind(m_xport);
      nb_fw_port_names_q.push_back(port_name);
      nb_fw_port_arr[port_name] = m_port;
// Since this is a nonblocking fw port, a process is forked off to call the
// function nb_transport_fw()
      fork
         call_nb_transport_fw_process();
      join_none
   end
   vmm_tlm::TLM_NONBLOCKING_FW_EXPORT:
   begin
      vmm_tlm_nb_transport_fw_export#(vmm_tlm_target,
                              vmm_tlm_generic_payload) m_xport;
      vmm_tlm_port_base#(vmm_tlm_generic_payload) m_port;
      $cast(m_port, tlm_intf);
      m_xport = new(trgt_inst,port_name);
      m_port.tlm_bind(m_xport);
   end
   vmm_tlm::TLM_NONBLOCKING_PORT:
   begin
      vmm_tlm_export_base#(vmm_tlm_generic_payload) m_xport;
      vmm_tlm_nb_transport_port#(vmm_tlm_target,
                           vmm_tlm_generic_payload) m_port;
      m_port = new(trgt_inst,port_name);
      $cast(m_xport,tlm_intf);
      m_port.tlm_bind(m_xport);
      nb_port_names_q.push_back(port_name);
      nb_port_arr[port_name] = m_port;
      nb_obj[port_name] = tli_tlm_nb_derived::get_singleton_obj();
   end
   vmm_tlm::TLM_NONBLOCKING_EXPORT:
   begin
      vmm_tlm_nb_transport_export#(vmm_tlm_target,
                                 vmm_tlm_generic_payload) m_xport;
      vmm_tlm_port_base#(vmm_tlm_generic_payload) m_port;
      $cast(m_port, tlm_intf);
      m_xport = new(trgt_inst,port_name);
      m_port.tlm_bind(m_xport);
      xport_names_q.push_back(port_name);      
      xport_arr[port_name] = m_port;
      nb_obj[port_name] = tli_tlm_nb_derived::get_singleton_obj();
   end
   vmm_tlm::TLM_ANALYSIS_PORT:
   begin
   vmm_tlm_analysis_export_base#(vmm_tlm_generic_payload) m_xport;
   vmm_tlm_analysis_port#(vmm_tlm_target,vmm_tlm_generic_payload) m_port;
   m_port = new(trgt_inst,port_name);
   $cast(m_xport,tlm_intf);
   m_port.tlm_bind(m_xport);
   ana_port_names_q.push_back(port_name);
   ana_port_arr[port_name] = m_port;
   nb_obj[port_name] = tli_tlm_nb_derived::get_singleton_obj(); 
   end
   vmm_tlm::TLM_ANALYSIS_EXPORT:
   begin
      vmm_tlm_analysis_export#(vmm_tlm_target,vmm_tlm_generic_payload) m_xport;
      vmm_tlm_analysis_port_base#(vmm_tlm_generic_payload) m_port;
      $cast(m_port,tlm_intf);
      m_xport = new(trgt_inst,port_name);
      m_port.tlm_bind(m_xport);
    end
    endcase    
endfunction

//-------------------------------------------------------------
//  @task      call_transport_process
//  @brief
// a thread to call b_transport() to SV
//-------------------------------------------------------------
task automatic call_transport_process();
   vmm_tlm_generic_payload data;
   int delay = 0; 
   tlmpkt tli_data;
   string name = port_names_q.pop_back();
   vmm_tlm_port_base#(vmm_tlm_generic_payload) port =port_arr[name];
   forever begin
      tli_imc.get_data(tli_data,name);
      data = conv_tlmpkt_to_userdata(tli_data,data);
      delay = tli_data.delay; 
      port.b_transport(data,delay);
      tli_data.delay =delay;
      tli_data = conv_userdata_to_tlmpkt(data,tli_data);
      tli_imc.put_resp(tli_data,name,0); // last argument 0, if VMM
      data = null;
   end
endtask 
//-------------------------------------------------------------
//  @task     call_nb_transport_fw_process
//  @brief
// a thread to call nb_transport_fw() unidirection to SV target
//-------------------------------------------------------------
task automatic call_nb_transport_fw_process();
   vmm_tlm_generic_payload data;
   vmm_tlm::phase_e ph = vmm_tlm::BEGIN_REQ;
   int delay = 0; 
   tlmpkt tli_data;
   string name = nb_fw_port_names_q.pop_back();
   vmm_tlm_port_base#(vmm_tlm_generic_payload) port = nb_fw_port_arr[name];
   forever begin
      tli_imc.get_data(tli_data,name);
      data = conv_tlmpkt_to_userdata(tli_data,data);
      port.nb_transport_fw(data,ph,delay);
// Since there is no bw call for response here,
// call put_resp simply without updating the data object.
// ********  This call is must and should *********.
      tli_imc.put_resp(tli_data,name,0); // Last argument 0, if VMM
      data = null;
   end
endtask 

endpackage  // end package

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

`include "vmm.sv"
`ifndef TLMGP_CHANNEL
`vmm_channel(vmm_tlm_generic_payload)
`define TLMGP_CHANNEL
`endif

import global_pkg::*;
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
   register_unique_id(channel_id, 0); // Last argument 0, if VMM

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
      tli_imc.put_resp(data_obj,id,0);// Last argument 0, if VMM
      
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
   tli_imc.put_resp(data_obj,id,0); // Last argument 0, if VMM
endtask

endpackage //channel package

///////////////////////////////////////////////////////////////////////
//                     WRAPPER CLASSES
///////////////////////////////////////////////////////////////////////

//****************************************************************
//    @class:           vmm_tlm_wrapper
//    @details:
//    This package is provided for SV VMM TLM interface.
//    This package provides a class which implements all 
//    tlm transport calls. Also provides tli_tlm_bind function
//    where all bindings are done here based on the type of the
//    port/export. This pacakge uses interface class methods of
//    global pacakge to communicate data/response to the SC.
//****************************************************************


import global_pkg::*;

class vmm_tlm_wrapper # (type T = vmm_tlm_generic_payload);
//declare assoc arrays to store userdata and corresponding tlmpkt 
//obj after conversion
static T map_usrdata_tlmpkt_key [tlmpkt];
static tlmpkt map_tlmpkt_usrdata_key [T];

//-------------------------------------------------------------
//  @class      vmm_tlm_target
//  @brief
// It provides all vmm tlm transport call implementations
//-------------------------------------------------------------
class vmm_tlm_target;
   vmm_log log = new("log","log_inst");
   string port_name;  

   function new(string name,string inst,string port_inst);
      port_name = port_inst;
   endfunction

// b_transport() implementation for blocking exports
   virtual task b_transport(int id , T trans, 
               ref int delay);
      
      tlmpkt tli_data;
         `vmm_debug(this.log,trans.psdisplay("from target b_transport()"));
// convert userdata to tlmpkt
      tli_data = conv_userdata_to_tlmpkt(trans);
// assign delay to tlmpkt
      tli_data.delay = delay;
// call the interface method to put the transaction data 
      tli_imc.put_data(tli_data,port_name,1); // last argument is true if called from vmm tlm interface
// call the interface method to get the response
      tli_imc.get_resp(tli_data,port_name);
// convert the tlmpkt to userdata
      trans = conv_tlmpkt_to_userdata(tli_data,trans);
// get the delay from tlmpkt
      delay = tli_data.delay; 
   endtask: b_transport      

// nb_transport_fw() implementation for non blocking exports
   virtual function vmm_tlm::sync_e nb_transport_fw(int id, 
            T trans,
               ref vmm_tlm::phase_e ph, 
               ref int delay);
      
      tlmpkt tli_data;
      int sync;
// SV phase enum start from  0, where as SC phase enum starts from 1 
      int phase = ph + 1;
      if(map_tlmpkt_usrdata_key.exists(trans))
         tli_data = map_tlmpkt_usrdata_key[trans];
      else
      begin
         tli_data = new();
         map_usrdata_tlmpkt_key[tli_data] = trans;
         map_tlmpkt_usrdata_key[trans]    = tli_data; 
      end  
      tli_data = conv_userdata_to_tlmpkt(trans,tli_data);
         `vmm_debug(this.log,
         trans.psdisplay("In user package nb_transport_fw()"));
      sync = tli_imc.gbl_nb_transport_fw(port_name,tli_data,phase,delay,0);
      trans = conv_tlmpkt_to_userdata(tli_data,trans);
      $cast(ph,phase-1);
      case(sync)
         0: begin
            return vmm_tlm::TLM_ACCEPTED;
            end   
         1: begin
            return vmm_tlm::TLM_UPDATED;
            end
         2:begin
            return vmm_tlm::TLM_COMPLETED;
            end
      endcase
    endfunction

// nb_transport_bw() implementation for bidirectional ports
// required in SC-SV flow
   virtual function vmm_tlm::sync_e nb_transport_bw(int id, 
               T trans,
               ref vmm_tlm::phase_e ph, 
               ref int delay);
      tlmpkt tli_data;
      int sync,phase;
      `vmm_debug(this.log, 
         trans.psdisplay("from initiator nb_transport_bw()"));
      tli_data = map_tlmpkt_usrdata_key[trans];
      tli_data = conv_userdata_to_tlmpkt(trans,tli_data);   
      //map_tlmpkt_usrdata_key.delete(trans);
      $cast(phase,ph+1);
      sync = tli_imc.gbl_nb_transport_bw(port_name,tli_data,phase,delay,0);
      trans = conv_tlmpkt_to_userdata(tli_data,trans);
      $cast(ph,phase-1);
      case(sync)
         0: begin
            return vmm_tlm::TLM_ACCEPTED;
            end   
         1: begin
            return vmm_tlm::TLM_UPDATED;
            end
         2:begin
            return vmm_tlm::TLM_COMPLETED;
            end
      endcase
   endfunction

// write() implementation for analysis exports
   function write(int id = -1, T trans);
      tlmpkt tli_data;
      `vmm_debug(this.log,trans.psdisplay("from target write()"));
      tli_data = conv_userdata_to_tlmpkt(trans,tli_data);
      tli_imc.put_data_func(tli_data,port_name, 0);
      //tli_data = null;
   endfunction

endclass //vmm_tlm_target

class tli_tlm_nb_derived extends tli_tlm_nb_base;
   static tli_tlm_nb_derived objSingleton;
   local function new();
      super.new();
   endfunction

   static function tli_tlm_nb_derived get_singleton_obj();
      if(objSingleton == null) begin
         objSingleton = new();
      end

      return objSingleton;
   endfunction

   function int nb_transport_fw_call(string id,tlmpkt tli_data,ref int phase, ref int delay);
      T tr_data;
      vmm_tlm::phase_e ph;
      vmm_tlm::sync_e sync;
      vmm_tlm_port_base#(T) socket;
      if(nb_port_arr.exists(id)) 
         socket = nb_port_arr[id];
      else
         $display("Port not found !!! %s",id);
      if(map_usrdata_tlmpkt_key.exists(tli_data))
      begin
         tr_data = map_usrdata_tlmpkt_key[tli_data];  
      end
      else
      begin
         tr_data = new();
         map_tlmpkt_usrdata_key[tr_data] = tli_data;
         map_usrdata_tlmpkt_key[tli_data] = tr_data;
      end
      tr_data = conv_tlmpkt_to_userdata(tli_data,tr_data);
      $cast(ph,phase-1);
      sync = socket.nb_transport_fw(tr_data,ph,delay);
      tli_data = conv_userdata_to_tlmpkt(tr_data,tli_data);   
      $cast(phase,ph+1);
      case(sync)
         vmm_tlm::TLM_ACCEPTED:begin
                              return 0;
                              end
         vmm_tlm::TLM_UPDATED:begin
                              return 1;
                              end
         vmm_tlm::TLM_COMPLETED:begin
                              return 2;
                              end 
      endcase
   endfunction
   
   function int nb_transport_bw_call(string id,tlmpkt tli_resp,ref int phase,ref int delay);
      T resp_data;
      vmm_tlm::phase_e ph;
      vmm_tlm::sync_e sync;   
      vmm_tlm_port_base#(T) port;
      if(xport_arr.exists(id))
         port = xport_arr[id];
      else
         $display("Port not found !!!  %s",id);
      if(map_usrdata_tlmpkt_key.exists(tli_resp))  
         resp_data = map_usrdata_tlmpkt_key[tli_resp]; // TODO else error
      resp_data = conv_tlmpkt_to_userdata(tli_resp,resp_data);
      $cast(ph,phase-1);   
      sync = port.nb_transport_bw(resp_data,ph,delay);
      tli_resp = conv_userdata_to_tlmpkt(resp_data,tli_resp);   
      $cast(phase,ph+1);   
// Since SV enum has TLM_REFUSED which takes value 0. But SC doesn't have this.
// So converting into compatible values
      case(sync)
         vmm_tlm::TLM_ACCEPTED:begin
                              return 0;
                              end
         vmm_tlm::TLM_UPDATED:begin
                              return 1;
                              end
         vmm_tlm::TLM_COMPLETED:begin
                              return 2;
                              end 
      endcase
   endfunction

  function void write_call(string id, tlmpkt tli_data);
      T data;
      vmm_tlm_analysis_port_base#(T) port;
      if(ana_port_arr.exists(id))
         port = ana_port_arr[id];
      data = conv_tlmpkt_to_userdata(tli_data,data);
      port.write(data);
   endfunction
 
endclass


// These arrays are required to get object information 
// in the forked off process get_resp_process()
   static vmm_tlm_port_base#(T) xport_arr[string]; 
   string xport_names_q[$];

// These arrays are required to get object information 
// in the forked off process call_transport_process()
   vmm_tlm_port_base#(T) port_arr[string]; 
   string port_names_q[$];

// These arrays are required to get object information 
// in the forked off process call_nb_transport_process()
   static vmm_tlm_port_base#(T) nb_port_arr[string]; 
   string nb_port_names_q[$];

// These arrays are required to get object information 
// in the forked off process call_nb_transport_fw_process()
   vmm_tlm_port_base#(T) nb_fw_port_arr[string]; 
   string nb_fw_port_names_q[$];

// These arrays are required to get object information 
// in the forked off process call_write_process()
   static vmm_tlm_analysis_port_base#(T) ana_port_arr[string];
   string ana_port_names_q[$];

//---------------------------------------------------------------------------
//   @fn:   conv_userdata_to_tlmpkt
//   @brief:   Converts userdata to tlmpkt type
//
//   @details:  if tlmpkt obj is null, then only this function allocates new
//    tlmpkt obj, otherwise it converts userdata into the existed tlmpkt
//    obj which is required to update the response fields 
//---------------------------------------------------------------------------
static function tlmpkt conv_userdata_to_tlmpkt(T userdata, tlmpkt tli_data = null);
   if(tli_data == null)
      tli_data = new();
 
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
static function T conv_tlmpkt_to_userdata(tlmpkt tli_data, T userdata = null);

   if(userdata == null)
      userdata = new();
   userdata.byte_unpack(tli_data.PBA);
   return userdata;
endfunction



//-------------------------------------------------------------
//  @function      tli_tlm_bind
//  @brief
// This function should be called by SV producer/consumer
// to get binded to the respective port/export
//-------------------------------------------------------------
function tli_tlm_bind(vmm_tlm_base tlm_intf, vmm_tlm::intf_e port_type , string port_name);

   string scope;
   vmm_tlm_target trgt_inst;

// Register the port name with the scope
   register_unique_id(port_name,0);// Last argument 0, if VMM

// Create and Allocate the target class object
   trgt_inst = new("target",port_name,port_name);

// Check the port type and bind it with corresponding export
   case(port_type)

   vmm_tlm::TLM_BLOCKING_EXPORT:
   begin
      vmm_tlm_port_base#(T) m_port; 
      vmm_tlm_b_transport_export#(vmm_tlm_target,T) m_xport;
      m_xport = new(trgt_inst,port_name);
      $cast(m_port,tlm_intf);  
      m_port.tlm_bind(m_xport);
      end
   vmm_tlm::TLM_BLOCKING_PORT:
   begin
      vmm_tlm_export_base#(T) m_xport;
      vmm_tlm_b_transport_port#(vmm_tlm_target,
                                 T
                                 ) m_port;
      m_port = new(trgt_inst,port_name);
      $cast(m_xport,tlm_intf);
      m_port.tlm_bind(m_xport);   
      port_names_q.push_back(port_name);
      port_arr[port_name] = m_port;
// Since this is a blocking export, a process is forked off to call the
// function b_transport()
      fork
         call_transport_process();
      join_none
      end
   vmm_tlm::TLM_NONBLOCKING_FW_PORT:
   begin
      vmm_tlm_export_base#(T) m_xport;
      vmm_tlm_nb_transport_fw_port#(vmm_tlm_target,
                                 T) m_port;
      m_port = new(trgt_inst,port_name);
      $cast(m_xport,tlm_intf);
      m_port.tlm_bind(m_xport);
      nb_fw_port_names_q.push_back(port_name);
      nb_fw_port_arr[port_name] = m_port;
// Since this is a nonblocking fw port, a process is forked off to call the
// function nb_transport_fw()
      fork
         call_nb_transport_fw_process();
      join_none
   end
   vmm_tlm::TLM_NONBLOCKING_FW_EXPORT:
   begin
      vmm_tlm_nb_transport_fw_export#(vmm_tlm_target,
                              T) m_xport;
      vmm_tlm_port_base#(T) m_port;
      $cast(m_port, tlm_intf);
      m_xport = new(trgt_inst,port_name);
      m_port.tlm_bind(m_xport);
   end
   vmm_tlm::TLM_NONBLOCKING_PORT:
   begin
      vmm_tlm_export_base#(T) m_xport;
      vmm_tlm_nb_transport_port#(vmm_tlm_target,
                           T) m_port;
      m_port = new(trgt_inst,port_name);
      $cast(m_xport,tlm_intf);
      m_port.tlm_bind(m_xport);
      nb_port_names_q.push_back(port_name);
      nb_port_arr[port_name] = m_port;
      nb_obj[port_name] = tli_tlm_nb_derived::get_singleton_obj();
   end
   vmm_tlm::TLM_NONBLOCKING_EXPORT:
   begin
      vmm_tlm_nb_transport_export#(vmm_tlm_target,
                                 T) m_xport;
      vmm_tlm_port_base#(T) m_port;
      $cast(m_port, tlm_intf);
      m_xport = new(trgt_inst,port_name);
      m_port.tlm_bind(m_xport);
      xport_names_q.push_back(port_name);      
      xport_arr[port_name] = m_port;
      nb_obj[port_name] = tli_tlm_nb_derived::get_singleton_obj();
   end
   vmm_tlm::TLM_ANALYSIS_PORT:
   begin
   vmm_tlm_analysis_export_base#(T) m_xport;
   vmm_tlm_analysis_port#(vmm_tlm_target,T) m_port;
   m_port = new(trgt_inst,port_name);
   $cast(m_xport,tlm_intf);
   m_port.tlm_bind(m_xport);
   ana_port_names_q.push_back(port_name);
   ana_port_arr[port_name] = m_port;
   nb_obj[port_name] = tli_tlm_nb_derived::get_singleton_obj(); 
   end
   vmm_tlm::TLM_ANALYSIS_EXPORT:
   begin
      vmm_tlm_analysis_export#(vmm_tlm_target,T) m_xport;
      vmm_tlm_analysis_port_base#(T) m_port;
      $cast(m_port,tlm_intf);
      m_xport = new(trgt_inst,port_name);
      m_port.tlm_bind(m_xport);
    end
    endcase    
endfunction
//-------------------------------------------------------------
//  @task      call_transport_process
//  @brief
// a thread to call b_transport() to SV
//-------------------------------------------------------------
task automatic call_transport_process();
   T data;
   int delay = 0; 
   tlmpkt tli_data;
   string name = port_names_q.pop_back();
   vmm_tlm_port_base#(T) port =port_arr[name];
   forever begin
      tli_imc.get_data(tli_data,name);
      data = conv_tlmpkt_to_userdata(tli_data,data);
      delay = tli_data.delay; 
      port.b_transport(data,delay);
      tli_data.delay =delay;
      tli_data = conv_userdata_to_tlmpkt(data,tli_data);
      tli_imc.put_resp(tli_data,name,0); // Last argument 0, if VMM
      data = null;
   end
endtask 
//-------------------------------------------------------------
//  @task     call_nb_transport_fw_process
//  @brief
// a thread to call nb_transport_fw() unidirection to SV target
//-------------------------------------------------------------
task automatic call_nb_transport_fw_process();
   T data;
   vmm_tlm::phase_e ph = vmm_tlm::BEGIN_REQ;
   int delay = 0; 
   tlmpkt tli_data;
   string name = nb_fw_port_names_q.pop_back();
   vmm_tlm_port_base#(T) port = nb_fw_port_arr[name];
   forever begin
      tli_imc.get_data(tli_data,name);
      data = conv_tlmpkt_to_userdata(tli_data,data);
      port.nb_transport_fw(data,ph,delay);
// Since there is no bw call for response here,
// call put_resp simply without updating the data object.
// ********  This call is must and should *********.
      tli_imc.put_resp(tli_data,name,0); // Last argument 0, if VMM
      data = null;
   end
endtask 

endclass  // end package

//****************************************************************
//    @class:           vmm_channel_wrapper
//    @details:
//    This package is provided for VMM channel SV interface.
//    This package provides tli_channel_bind function which 
//    binds to a local channel and forks off process to poll
//    for data/resp on the channel.
//    This pacakge uses interface class methods of
//    global package to communicate data/response to the SC.
//****************************************************************
`vmm_channel(vmm_tlm_generic_payload)
class direction;
typedef enum {SV_2_SC_B = 0, SV_2_SC_NB, SC_2_SV_B, SC_2_SV_NB } dir_e;
endclass

class vmm_channel_wrapper #(type T = vmm_tlm_generic_payload, type T_channel = vmm_tlm_generic_payload_channel) extends direction;
T_channel chan_obj_arr[string]; 
string chans_id_q[$];
T map_usrdata_tlmpkt_key[tlmpkt];
tlmpkt map_tlmpkt_usrdata_key[T];
//-------------------------------------------------------------
//  @function      tli_channel_bind
//  @brief
// This function should be called by SV producer/consumer
//-------------------------------------------------------------
function tli_channel_bind(T_channel out, string channel_id, dir_e dir);
   string scope;
   T_channel in;
   in = new("tli","chan0",out.full_level,out.empty_level);
   out.connect(in);
// Register the ID with global package
   register_unique_id(channel_id,0); // Last argument 0, if VMM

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
function tlmpkt conv_userdata_to_tlmpkt(T userdata, tlmpkt tli_data = null);
   if(tli_data == null)
      tli_data = new();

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
function T conv_tlmpkt_to_userdata(tlmpkt tli_data, T userdata = null);

   if(userdata == null)
      userdata = new();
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
   T usr_data_obj;
   string id = chans_id_q.pop_front();
   T_channel chan = chan_obj_arr[id];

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
   T usr_data_obj;
   string id = chans_id_q.pop_front();
   T_channel chan = chan_obj_arr[id];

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
   T usr_obj;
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
   T usr_data_obj;
   string id = chans_id_q.pop_front();
   T_channel chan = chan_obj_arr[id];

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
      tli_imc.put_resp(data_obj,id, 0); // Last argument 0, if VMM
      
   end
endtask

task automatic channel_put_nb_process();
   tlmpkt data_obj;
   T usr_data_obj;
   string id = chans_id_q.pop_front();
   T_channel chan = chan_obj_arr[id];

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

task automatic put_resp_process(T data, string id);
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
   tli_imc.put_resp(data_obj,id,0); // Last argument 0, if VMM
endtask

endclass //channel class

`endif



/********************************************************************
*        Advantages of wrapper classes over packages
*       -------------------------------------------
*
* 1. No need to write a package again for payloads 
*    other than vmm_tlm_generic_payload.
* 2. Wrapper class can directly access the user payload, where as
*    packages needs the user payload class to be present inside a 
*    package, when multiple packages uses same payload class.  
* 3. Since the wrapper class is parameterized, this can be used
*    directly for non-vmm data payloads.
*********************************************************************/
