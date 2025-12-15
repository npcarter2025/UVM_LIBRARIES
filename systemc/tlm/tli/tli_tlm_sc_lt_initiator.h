/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/
#ifndef _TLI_TLM_SC_LT_INITIATOR_H_
#define _TLI_TLM_SC_LT_INITIATOR_H_

#include "tli_tlm_sc_lt_initiator_hh.h"
#include <typeinfo>
#include <sstream>

//------------------------------------------------------------------------------------
//
// tli_tlm_sc_lt_initiator : TLI adapter VMM --> TLM2 with VMM = LT initiator
//
// See file tli_tlm_sc_lt_initiator.h for full description
//
//------------------------------------------------------------------------------------
template<
   unsigned int BUSWIDTH,
   typename TYPES,
   int N,
   sc_core::sc_port_policy POL
   >
tli_tlm_sc_lt_initiator<BUSWIDTH,TYPES,N,POL>::tli_tlm_sc_lt_initiator(sc_core::sc_module_name name,
         std::string channel_id,
         const unsigned int ID,
         bool is_sv_vmmtlm,
         bool is_uvm) : 
      sc_module(name), 
      m_ID(ID),
      m_tlm_dpi("tli_tlm_sc_lt_initiator", channel_id, ID),
      m_debug_flag(false),
      m_vmmtlm(is_sv_vmmtlm)
{
      
   SC_THREAD(driver);
   m_socket.bind(*this);   
   if(is_uvm)  
      m_pck = new tli_pack_data(TLI_UVM_PACK);
   else
      m_pck = new tli_pack_data(TLI_VMM_PACK);
}

// driver: the main process that propagates transactions from the
// SV to SystemC sockets

template<
   unsigned int BUSWIDTH,
   typename TYPES,
   int N,
   sc_core::sc_port_policy POL
   >
void tli_tlm_sc_lt_initiator<BUSWIDTH,TYPES,N,POL>::driver()
{
   sc_core::sc_time delay= sc_core::SC_ZERO_TIME;
   int delay_i = 0; 
   while (1)
   {
      typename TYPES::tlm_payload_type gp;
#ifndef USER_PAYLOAD
      gp.set_data_ptr(NULL); 
      gp.set_byte_enable_ptr(NULL);
#endif
      if (m_debug_flag) debug_print("transaction start", 0);

// dpi call to get the transaction object
      m_tlm_dpi.peek(*m_pck, &gp, delay_i);
// unpack the packed data to tlm generic payload
      tli_conv2_unpack_tlmgp(*m_pck, gp );
      if (m_debug_flag) debug_print("b_transport() starts", &gp);
// call TLM2.0 transport call to send the transaction to SC
      if(m_vmmtlm)
         delay = sc_time(delay_i,SC_PS);
      m_socket->b_transport(gp, delay);
      m_tlm_dpi.pop();

      if (m_debug_flag) debug_print("b_transport() done", &gp);

      if (m_vmmtlm) {
         delay_i = static_cast<int>(delay.to_double());
      }else{
         wait(delay);
      }
#ifndef USER_PAYLOAD
#ifdef TLI_DEBUG
      if(m_tblog_flag)
         sc_snps::tblog
            << "TLI SC LT Initiator done with the trans:\n"
            << gp << "\n"
            << TBLOG_VAR(gp)
            << sc_snps::end;
#endif
#endif
// dpi call to update the response
      m_pck->reset();
// pack the generic payload data
      tli_conv2_pack_tlmgp( *m_pck, gp );
      m_tlm_dpi.update(*m_pck,&gp,delay_i);

#ifndef USER_PAYLOAD
      if (gp.get_data_ptr()) {
          delete [] gp.get_data_ptr();
      }
      if (gp.get_byte_enable_ptr()) {
          delete [] gp.get_byte_enable_ptr();
      }
#endif

      if (m_debug_flag) debug_print("transaction completed", 0);
   }
}

// Enable/disable printing debug statements             
template<
   unsigned int BUSWIDTH,
   typename TYPES,
   int N,
   sc_core::sc_port_policy POL
   >
bool tli_tlm_sc_lt_initiator<BUSWIDTH,TYPES,N,POL>::debug_enable(bool new_setting)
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
void tli_tlm_sc_lt_initiator<BUSWIDTH,TYPES,N,POL>::debug_print(const char* msg, const typename TYPES::tlm_payload_type* gp) const
{
   tlm::tlm_generic_payload tlmgp;
   std::ostringstream S;
   S << "TLI dbg tli_tlm_sc_lt_initiator(ID=" << m_ID << ") at "
     << sc_core::sc_time_stamp() << " " << msg  << "\n";

#ifndef USER_PAYLOAD
   if (gp)
      S << "TLI dbg   gp: " << *gp << "\n";
#endif
   IO_PRINTF(const_cast<char*>(S.str().c_str()));
}
#endif
