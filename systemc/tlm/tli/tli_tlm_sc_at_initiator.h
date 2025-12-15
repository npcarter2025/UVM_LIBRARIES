/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/
#ifndef _TLI_TLM_SC_AT_INITIATOR_H_
#define _TLI_TLM_SC_AT_INITIATOR_H_

#include "tli_tlm_sc_at_initiator_hh.h"
#include <string>

//------------------------------------------------------------------------------------
//
// tli_tlm_sc_at_initiator : TLI adapter VMM --> TLM2 with VMM = AT initiator
//
// See file tli_tlm_sc_at_initiator.h for full description
//
//------------------------------------------------------------------------------------
template<
   unsigned int BUSWIDTH,
   typename TYPES,
   int N,
   sc_core::sc_port_policy POL
   >
tli_tlm_sc_at_initiator<BUSWIDTH,TYPES,N,POL>::tli_tlm_sc_at_initiator(sc_core::sc_module_name name,
      std::string channel_id,
      const unsigned int ID,
      bool is_uvm,
      sc_core::sc_time end_rsp_delay):
   sc_module(name), m_ID(ID), m_tlm_dpi("m_tlm_dpi", channel_id, ID),
   m_socket("m_socket"),
   m_send_end_rsp_PEQ("send_end_rsp_PEQ"),   
   m_debug_flag(false),
   m_end_rsp_delay(end_rsp_delay),
   m_channel_id(channel_id)
{
   m_socket(*this);
   SC_THREAD(driver);
   SC_THREAD(send_end_rsp_method);
   sensitive << m_send_end_rsp_PEQ.get_event();
   dont_initialize();
   
   if(is_uvm)  
      m_pck = new tli_pack_data(TLI_UVM_PACK);
   else
      m_pck = new tli_pack_data(TLI_VMM_PACK);
            

}

template<
   unsigned int BUSWIDTH,
   typename TYPES,
   int N,
   sc_core::sc_port_policy POL
   >
void tli_tlm_sc_at_initiator<BUSWIDTH,TYPES,N,POL>::invalidate_direct_mem_ptr(
            sc_dt::uint64 start_range, sc_dt::uint64 end_range)
{
   std::ostringstream msg;
   msg.str("");
   msg << "Initiator: " << m_ID << " Not implemented";
}
/************************************************************************ 
   nb_transport_bw()
   This function is called by the target.
   Its a nonblocking backward interface method call.
   - It checks with the existing map for the given gp reference
   - Supported phass are BEGIN_RESP and END_REQ. 
          Other two phases are not valid according to TLM2.0
 **************************************************************************/
template<
   unsigned int BUSWIDTH,
   typename TYPES,
   int N,
   sc_core::sc_port_policy POL
   >
tlm::tlm_sync_enum tli_tlm_sc_at_initiator<BUSWIDTH,TYPES,N,POL>::nb_transport_bw(
               typename TYPES::tlm_payload_type &payload,
               typename TYPES::tlm_phase_type &phase,
               sc_core::sc_time &delta)
{
   std::ostringstream msg;
   msg.str("");
   msg << "Initiator: " << m_ID 
      << " nb_transport_bw implementation";
   tlm::tlm_sync_enum status = tlm::TLM_COMPLETED;
   typename waiting_bw_path_map::iterator gp_pair; //create iterator for map
   gp_pair = m_waiting_bw_path_map.find(&payload);
   if(gp_pair == m_waiting_bw_path_map.end())
   {
// The transaction pointer used by the backward path call
// does not belong to this initiator, this is a major error.
      msg << "Initiator: " << m_ID << "Received invalid transaction pointer";
   }
   else{
      switch(phase)
      {

// Target has responded with END_REQ, this is a 4 phase transaction.
// Verify the previous current tracking enum is Rcved_ACCEPTED.
// Set the tracking enum to Rcved_END_REQ
 
         case tlm::END_REQ:
            if(gp_pair->second == Rcved_ACCEPTED){
               m_enable_next_request_event.notify(SC_ZERO_TIME);
               gp_pair->second = Rcved_END_REQ;
               status = tlm::TLM_ACCEPTED;      
            }else{
            msg << "Initiator:" << m_ID << "Unexpected END REQ";
            }
         break;

// Target has responded with BEGIN_RESP, the style could be
// 2,3 or 4 phase. Decode the previous tracking enum

         case tlm::BEGIN_RESP:
// Respond to begin-response  --> 2-phase style

            if(gp_pair->second == Rcved_UPDATED){
               m_enable_next_request_event.notify(SC_ZERO_TIME);
               m_waiting_bw_path_map.erase(&payload);
               m_send_end_rsp_PEQ.notify(payload, m_end_rsp_delay);
               status = tlm::TLM_ACCEPTED; 
// Respond to begin-response when the target has omitted
// the END_REQ timing point. Its a 3 phase style

            }else if(gp_pair->second == Rcved_ACCEPTED){
               m_waiting_bw_path_map.erase(&payload);
// Use payload event queue to schedule sendind the END_RESP
               m_send_end_rsp_PEQ.notify(payload, m_end_rsp_delay);
               m_enable_next_request_event.notify(SC_ZERO_TIME);
               status = tlm::TLM_ACCEPTED; 
// Respond to begin-response --> 4-phase style

            }else if(gp_pair->second == Rcved_END_REQ){
               m_waiting_bw_path_map.erase(&payload);
// Use payload event queue to schedule sendind the END_RESP
               m_send_end_rsp_PEQ.notify(payload, m_end_rsp_delay);
               status = tlm::TLM_ACCEPTED; 
// Invalid phase for backward path
            }else{
               msg<<"Initiator:"<<m_ID<<"Unexpected BEGIN_RESP";
            }
         break;
         case tlm::BEGIN_REQ:
         case tlm::END_RESP:
            msg<<"Initiator:"<<m_ID<<" Illegal phase on Backward path";
         break;
     }//switch
   }//if
   return status;
}

/*******************************************************************
driver: the main process that propagates transactions from the
    VMM channel to SystemC sockets
********************************************************************/
template<
   unsigned int BUSWIDTH,
   typename TYPES,
   int N,
   sc_core::sc_port_policy POL
   >
void tli_tlm_sc_at_initiator<BUSWIDTH,TYPES,N,POL>::driver()
{
   sc_core::sc_time delay= sc_core::SC_ZERO_TIME;
   unsigned char *ptr = 0;
   typename TYPES::tlm_payload_type *gp;
   typename TYPES::tlm_phase_type phase = static_cast<typename TYPES::tlm_phase_type>(tlm::BEGIN_REQ); 
   tlm::tlm_sync_enum return_value;
   while (1)
   {
      gp = m_gp_mm.allocate();   
#ifndef USER_PAYLOAD
      gp->acquire();
#endif
      if(m_debug_flag) debug_print("transaction start", 0);
// dpi call to get the transaction object
      m_tlm_dpi.peek(*m_pck,gp);
      tli_conv2_unpack_tlmgp(*m_pck,*gp);
      phase = static_cast<typename TYPES::tlm_phase_type>(tlm::BEGIN_REQ);
      delay = SC_ZERO_TIME;   
      return_value = m_socket->nb_transport_fw(*gp, phase,delay);
#ifndef USER_PAYLOAD
#ifdef TLI_DEBUG
      if(m_tblog_flag)
         sc_snps::tblog
            << "TLI SC AT Initiator sends transaction:\n"
            << *gp << "\n"
            << TBLOG_VAR(*gp)
            << sc_snps::end;
#endif
#endif
      m_tlm_dpi.pop();
      switch(return_value)
      {
// The target returned COMPLETED, this is a 1-phase transaction.
// Wait the annotated delay
// Return the trasaction to the vmm channel.

         case tlm::TLM_COMPLETED:
            wait(delay + m_end_rsp_delay);
#ifndef USER_PAYLOAD
#ifdef TLI_DEBUG
            if(m_tblog_flag)
               sc_snps::tblog
                  << "TLI SC AT Initiator completed transaction:\n"
                  << *gp << "\n"
                  << TBLOG_VAR(*gp)
                  << sc_snps::end;
#endif
#endif

            m_pck->reset();
            tli_conv2_pack_tlmgp( *m_pck, *gp );
            m_tlm_dpi.update(*m_pck,gp);
#ifndef USER_PAYLOAD
            gp->release();
#endif
            if (m_debug_flag) debug_print("transaction completed", 0);
         break;
// Target returned UPDATED, this will be 2-phase transaction.
// Add the transaction pointer to the waiting backward path map
// Set tracking enum to Rcved_UPDATED
// Wait the annotated delay
         case tlm::TLM_UPDATED:
            if(phase == static_cast<typename TYPES::tlm_phase_type>(tlm::END_REQ))
            {
               m_waiting_bw_path_map.insert(
               std::make_pair(gp,Rcved_UPDATED));
               wait(delay);
               if(m_debug_flag) 
               debug_print("transaction waiting for \
                  begin-response on backward path",0);
            }else if(phase == static_cast<typename TYPES::tlm_phase_type>(tlm::BEGIN_RESP))
            {
// Target is discarding END_REQ phase, directly responding
// with BEGIN_RESP to BEGIN_REQ
// Use payload event queue to schedule sendind the END_RESP
               m_send_end_rsp_PEQ.notify(*gp, m_end_rsp_delay);
            }
            else{
               if(m_debug_flag) debug_print("Unexpected phase \
                  for UPDATED return from the target",0);
            }
         break;
// Target returned ACCEPTED this will be 4-phase transaction
// Add the transaction pointer to the waiting backward path map
// Set tracking enum to Rcved_END_REQ when END_REQ is active.
// Wait for the target to respond to enable next request.

         case tlm::TLM_ACCEPTED:
            m_waiting_bw_path_map.insert(std::make_pair(gp,Rcved_ACCEPTED));
            wait(m_enable_next_request_event);
         break;
         default: 
            if(m_debug_flag) debug_print("WARNING!!Unexpected response to Begin Req",gp);
         break;
      }     //switch  end
   }//while
}

/***********************************************************************
   This thread waits for a PEQ event on response to send end_resp call 
   to the target. After this, it will update the trasaction object
   which will notify the vmm_data ::ENDED to the VMM Master 
*************************************************************************/

template<
   unsigned int BUSWIDTH,
   typename TYPES,
   int N,
   sc_core::sc_port_policy POL
   >
void tli_tlm_sc_at_initiator<BUSWIDTH,TYPES,N,POL>::send_end_rsp_method(void)
{
   while(1)
   {  
      typename TYPES::tlm_payload_type* gptr;
// Process all tranasctions scheduled for current time,
// a return value of NULL indicates that the PEQ is empty at this time
      while((gptr = m_send_end_rsp_PEQ.get_next_transaction()) != NULL)
      {
#ifndef USER_PAYLOAD
#ifdef TLI_DEBUG
         if(m_tblog_flag)
            sc_snps::tblog
               << "TLI SC AT Initiator completed transaction:\n"
               << *gptr << "\n"
               << TBLOG_VAR(*gptr)
               << sc_snps::end;
#endif
#endif

         m_pck->reset();
         tli_conv2_pack_tlmgp( *m_pck, *gptr );
         m_tlm_dpi.update(*m_pck,gptr);
         if (m_debug_flag) debug_print("transaction completed", 0);
         typename TYPES::tlm_phase_type phase = static_cast<typename TYPES::tlm_phase_type>(tlm::END_RESP);
         sc_time delay        = SC_ZERO_TIME;
         tlm::tlm_sync_enum return_value = 
            m_socket->nb_transport_fw(*gptr,phase,delay);
         if(return_value != tlm::TLM_COMPLETED)
         {
            if (m_debug_flag)
               debug_print("WARNING!!Unknown return value for END_RESP",gptr);
         }
#ifndef USER_PAYLOAD
         gptr->release();
#endif
      }//while
      wait(m_send_end_rsp_PEQ.get_event());
   }//while(1)
}
// Enable/disable printing debug statements             
template<
   unsigned int BUSWIDTH,
   typename TYPES,
   int N,
   sc_core::sc_port_policy POL
   >
bool tli_tlm_sc_at_initiator<BUSWIDTH,TYPES,N,POL>::debug_enable(bool new_setting)
{
   m_debug_flag = false;
   m_tblog_flag = false;
#ifdef TLI_DEBUG
   if(new_setting & TLI_TLM_TBLOG) m_tblog_flag = true;
   if(new_setting & TLI_TLM_DEBUG) m_debug_flag = true;
   m_tlm_dpi.debug_enable(new_setting);
#endif
   return 0;
}

// Print a debug statement
template<
   unsigned int BUSWIDTH,
   typename TYPES,
   int N,
   sc_core::sc_port_policy POL
   >
void tli_tlm_sc_at_initiator<BUSWIDTH,TYPES,N,POL>::debug_print(const char* msg, const typename TYPES::tlm_payload_type* gp) const
{
   std::ostringstream S;
   S << "TLI dbg tli_adpt_vmm_tlmgp_ATi(ID=" << m_ID << ") at "
     << sc_core::sc_time_stamp() << " " << msg  << "\n";
#ifndef USER_PAYLOAD 
   if (gp)
   S << "TLI dbg   gp: " << *gp << "\n";
#endif
   IO_PRINTF(const_cast<char*>(S.str().c_str()));
}

#endif
