/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/

#ifndef _TLI_TLM_SC_ANAL_SUBSCRIBER_HH_
#define _TLI_TLM_SC_ANAL_SUBSCRIBER_HH_

#include <systemc.h>
#include "tlm.h"
#include "tli_user.h"

#define TLI_TLM_TBLOG 1
#define TLI_TLM_DEBUG 1
template< typename TRANS=tlm::tlm_generic_payload >
class tli_tlm_sc_analysis_subscriber : public sc_core::sc_module,
         public tlm::tlm_analysis_if<TRANS>
{
public:
//=========================================================================
// @fn:  tli_tlm_sc_analysis_subscriber
// @brief:  Constructor of ANALYSIS SUBSCRIBER
//=========================================================================

   tli_tlm_sc_analysis_subscriber(sc_core::sc_module_name name, std::string,
                  const unsigned int ID, bool is_uvm = false);

//========================================================================
// @fn:  write
// @brief: Implementation of write
// @details: 
//    This method takes the generic payload data and calls 
//    dpi method to put the data into SV
//========================================================================

   virtual void write(const TRANS&);

// configure to print debug information
// Value true=print to cout, false=don't print. Return previous setting.
   bool debug_enable(bool new_setting);   

// print debug info to cout   
   void debug_print(const char* prefix, const TRANS* gp) const;

private:
   bool m_debug_flag;
   bool m_tblog_flag;
   std::string m_channel_id;
   unsigned int m_ID;

protected:
   tli_tlm_dpi m_tlm_dpi;
   tli_pack_data  *m_pck;
};
#endif

