/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/
#ifndef _TLI_TLM_SC_ANAL_SUBSCRIBER_H_
#define _TLI_TLM_SC_ANAL_SUBSCRIBER_H_

#include "tli_tlm_sc_analysis_subscriber_hh.h"

template<typename TRANS>
tli_tlm_sc_analysis_subscriber<TRANS>::tli_tlm_sc_analysis_subscriber(
            sc_core::sc_module_name name,
            std::string channel_id,
            const unsigned int ID,
            bool is_uvm):
      sc_module(name),
      m_tlm_dpi("m_tlm_dpi",channel_id,ID),
      m_debug_flag(false),
      m_ID(ID),
      m_channel_id(channel_id)
{
   if(is_uvm)  
      m_pck = new tli_pack_data(TLI_UVM_PACK);
   else
      m_pck = new tli_pack_data(TLI_VMM_PACK);

}

template<typename TRANS>
void tli_tlm_sc_analysis_subscriber<TRANS>::write(const TRANS& gp)
{
   if (m_debug_flag) debug_print("payload from SC:",&gp);
#ifndef USER_PAYLOAD
#ifdef TLI_DEBUG
   if(m_tblog_flag)
      sc_snps::tblog
         << "TLI SC SUBSCRIBER received transaction:\n"
         << gp << "\n"
         << TBLOG_VAR(gp)
         << sc_snps::end;
#endif
#endif
   TRANS *gptr;
// pack the generic payload data
   m_pck->reset();
   tli_conv2_pack_tlmgp(*m_pck,const_cast<TRANS&>(gp)); 
// call the dpi function to put the packed data
   m_tlm_dpi.call_write(*m_pck,const_cast<TRANS*>(&gp));
}

// Enable/disable printing debug statements             
template<typename TRANS>
bool tli_tlm_sc_analysis_subscriber<TRANS>::debug_enable(bool new_setting)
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
template<typename TRANS>
void tli_tlm_sc_analysis_subscriber<TRANS>::debug_print(const char* msg, const TRANS* gp) const
{
   std::ostringstream S;
   S << "TLI dbg tli_tlm_sc_analysis_subscriber at "
     << sc_core::sc_time_stamp() << " " << msg  << "\n";
#ifndef USER_PAYLOAD 
   if (gp)
   S << "TLI dbg   gp: " << *gp << "\n";
#endif
   IO_PRINTF(const_cast<char*>(S.str().c_str()));
}
#endif
