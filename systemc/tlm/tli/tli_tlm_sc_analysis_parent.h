/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/
#ifndef _TLI_TLM_SC_ANAL_PARENT_H_
#define _TLI_TLM_SC_ANAL_PARENT_H_


#include "tli_tlm_sc_analysis_parent_hh.h"

//static const char *filename = "tli_tlm_sc_analysis_parent.cpp";
template <typename TRANS>
tli_tlm_sc_analysis_parent<TRANS>::tli_tlm_sc_analysis_parent(
                                sc_core::sc_module_name name,
                                std::string channel_id,
                                const unsigned int ID,
                                 bool is_uvm) :
        sc_module(name),
        m_ID(ID),
        m_debug_flag(false),
        m_tblog_flag(false)
{
   if(is_uvm)  
      m_pck = new tli_pack_data(TLI_UVM_PACK);
   else
      m_pck = new tli_pack_data(TLI_VMM_PACK);
       
}
template <typename TRANS>
void tli_tlm_sc_analysis_parent<TRANS>::write(void* sysc_obj)
{
   TRANS *gp = static_cast<TRANS*>(sysc_obj);
   if(m_debug_flag) debug_print("transaction start",0);
// unpack the data into generic payload
      tli_conv2_unpack_tlmgp(*m_pck, *gp );
// call the write() function
      m_anal_port.write(*gp);
      if(m_debug_flag) debug_print("transaction done",0);
#ifndef USER_PAYLOAD
#ifdef TLI_DEBUG
      if(m_tblog_flag)
           sc_snps::tblog
               << "TLI SC PARENT done with the trans:\n"
               << gp << "\n"
               << TBLOG_VAR(gp)
               << sc_snps::end;
#endif
#endif
delete gp;      
}

// Enable/disable printing debug statements                          
template <typename TRANS>
bool tli_tlm_sc_analysis_parent<TRANS>::debug_enable(bool new_setting)
{
   m_debug_flag = false;
   m_tblog_flag = false;
#ifdef TLI_DEBUG
   if(new_setting & TLI_TLM_TBLOG) m_tblog_flag = true;
   if(new_setting & TLI_TLM_DEBUG) m_debug_flag = true;         
#endif
   return 0;
}

// Print a debug statement
template <typename TRANS>
void tli_tlm_sc_analysis_parent<TRANS>::debug_print(const char* msg, const TRANS* gp) const
{
   std::ostringstream S;
   S << "TLI dbg tli_tlm_sc_analysis_parent(ID=" << m_ID << ") at "
     << sc_core::sc_time_stamp() << " " << msg  << "\n";
#ifndef USER_PAYLOAD 
   if (gp)
        S << "TLI dbg   gp: " << *gp << "\n";
#endif
   IO_PRINTF(const_cast<char*>(S.str().c_str()));
}
#endif
