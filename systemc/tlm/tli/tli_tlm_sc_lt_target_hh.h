/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/

#ifndef _TLI_TLM_SC_LT_TARGET_HH_
#define _TLI_TLM_SC_LT_TARGET_HH_

#include <systemc.h>
#include "tlm.h"
#include "tli_user.h"
#include <map>

#define TLI_TLM_TBLOG 1
#define TLI_TLM_DEBUG 1

//To register the class fifo with TLI
extern std::map<std::string,sc_fifo<void*>* >G_map;
extern std::map<std::string,sc_fifo<void*>* >::iterator G_itr;
template<
   unsigned int BUSWIDTH = 32,
   typename TYPES = tlm::tlm_base_protocol_types,
   int N=1,
   sc_core::sc_port_policy POL = sc_core::SC_ONE_OR_MORE_BOUND
   >
class tli_tlm_sc_lt_target : public sc_core::sc_module 
         ,public tlm::tlm_fw_transport_if<TYPES>
{
public:
   tlm::tlm_target_socket<BUSWIDTH,TYPES,N,POL> m_socket;
   
   SC_HAS_PROCESS(tli_tlm_sc_lt_target);
//====================================================================
//  @fn:    tli_tlm_sc_lt_target
//  @brief:    Constructor of LT Target
//====================================================================
   tli_tlm_sc_lt_target(sc_core::sc_module_name name, std::string,
                  const unsigned int ID,bool is_sv_vmmtlm = false,
                  bool is_uvm = false);


//==================================================================
// @fn:     custom_b_transport
// @brief:     Implementation of b_transport() of TLM2.0 interface
// @details:   Calls the dpi to put the transaction object and
//       waits for the fifo for the response of that object
//==================================================================
   void b_transport(typename TYPES::tlm_payload_type &payload,
            sc_core::sc_time &delay);

// configure to print debug information
// Value true=print to cout, false=don't print. Return previous setting.
   bool debug_enable(bool new_setting);   

// print debug info to cout   
   void debug_print(const char* prefix, const typename TYPES::tlm_payload_type* gp) const;
// Dummy implementations required for the interface
   virtual tlm::tlm_sync_enum nb_transport_fw(typename TYPES::tlm_payload_type&,
                        typename TYPES::tlm_phase_type&, sc_core::sc_time&t)
   {
      return tlm::TLM_COMPLETED;
   }

   virtual bool get_direct_mem_ptr(typename TYPES::tlm_payload_type&, tlm::tlm_dmi&)
   {
      return false;
   }
   virtual unsigned int transport_dbg(typename TYPES::tlm_payload_type&)
   {
      return 0;
   }

private:
   bool m_debug_flag;
   bool m_tblog_flag;
   std::string m_channel_id;
   unsigned int m_ID;
//FIFO to get the response of each transaction from SV
   sc_fifo<void*> tgt_fifo;
   bool m_vmmtlm;

 protected:
   tli_tlm_dpi m_tlm_dpi;
   tli_pack_data *m_pck;

};
#endif
