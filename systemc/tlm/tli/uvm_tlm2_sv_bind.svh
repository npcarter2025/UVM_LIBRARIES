/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/


`ifndef UVM_TLM2_SV_BIND
`define UVM_TLM2_SV_BIND

`include "uvm_pkg.sv"
`include "tli_global_pkg.sv"

package uvm_tlm2_sv_bind_pkg;

import uvm_pkg::*;
import global_pkg::*;

   typedef enum {UVM_TLM_B_INITIATOR,
                 UVM_TLM_B_TARGET,
                 UVM_TLM_NB_INITIATOR,
                 UVM_TLM_NB_TARGET,
                 UVM_TLM_ANALYSIS_PORT,
                 UVM_TLM_ANALYSIS_EXPORT
                 } uvm_tlm_typ_e;

class ok_to_create_in_connect extends uvm_report_catcher;
   virtual function action_e catch();
      if(get_id() == "ILLCRT" && get_severity() == UVM_FATAL) begin
         return CAUGHT;
      end
      return THROW;
   endfunction 
endclass

class uvm_tlm2_sv_bind #(type T = uvm_tlm_gp,
                         type P = uvm_tlm_phase_e,
                         type IF = uvm_tlm_if#(T,P) );
   
   static T map_usrdata_tlmpkt_key [tlmpkt];
   static tlmpkt map_tlmpkt_usrdata_key [T];

   class tli_tlm_sc_proxy extends uvm_component;
      local string m_id;
      
      function new(string name, uvm_component parent = null, string id);
         super.new(name,parent); 
         m_id = id;
      endfunction
      
      // b_transport() implementation
      // when SC is the target
      virtual task b_transport(T trans, uvm_tlm_time delay);      
         tlmpkt tli_data;

         tli_data = conv_userdata_to_tlmpkt(trans);
         tli_data.delay = delay.get_abstime(1e-12);

         // Call SC
         tli_imc.put_data(tli_data,m_id,1); // last argument is true if called from uvm tlm interface
         tli_imc.get_resp(tli_data,m_id);
         
         trans = conv_tlmpkt_to_userdata(tli_data,trans);
         delay.set_abstime(tli_data.delay, 1e-12); 
      endtask: b_transport      
      

      // nb_transport_fw() implementation
      // when SC is the initiator
      function uvm_tlm_sync_e nb_transport_fw(T trans,
                                              ref P ph,
                                              input uvm_tlm_time delay);
         tlmpkt tli_data;
         int sync;
         int phase = ph;
         int d = delay.get_abstime(1e-12);
         if(map_tlmpkt_usrdata_key.exists(trans))
            tli_data = map_tlmpkt_usrdata_key[trans];
         else
         begin
            tli_data = new();
            map_usrdata_tlmpkt_key[tli_data] = trans;
            map_tlmpkt_usrdata_key[trans]    = tli_data; 
         end
         tli_data = conv_userdata_to_tlmpkt(trans,tli_data);
         
         sync = tli_imc.gbl_nb_transport_fw(m_id, tli_data, phase, d, 1);
         
         trans = conv_tlmpkt_to_userdata(tli_data, trans);
         if (!$cast(ph, phase)) begin
            `uvm_fatal("SC/SV/NBPH/MISMTCH",
                       $psprintf("Nonblocking phase %0d from SC's nb_transport_fw() does not have a corresponding value in SV %s", phase, $typename(P)));
         end
         delay.set_abstime(d, 1e-12);
         
         case(sync)
          0: return UVM_TLM_ACCEPTED;
          1: return UVM_TLM_UPDATED;
          2: return UVM_TLM_COMPLETED;
         endcase

         `uvm_fatal("SC/SV/NBSYNC/INVLD",
                    $psprintf("Invalid sync %0d from SC's nb_transport_fw()",
                              sync));

         return UVM_TLM_COMPLETED;
      endfunction
      
      
      // nb_transport_bw() implementation
      // when SC is the target
      function uvm_tlm_sync_e nb_transport_bw(T trans, ref P ph,
                                              input uvm_tlm_time delay);
         tlmpkt tli_data;
         int sync, phase;
         int d;
         tli_data = map_tlmpkt_usrdata_key[trans];
         tli_data = conv_userdata_to_tlmpkt(trans,tli_data);
         phase = ph;
         d = delay.get_abstime(1e-12);
         
         sync = tli_imc.gbl_nb_transport_bw(m_id, tli_data, phase,d, 1);
         
         trans = conv_tlmpkt_to_userdata(tli_data,trans);
         if (!$cast(ph, phase)) begin
            `uvm_fatal("SC/SV/NBPH/MISMTCH",
                       $psprintf("Nonblocking phase %0d from SC's nb_transport_bw() does not have a corresponding value in SV %s", phase, $typename(P)));
         end
         delay.set_abstime(d, 1e-12);
         
         case(sync)
          0: return UVM_TLM_ACCEPTED;
          1: return UVM_TLM_UPDATED;
          2: return UVM_TLM_COMPLETED;
         endcase

         `uvm_fatal("SC/SV/NBSYNC/INVLD",
                    $psprintf("Invalid sync %0d from SC's nb_transport_bw()",
                              sync));

         return UVM_TLM_COMPLETED;
      endfunction
      
   endclass //tli_tlm_sc_proxy
   
   class tli_tlm_sc_proxy_subscriber extends uvm_subscriber#(T);
      string port_name;
      function new(string name, uvm_component parent, string id);
         super.new(name, parent);
         this.port_name = id;
      endfunction

      function void write(input T t);
         tlmpkt tli_data;
         tli_data = conv_userdata_to_tlmpkt(t,tli_data);
         tli_imc.put_data_func(tli_data,port_name,1);
         tli_data = null;
      endfunction
   
   endclass :tli_tlm_sc_proxy_subscriber

   static uvm_tlm_nb_initiator_socket_base#(T,P) nb_port_arr[string];
   static uvm_tlm_nb_target_socket_base#(T,P)    nb_xport_arr[string];  
   static uvm_analysis_port#(T)                  anal_port_arr[string];

   // Proxy class to forward the nb_transport_fw()
   // and nb_transport_bw() calls from SC to SV
   class tli_tlm_nb_proxy extends tli_tlm_nb_base;
     
      static tli_tlm_nb_proxy objSingleton;   
      local function new();
         super.new();
      endfunction
     
      static function tli_tlm_nb_proxy get_singleton_obj();
         if(objSingleton == null) begin
            objSingleton = new();
         end
         return objSingleton;
      endfunction
 
      function int nb_transport_fw_call(string id,
                                        tlmpkt tli_data,
                                        ref int phase, 
                                        ref int delay);
         T tr_data;
         P ph;
         uvm_tlm_sync_e sync;
         uvm_tlm_time d = new;
         uvm_tlm_nb_initiator_socket_base#(T,P) nb_init_skt;
         if(nb_port_arr.exists(id))
            nb_init_skt = nb_port_arr[id];
         else         
            `uvm_fatal("NB Proxy Initiator:"," Socket not available");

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
         if (!$cast(ph, phase)) begin
            `uvm_fatal("SC/SV/NBPH/MISMTCH",
                       $psprintf("Nonblocking phase %0d from SC's nb_transport_fw() does not have a corresponding value in SV %s", phase, $typename(P)));
         end
         d.set_abstime(delay, 1e-12);
         
         sync = nb_init_skt.nb_transport_fw(tr_data, ph, d);
         
         tli_data = conv_userdata_to_tlmpkt(tr_data, tli_data);
         phase = ph;
         delay = d.get_abstime(1e-12);

         return sync;
      endfunction
      
      function int nb_transport_bw_call(string id,
                                        tlmpkt tli_resp,
                                        ref int phase,
                                        ref int delay);
         T resp_data;
         P ph;
         uvm_tlm_sync_e sync;
         uvm_tlm_time d = new;
         uvm_tlm_nb_target_socket_base#(T,P) nb_trgt_skt;

         if(nb_xport_arr.exists(id))
            nb_trgt_skt = nb_xport_arr[id];
         else
            `uvm_fatal("NB Target Proxy:", "Socket Not found");

         if(map_usrdata_tlmpkt_key.exists(tli_resp))
            resp_data = map_usrdata_tlmpkt_key[tli_resp];
         resp_data = conv_tlmpkt_to_userdata(tli_resp,resp_data);
         if (!$cast(ph, phase)) begin
            `uvm_fatal("SC/SV/NBPH/MISMTCH",
                       $psprintf("Nonblocking phase %0d from SC's nb_transport_fw() does not have a corresponding value in SV %s", phase, $typename(P)));
         end
         d.set_abstime(delay, 1e-12);
         
         sync = nb_trgt_skt.nb_transport_bw(resp_data,ph,d);
         
         tli_resp = conv_userdata_to_tlmpkt(resp_data, tli_resp);
         delay = d.get_abstime(1e-12);
         phase = ph;
         return sync;
      endfunction
     
      function void write_call(string id, tlmpkt tli_data);
         T data;
         uvm_analysis_port#(T)   port;
         if(anal_port_arr.exists(id))
            port = anal_port_arr[id];
         data = conv_tlmpkt_to_userdata(tli_data,data);
         port.write(data);
      endfunction

 
   endclass
   
 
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
      uvm_default_packer.use_metadata = 1; 
      userdata.pack_bytes(tli_data.UBA);   
      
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
      uvm_default_packer.use_metadata = 1; 
      userdata.unpack_bytes(tli_data.UBA);
      return userdata;
   endfunction
   
  
   //
   // Process to forward SC->SV b_transport calls
   //
   static task call_b_transport_process(uvm_tlm_b_initiator_socket#(T) port,
                                        string name);
      T data;
      uvm_tlm_time delay = new; 
      tlmpkt tli_data;
      
      forever begin
         // Wait for SC call
         tli_imc.get_data(tli_data, name);
         
         data = conv_tlmpkt_to_userdata(tli_data, data);
         delay.set_abstime(tli_data.delay, 1e-12);
         
         port.b_transport(data, delay);
         
         tli_data.delay = delay.get_abstime(1e-12);
         tli_data = conv_userdata_to_tlmpkt(data, tli_data);

         // Send response back to SC
         tli_imc.put_resp(tli_data, name, 1); // Last argument 1, if UVM
         data = null;
      end
   endtask
    
   static function void connect(uvm_port_base #(IF) tlm_intf,
                                uvm_tlm_typ_e port_type,
                                string port_name);
      string scope;
      tli_tlm_sc_proxy trgt;
      tli_tlm_sc_proxy_subscriber subs;

      ok_to_create_in_connect cb = new();
      uvm_report_cb::add(null, cb, UVM_PREPEND);

      trgt = new({port_name, "::SC_Proxy_Target"}, null, port_name);
      subs = new({port_name, "::SC_Proxy_Subscriber"}, null, port_name);
      
      // Register the port name with the scope
      register_unique_id(port_name,1); // Last argument 1, if UVM
      
      // Check the port type and bind it with corresponding export
      case(port_type)

       // Connect a SV blocking initiator
       // to a SC blocking target
       UVM_TLM_B_TARGET:
          begin
             uvm_tlm_b_initiator_socket#(T) m_port; 
             uvm_tlm_b_target_socket#(tli_tlm_sc_proxy,T) m_xport;

             m_xport = new({port_name,"::SC_Proxy_Target_socket"}, null,trgt);
             if (!$cast(m_port, tlm_intf)) begin
                `uvm_fatal("uvm_tlm2_sv_bind::connect()",
                           $psprintf("Socket %s is not a uvm_tlm_b_initiator_socket#(%s)",tlm_intf.get_full_name(), $typename(T)))
             end
             m_port.connect(m_xport);
          end
       
       // Connect a SC blocking initiator
       // to a SV blocking target
       UVM_TLM_B_INITIATOR:
          begin
             uvm_tlm_b_target_socket_base#(T) m_xport;
             uvm_tlm_b_initiator_socket#(T) m_port;
             
             m_port = new({port_name,"::SC_Proxy_Initiator_Socket"}, null);
             if (!$cast(m_xport,tlm_intf)) begin
                `uvm_fatal("uvm_tlm2_sv_bind::connect()",
                           $psprintf("Socket %s is not a uvm_tlm_b_target_socket#(%s)", tlm_intf.get_full_name(),$typename(T)))
             end
             m_port.connect(m_xport);
             
             fork
                call_b_transport_process(m_port, port_name);
             join_none
          end
       
       // Connect a SC nonblocking initiator
       // to a SV nonblocking target
       UVM_TLM_NB_INITIATOR:
          begin
             uvm_tlm_nb_target_socket_base#(T,P) m_xport;
             uvm_tlm_nb_initiator_socket#(tli_tlm_sc_proxy,T,P) m_port;
             m_port = new({port_name,"::SC_Proxy_NB_Initiator_Socket"}, null,trgt);
             if (!$cast(m_xport, tlm_intf)) begin
                `uvm_fatal("uvm_tlm2_sv_bind::connect()",
                           $psprintf("Socket %s is not a uvm_tlm_nb_target_socket#(%s,%s)", tlm_intf.get_full_name(),$typename(T), $typename(P)))
             end
             m_port.connect(m_xport);
            nb_port_arr[port_name] = m_port; 
            nb_obj_uvm[port_name] = tli_tlm_nb_proxy::get_singleton_obj();
          end
       
       // Connect a SV nonblocking initiator
       // to a SC nonblocking target
       UVM_TLM_NB_TARGET:
          begin
             uvm_tlm_nb_initiator_socket_base#(T,P) m_port;
             uvm_tlm_nb_target_socket#(tli_tlm_sc_proxy,T,P) m_xport;
             m_xport = new({port_name,"::SC_Proxy_NB_Target_Socket"}, null,trgt);
             if (!$cast(m_port, tlm_intf)) begin
                `uvm_fatal("uvm_tlm2_sv_bind::connect()",
                           $psprintf("Socket %s is not a uvm_tlm_nb_initiator_socket#(%s,%s)", tlm_intf.get_full_name(),$typename(T), $typename(P)))
             end
             m_port.connect(m_xport);
             nb_xport_arr[port_name] = m_xport;  
             nb_obj_uvm[port_name] = tli_tlm_nb_proxy::get_singleton_obj();
          end

       // Connect a SC analysis port to a SV analysis export
       UVM_TLM_ANALYSIS_PORT:
          begin
            uvm_port_base #(uvm_tlm_if_base #(T,T)) imp;
            uvm_analysis_port#(T) m_port;
            m_port = new(port_name,subs);
            if(!$cast(imp,tlm_intf) ) begin
                `uvm_fatal("uvm_tlm2_sv_bind::connect()",
                           $psprintf("Socket %s is not of type uvm_tlm_if_base#(%s,%s), Make sure the third template argument is set uvm_tlm2_sv_bind#(T,P,uvm_tlm_if_base#(T,T))", tlm_intf.get_full_name(),$typename(T), $typename(P)))
            end
            m_port.connect(imp);
            anal_port_arr[port_name] = m_port;
            nb_obj_uvm[port_name] = tli_tlm_nb_proxy::get_singleton_obj(); 
          end
       
       // Connect a SV analysis port to a SC analysis export
       UVM_TLM_ANALYSIS_EXPORT:
          begin
            uvm_analysis_port#(T) m_port;
            if(!$cast(m_port,tlm_intf) ) begin
                `uvm_fatal("uvm_tlm2_sv_bind::connect()",
                           $psprintf("Socket %s is not of type uvm_tlm_if_base#(%s,%s), Make sure the third template argument is set uvm_tlm2_sv_bind#(T,P,uvm_tlm_if_base#(T,T))", tlm_intf.get_full_name(),$typename(T), $typename(P)))
            end
            m_port.connect(subs.analysis_export);
          end
      endcase

      uvm_report_cb::delete(null, cb);
   endfunction
   
endclass

endpackage

`endif
