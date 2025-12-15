/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/
#ifndef _TLI_TLM_SC_LT_TARGET_H_
#define _TLI_TLM_SC_LT_TARGET_H_

#include "tli_tlm_sc_lt_target_hh.h"

template<
   unsigned int BUSWIDTH,
   typename TYPES,
   int N,
   sc_core::sc_port_policy POL
   >
tli_tlm_sc_lt_target<BUSWIDTH,TYPES,N,POL>::tli_tlm_sc_lt_target(sc_core::sc_module_name name,
                std::string channel_id,
               const unsigned int ID,
               bool is_sv_vmmtlm,
               bool is_uvm):
      sc_module(name),
      m_tlm_dpi("m_tlm_dpi",channel_id,ID),
      m_debug_flag(false),
      m_ID(ID),
      m_channel_id(channel_id),
      m_vmmtlm(is_sv_vmmtlm)
{
   m_socket.bind(*this);
//Register the fifo with TLI using G_map
   G_map.insert(std::make_pair(channel_id, &tgt_fifo));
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
void tli_tlm_sc_lt_target<BUSWIDTH,TYPES,N,POL>::b_transport(
         typename TYPES::tlm_payload_type &payload,
         sc_core::sc_time &delay)
{
   typename TYPES::tlm_payload_type *gptr;
   if(m_debug_flag)
      debug_print("b_transport payload:", &payload);
// pack the generic payload data
   m_pck->reset();
   tli_conv2_pack_tlmgp(*m_pck,payload);   
// dpi call to put the packed data
   int delay_i;
   if(m_vmmtlm){
      delay_i = static_cast<int>(delay.to_double());  
      m_tlm_dpi.put(*m_pck,&payload,delay_i);
   }else{
      m_tlm_dpi.put(*m_pck,&payload);
   }
#ifndef USER_PAYLOAD
#ifdef TLI_DEBUG
   if(m_tblog_flag)
      sc_snps::tblog
         << "TLI SC LT Target received transaction:\n"
         << payload << "\n"
         << TBLOG_VAR(payload)
         << sc_snps::end;
#endif
#endif
// wait for the transaction response
   wait(tgt_fifo.data_written_event());
// Get the payload pointer from the fifo
   gptr = reinterpret_cast<typename TYPES::tlm_payload_type*>(tgt_fifo.read());
// call the get function to get the response(packed data)
   if(m_vmmtlm){
      m_tlm_dpi.get(*m_pck,gptr,delay_i);
      delay = sc_time(delay_i,SC_PS);
   }else{
      m_tlm_dpi.get(*m_pck,gptr);
   }
// Unpack the packed data into generic payload
   tli_conv2_unpack_tlmgp(*m_pck,payload);
#ifndef USER_PAYLOAD
#ifdef TLI_DEBUG
   if(m_tblog_flag)
      sc_snps::tblog
         << "TLI SC LT Target completed transaction:\n"
         << payload << "\n"
         << TBLOG_VAR(payload)
         << sc_snps::end;
#endif
#endif

   if(m_debug_flag)
      debug_print("update b_transport payload:", &payload);
}

// Enable/disable printing debug statements             
template<
   unsigned int BUSWIDTH,
   typename TYPES,
   int N,
   sc_core::sc_port_policy POL
   >
bool tli_tlm_sc_lt_target<BUSWIDTH,TYPES,N,POL>::debug_enable(bool new_setting)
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
void tli_tlm_sc_lt_target<BUSWIDTH,TYPES,N,POL>::debug_print(const char* msg, const typename TYPES::tlm_payload_type* gp) const
{
   std::ostringstream S;
   S << "TLI dbg tli_tlm_sc_lt_target at " 
     << sc_core::sc_time_stamp() << " " << msg  << "\n";
#ifndef USER_PAYLOAD 
   if (gp)
      S << "TLI dbg   gp: " << *gp << "\n";
#endif
   IO_PRINTF(const_cast<char*>(S.str().c_str()));
}
#endif
