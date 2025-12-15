/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/


#ifndef _UVM_INTERFACE_BASE_H_
#define _UVM_INTERFACE_BASE_H_

#include <systemc>
#include "tlm.h"

#include "tli_sc_bindings.h"


enum uvm_tlm_socket_typ {UVM_TLM_B, UVM_TLM_NB};

// This is called when SC has target socket
template<
   unsigned int BUSWIDTH,
   typename TYPES,
   int N,
   sc_core::sc_port_policy POL
   >
void uvm_tlm2_bind_sc_target(
    tlm::tlm_target_socket<BUSWIDTH,TYPES,N,POL>& tgt,
    uvm_tlm_socket_typ type, 
    std::string uniq_id,
    bool dbg_prints = false
   )
{
    tli_tlm_bind_target(tgt, (type == UVM_TLM_B) ? LT : AT, uniq_id,
                        dbg_prints, 
                        true /* is_complete_tlm2*/, 
                        true /* is_uvm */);

    return;
}


// This is called when SC has initiator socket
template<
   unsigned int BUSWIDTH,
   typename TYPES,
   int N,
   sc_core::sc_port_policy POL
   >
void uvm_tlm2_bind_sc_initiator(
    tlm::tlm_initiator_socket<BUSWIDTH,TYPES,N,POL>& init,
    uvm_tlm_socket_typ type, 
    std::string uniq_id,
    bool dbg_prints = false)
{
    tli_tlm_bind_initiator(init, (type == UVM_TLM_B) ? LT : AT, uniq_id,
                           dbg_prints,
                           true, /* is complete tlm2 phasing */
                           true); /* is uvm */

    return;
}


// This is called when SC is analysis port 
template< typename TRANS >
void uvm_tlm2_bind_sc_analysis_port(
    tlm::tlm_analysis_port<TRANS>& conn,
    std::string uniq_id,
    bool dbg_prints = false)
{
    tli_tlm_bind_analysis_parent(conn, uniq_id, dbg_prints, true);

    return;
}


// This is called when SC is analysis export (subscriber)
template< typename TRANS >
void uvm_tlm2_bind_sc_analysis_export(
    tlm::tlm_analysis_if<TRANS>& conn,
    std::string uniq_id,
   bool dbg_prints = false)
{
    tli_tlm_bind_analysis_subscriber(conn, uniq_id, dbg_prints, true);

    return;
}


#endif
