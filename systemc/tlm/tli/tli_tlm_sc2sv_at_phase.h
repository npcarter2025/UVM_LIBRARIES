/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/
#ifndef TLI_TLM_SC2SV_AT_PHASE_H_
#define TLI_TLM_SC2SV_AT_PHASE_H_

#include "tli_tlm_sc2sv_at_phase_hh.h"

//===============================================================
//  Constructor
//===============================================================
template<
   unsigned int BUSWIDTH,
   typename TYPES,
   int N,
   sc_core::sc_port_policy POL
   >
tli_tlm_sc2sv_at_phase<BUSWIDTH,TYPES,N,POL>::tli_tlm_sc2sv_at_phase(sc_core::sc_module_name name,
                  std::string channel_id,
                  const unsigned int ID,
                  bool is_uvm):
            sc_module(name),
            m_mirror("m_mirror",channel_id,ID),
            m_ID(ID),
            m_channel_id(channel_id),
            m_debug_flag(0),
            m_tblog_flag(0)
{
   m_socket(*this);
   if(is_uvm)  
      m_pck = new tli_pack_data(TLI_UVM_PACK);
   else
      m_pck = new tli_pack_data(TLI_VMM_PACK);
  
}

//===============================================================
//   nb_transport_fw implementation calls from initiators
//===============================================================
template<
   unsigned int BUSWIDTH,
   typename TYPES,
   int N,
   sc_core::sc_port_policy POL
   >
tlm::tlm_sync_enum tli_tlm_sc2sv_at_phase<BUSWIDTH,TYPES,N,POL>::nb_transport_fw
            (typename TYPES::tlm_payload_type &gp
            ,typename TYPES::tlm_phase_type &phase
            ,sc_core::sc_time &delay_time)
{
   int sync,delay,ph;
#ifndef USER_PAYLOAD
#ifdef TLI_DEBUG
      if(m_tblog_flag)
         sc_snps::tblog
            << "TLI SC2SV AT receives fw transaction:\n"
            << gp << "\n"
            << TBLOG_VAR(gp)
            << sc_snps::end;
#endif
#endif
   m_pck->reset(); 
   ph = phase;
   delay = static_cast<int>(delay_time.to_double());
// pack the generic payload data
   tli_conv2_pack_tlmgp(*m_pck,gp);  
   sync = m_mirror.call_nb_fw(&gp,*m_pck,ph,delay);
   tli_conv2_unpack_tlmgp(*m_pck,gp);  
   phase = (typename TYPES::tlm_phase_type)ph;
   delay_time = sc_time(delay,SC_PS);
   return (tlm::tlm_sync_enum)sync;
}//end nb_trasnsport_fw

template<
   unsigned int BUSWIDTH,
   typename TYPES,
   int N,
   sc_core::sc_port_policy POL
   >
int tli_tlm_sc2sv_at_phase<BUSWIDTH,TYPES,N,POL>::driver(void* sysc_obj, int& phase, int& delay)
{
   tlm::tlm_sync_enum status;
   typename TYPES::tlm_phase_type ph;
   sc_core::sc_time delay_ps = sc_time(delay,SC_PS);
   typename TYPES::tlm_payload_type* gp = reinterpret_cast<typename TYPES::tlm_payload_type*>(sysc_obj);
   tli_conv2_unpack_tlmgp(*m_pck,*gp);  
   ph = (typename TYPES::tlm_phase_type)phase;
   status = m_socket->nb_transport_bw(*gp,ph,delay_ps);
   tli_conv2_pack_tlmgp(*m_pck,*gp);  
   phase = ph;
   delay = static_cast<int>(delay_ps.to_double());
   return status;
}

//Not implemented here but required by interface
template<
   unsigned int BUSWIDTH,
   typename TYPES,
   int N,
   sc_core::sc_port_policy POL
   >
bool tli_tlm_sc2sv_at_phase<BUSWIDTH,TYPES,N,POL>::get_direct_mem_ptr
   (typename TYPES::tlm_payload_type &payload,
      tlm::tlm_dmi &data)
{
   return false;
}
   
//Not implemented here but required by interface
template<
   unsigned int BUSWIDTH,
   typename TYPES,
   int N,
   sc_core::sc_port_policy POL
   >
unsigned int tli_tlm_sc2sv_at_phase<BUSWIDTH,TYPES,N,POL>::transport_dbg
      ( typename TYPES::tlm_payload_type &payload)
{
   return false;
}

//==============================================================================
//  b_transport implementation calls from initiators 
//
//=============================================================================
template<
   unsigned int BUSWIDTH,
   typename TYPES,
   int N,
   sc_core::sc_port_policy POL
   >
void                                        
tli_tlm_sc2sv_at_phase<BUSWIDTH,TYPES,N,POL>::b_transport
( typename TYPES::tlm_payload_type  &payload                // ref to  Generic Payload 
, sc_core::sc_time          &delay_time             // delay time 
)
{
}

// Enable/disable printing debug statements             
template<
   unsigned int BUSWIDTH,
   typename TYPES,
   int N,
   sc_core::sc_port_policy POL
   >
bool tli_tlm_sc2sv_at_phase<BUSWIDTH,TYPES,N,POL>::debug_enable(bool new_setting)
{
   m_debug_flag = false;
   m_tblog_flag = false;
#ifdef TLI_DEBUG
   if(new_setting & TLI_TLM_TBLOG) m_tblog_flag = true;
   if(new_setting & TLI_TLM_DEBUG) m_debug_flag = true; 
   m_mirror.debug_enable(new_setting);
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
void tli_tlm_sc2sv_at_phase<BUSWIDTH,TYPES,N,POL>::debug_print(const char* msg, const typename TYPES::tlm_payload_type* gp) const
{
   std::ostringstream S;
   S << "TLI dbg tli_tlm_sc2sv_at_phase at "
     << sc_core::sc_time_stamp() << " " << msg  << "\n";
#ifndef USER_PAYLOAD 
   if (gp)
   S << "TLI dbg   gp: " << *gp << "\n";
#endif
   IO_PRINTF(const_cast<char*>(S.str().c_str()));
}  
#endif
