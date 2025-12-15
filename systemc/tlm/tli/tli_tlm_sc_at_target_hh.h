/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/

#ifndef _TLI_TLM_SC_AT_TARGET_HH_
#define _TLI_TLM_SC_AT_TARGET_HH_

#include <systemc.h>
#include "tlm.h"
#include "tlm_utils/peq_with_get.h"
#include "tli_user.h"

#define TLI_TLM_TBLOG 1
#define TLI_TLM_DEBUG 1

extern std::map<std::string,sc_fifo<void*>* >G_map;
extern std::map<std::string,sc_fifo<void*>* >::iterator G_itr;

template<
   unsigned int BUSWIDTH = 32,
   typename TYPES = tlm::tlm_base_protocol_types,
   int N=1,
   sc_core::sc_port_policy POL = sc_core::SC_ONE_OR_MORE_BOUND
   >
class tli_tlm_sc_at_target :
   public sc_core::sc_module,
   virtual public tlm::tlm_fw_transport_if<TYPES> //inherit from TLM forward interface
{
SC_HAS_PROCESS(tli_tlm_sc_at_target);

public:

//============================================================
// @fn      tli_tlm_sc_at_target
// @brief   Constructor for AT Target
//============================================================

   tli_tlm_sc_at_target(sc_core::sc_module_name name,
            std::string, 
            const unsigned int ID,
            bool is_uvm = false,
            sc_core::sc_time end_req_delay = sc_core::sc_time(0,SC_NS));
      

//============================================================
//  @fn     nb_transport_fw
//  @brief  Implementation of nb_transport_fw call from initiator
//============================================================

   tlm::tlm_sync_enum nb_transport_fw(
         typename TYPES::tlm_payload_type &gp //generic payload pointer
         ,typename TYPES::tlm_phase_type &phase      // transaction phase
         ,sc_core::sc_time  &delay_time //time taken for transpot
         ); 

//============================================================
//  @fn: begin_resp_method
//  @brief  Response processing
//  @details
// This routine takes transaction responses from the response_FIFO.
// It contains a state machine to manage communication path back
// to the initiator. This method is registered as an SC_METHOD with
// the Systemc kernal and is sensitive to the data written event
// on response_FIFO 
//=============================================================
   void begin_response_method(void);

private:

/// b_transport() - Blocking Transport
   void                                                // returns nothing 
   b_transport
   ( typename TYPES::tlm_payload_type  &payload                // ref to payload 
   , sc_core::sc_time          &delay_time             // delay time 
   );

// Not implemented but required by interface
   bool get_direct_mem_ptr (typename TYPES::tlm_payload_type &payload,
            tlm::tlm_dmi        &dmi_data);
// Not implemented but required by interface
   unsigned int transport_dbg(typename TYPES::tlm_payload_type &payload);

public:
   tlm::tlm_target_socket<BUSWIDTH,TYPES,N,POL>  m_socket;
// configure to print debug information
// Value true=print to cout, false=don't print. Return previous setting.
   bool debug_enable(bool new_setting);   

// print debug info to cout   
   void debug_print(const char* prefix, const typename TYPES::tlm_payload_type* gp) const;


private:
   const unsigned int   m_ID;
   std::string          m_channel_id;
   sc_fifo<void*>       m_fifo;
   sc_core::sc_time     m_end_req_delay;
   sc_event             m_end_rsp_rcvd_ev;

   bool m_debug_flag;
   bool m_tblog_flag;
protected:
   tli_tlm_dpi m_mirror;
   tli_pack_data *m_pck;

};

#endif
