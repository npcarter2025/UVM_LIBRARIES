/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/
#ifndef _TLI_TLM_SV2SC_AT_PHASE_H_
#define _TLI_TLM_SV2SC_AT_PHASE_H_

#include "tli_tlm_sv2sc_at_phase_hh.h"
#include <string>
template<
   unsigned int BUSWIDTH,
   typename TYPES,
   int N,
   sc_core::sc_port_policy POL
   >
tli_tlm_sv2sc_at_phase<BUSWIDTH,TYPES,N,POL>::tli_tlm_sv2sc_at_phase(sc_core::sc_module_name name,
      std::string channel_id,
      const unsigned int ID,
      bool is_uvm) : 
   sc_module(name), m_ID(ID), m_tlm_dpi("m_tlm_dpi", channel_id, ID),
   m_socket("m_socket"),
   m_debug_flag(false),
   m_channel_id(channel_id)
{
   m_socket(*this);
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
void tli_tlm_sv2sc_at_phase<BUSWIDTH,TYPES,N,POL>::invalidate_direct_mem_ptr(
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
tlm::tlm_sync_enum tli_tlm_sv2sc_at_phase<BUSWIDTH,TYPES,N,POL>::nb_transport_bw(
               typename TYPES::tlm_payload_type &payload,
               typename TYPES::tlm_phase_type &phase,
               sc_core::sc_time &delta)
{
   int sync,delay;
#ifndef USER_PAYLOAD
#ifdef TLI_DEBUG
      if(m_tblog_flag)
         sc_snps::tblog
            << "TLI SV2SC AT receives bw transaction:\n"
            << payload << "\n"
            << TBLOG_VAR(payload)
            << sc_snps::end;
#endif
#endif
   m_pck->reset(); 
   delay = static_cast<int>(delta.to_double());
   tli_conv2_pack_tlmgp(*m_pck,payload);
   int ph = phase;   
   sync = m_tlm_dpi.call_nb_bw(&payload,*m_pck,ph,delay);
   tli_conv2_unpack_tlmgp(*m_pck,payload);
   phase = (typename TYPES::tlm_phase_type)ph;  
   delta = sc_time(delay,SC_PS);
   return (tlm::tlm_sync_enum)sync;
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
int tli_tlm_sv2sc_at_phase<BUSWIDTH,TYPES,N,POL>::driver(void* sysc_obj,int& phase,int& delay)
{
   unsigned char *ptr = 0;
   typename TYPES::tlm_payload_type *gp = reinterpret_cast<typename TYPES::tlm_payload_type*>(sysc_obj);
   typename TYPES::tlm_phase_type ph;
   sc_time delay_ps;
   tlm::tlm_sync_enum return_value;
   delay_ps = sc_time(delay,SC_PS);
   ph = (typename TYPES::tlm_phase_type)phase;
   if(m_debug_flag) debug_print("transaction start", 0);
   tli_conv2_unpack_tlmgp(*m_pck,*gp);
   return_value = m_socket->nb_transport_fw(*gp,ph,delay_ps);
   phase = ph;
   delay = static_cast<int>(delay_ps.to_double());    
   m_pck->reset();
   tli_conv2_pack_tlmgp(*m_pck,*gp); 
   return return_value;    
}

// Enable/disable printing debug statements             
template<
   unsigned int BUSWIDTH,
   typename TYPES,
   int N,
   sc_core::sc_port_policy POL
   >
bool tli_tlm_sv2sc_at_phase<BUSWIDTH,TYPES,N,POL>::debug_enable(bool new_setting)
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
void tli_tlm_sv2sc_at_phase<BUSWIDTH,TYPES,N,POL>::debug_print(const char* msg, const typename TYPES::tlm_payload_type* gp) const
{
   std::ostringstream S;
   S << "TLI dbg tli_tlm_sv2sc_at_phase(ID=" << m_ID << ") at "
     << sc_core::sc_time_stamp() << " " << msg  << "\n";
#ifndef USER_PAYLOAD 
   if (gp)
   S << "TLI dbg   gp: " << *gp << "\n";
#endif
   IO_PRINTF(const_cast<char*>(S.str().c_str()));
}

#endif
