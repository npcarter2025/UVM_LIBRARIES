/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/

#include "tli_tlm_sc_analysis_parent.h"
#include "tli_type_tlmgp.h"
#include "vcsuser.h"

static const char *filename = "tli_tlm_sc_analysis_parent.cpp";

tli_tlm_sc_analysis_parent::tli_tlm_sc_analysis_parent(
                                sc_core::sc_module_name name,
                                std::string channel_id,
                                const unsigned int ID) :
        sc_module(name),
        m_ID(ID),m_tlm_dpi("tli_tlm_sc_analysis_parent", channel_id,ID),
        m_debug_flag(false),
        m_tblog_flag(false)
{
        SC_THREAD(driver);
}
void tli_tlm_sc_analysis_parent::driver()
{
        tlm::tlm_generic_payload gp;
        while(1)
        {
                if(m_debug_flag) debug_print("transaction start",0);
// dpi call to get the transaction object
                m_tlm_dpi.peek(gp);
                m_anal_port.write(gp);
                m_tlm_dpi.pop();
                m_tlm_dpi.update(gp);
                if(m_debug_flag) debug_print("transaction done",0);
#ifdef TLI_DEBUG
                if(m_tblog_flag)
                        sc_snps::tblog
                                << "TLI SC PARENT done with the trans:\n"
                                << gp << "\n"
                                << TBLOG_VAR(gp)
                                << sc_snps::end;
#endif

        }
}

// Enable/disable printing debug statements                          
bool tli_tlm_sc_analysis_parent::debug_enable(bool new_setting)
{
        m_debug_flag = false;
   m_tblog_flag = false;
   if(new_setting & TLI_TLM_TBLOG) m_tblog_flag = true;
   if(new_setting & TLI_TLM_DEBUG) m_debug_flag = true;         
   m_tlm_dpi.debug_enable(new_setting);
   return 0;
}

// Print a debug statement
void tli_tlm_sc_analysis_parent::debug_print(const char* msg, const tlm::tlm_generic_payload* gp) const
{
        std::ostringstream S;
   S << "TLI dbg tli_tlm_sc_analysis_parent(ID=" << m_ID << ") at "
     << sc_core::sc_time_stamp() << " " << msg  << "\n";
   if (gp)
        S << "TLI dbg   gp: " << *gp << "\n";
   io_printf(const_cast<char*>(S.str().c_str()));
}

