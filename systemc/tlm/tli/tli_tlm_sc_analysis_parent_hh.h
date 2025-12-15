/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/

#ifndef _TLI_TLM_SC_ANAL_PARENT_HH_
#define _TLI_TLM_SC_ANAL_PARENT_HH_

#include <systemc.h>
#include "tlm.h"
#include "tli_user.h"

#define TLI_TLM_TBLOG 1
#define TLI_TLM_DEBUG 1

template<typename TRANS = tlm::tlm_generic_payload>
class tli_tlm_sc_analysis_parent
: public sc_core::sc_module, public tli_tlm_sc_analysis_base
{
public:
   SC_HAS_PROCESS(tli_tlm_sc_analysis_parent);
//======================================================================
//  @fn: tli_tlm_sc_analysis_parent
//  @brief:    Constructor for Analysis Parent
//======================================================================
   tli_tlm_sc_analysis_parent(sc_core::sc_module_name name,
         std::string channel_id,
         const unsigned int ID,
         bool is_uvm);

// configure to print debug information
// Value true=print to cout, false=don't print. Return previous setting.
   bool debug_enable(bool new_setting);

// print debug info to cout
   void debug_print(const char* prefix, const TRANS* gp) const;

public:
   tlm::tlm_analysis_port<TRANS> m_anal_port;

//==============================================================
//  @fn:      driver
//  @brief    Thread
//  @details
// This thread gets the data object from SV through dpi call
// and calls write() to send the object to SC.
//==============================================================

   virtual void write(void* sysc_obj);
   virtual void* allocate_gp()
   {
      TRANS* gp  = new TRANS;
#ifndef USER_PAYLOAD
      gp->set_data_ptr(NULL); 
      gp->set_byte_enable_ptr(NULL); 
#endif
      return gp;
   } 

private:
   const unsigned int m_ID;

protected:
   bool           m_debug_flag;
   bool           m_tblog_flag;
};

#endif
