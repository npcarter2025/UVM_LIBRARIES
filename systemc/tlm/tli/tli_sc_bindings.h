/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/


#ifndef _TLI_SC_BINDS_H_
#define _TLI_SC_BINDS_H_

#include "tli_wrapper_files.h"      // all tli wrapper files

extern std::map<std::string,tli_tlm_sc_at_phase_base*> G_wrapper_map;
extern std::map<std::string,tli_tlm_sc_analysis_base*> G_analysis_map;
enum socket_type{LT, AT};

// This is called when SC has target socket
template<
   unsigned int BUSWIDTH,
   typename TYPES,
   int N,
   sc_core::sc_port_policy POL
   >
void tli_tlm_bind_target(tlm::tlm_target_socket<BUSWIDTH,TYPES,N,POL>& tgt,
    socket_type type, std::string port_name,bool dbg_prints = false, bool is_sv_vmmtlm = false, bool is_uvm = false)
{
   
   if(type == LT)
   {
      tli_tlm_sc_lt_initiator<BUSWIDTH,TYPES,N,POL> *p_lt_master;
      p_lt_master = new tli_tlm_sc_lt_initiator<BUSWIDTH,TYPES,N,POL>(sc_gen_unique_name("m_lt_initiator"),port_name,0,is_sv_vmmtlm, is_uvm);

      p_lt_master->m_socket(tgt);
      if(dbg_prints) p_lt_master->debug_enable(dbg_prints);
   }
   if(type == AT)
   {
      if(is_sv_vmmtlm)
      {   
         tli_tlm_sv2sc_at_phase<BUSWIDTH,TYPES,N,POL> *p_at_master;   
         p_at_master = new tli_tlm_sv2sc_at_phase<BUSWIDTH,TYPES,N,POL>(sc_gen_unique_name("m_at_initiator"),port_name,0, is_uvm);
         G_wrapper_map[port_name] = p_at_master;   
         p_at_master->m_socket(tgt);
         if(dbg_prints) p_at_master->debug_enable(dbg_prints);
      }
      else
      {
         tli_tlm_sc_at_initiator<BUSWIDTH,TYPES,N,POL> *p_at_master;   
         p_at_master = new tli_tlm_sc_at_initiator<BUSWIDTH,TYPES,N,POL>(sc_gen_unique_name("m_at_initiator"),port_name,0, is_uvm);
         p_at_master->m_socket(tgt);
         if(dbg_prints) p_at_master->debug_enable(dbg_prints);
      }

   }

}

// This is called when SC has initiator socket
template<
   unsigned int BUSWIDTH,
   typename TYPES,
   int N,
   sc_core::sc_port_policy POL
   >
void tli_tlm_bind_initiator(tlm::tlm_initiator_socket<BUSWIDTH,TYPES,N,POL>& init, socket_type type, std::string port_name, bool dbg_prints = false,bool is_sv_vmmtlm = false, bool is_uvm = false)
{

   if(type == LT)
   {
      tli_tlm_sc_lt_target<BUSWIDTH,TYPES,N,POL> *p_lt_target;
      p_lt_target = new tli_tlm_sc_lt_target<BUSWIDTH,TYPES,N,POL>(sc_gen_unique_name("m_lt_target"),port_name,0,is_sv_vmmtlm, is_uvm);
      init(p_lt_target->m_socket);
      if(dbg_prints) p_lt_target->debug_enable(dbg_prints);
   }
   if(type == AT)
   {
      if(is_sv_vmmtlm)
      {  
         tli_tlm_sc2sv_at_phase<BUSWIDTH,TYPES,N,POL> *p_at_target;
         p_at_target = new tli_tlm_sc2sv_at_phase<BUSWIDTH,TYPES,N,POL>(sc_gen_unique_name("m_at_target"),port_name,0, is_uvm);
         G_wrapper_map[port_name] = p_at_target;   
         init(p_at_target->m_socket);
         if(dbg_prints) p_at_target->debug_enable(dbg_prints);
      }
      else
      {
         tli_tlm_sc_at_target<BUSWIDTH,TYPES,N,POL> *p_at_target;
         p_at_target = new tli_tlm_sc_at_target<BUSWIDTH,TYPES,N,POL>(sc_gen_unique_name("m_at_target"),port_name,0, is_uvm);
         init(p_at_target->m_socket);
         if(dbg_prints) p_at_target->debug_enable(dbg_prints);
      }
   }

}

// This is called when SC is analysis parent 
template< typename TRANS >
void tli_tlm_bind_analysis_parent(tlm::tlm_analysis_port<TRANS>& conn, std::string port_name,bool dbg_prints = false, bool is_uvm = false)
{
   tli_tlm_sc_analysis_subscriber<TRANS> *p_ana_subscriber;
   p_ana_subscriber = new tli_tlm_sc_analysis_subscriber<TRANS>
         (sc_gen_unique_name("m_ana_parent"),port_name,0, is_uvm);
   conn.bind(*p_ana_subscriber);
   if(dbg_prints) p_ana_subscriber->debug_enable(dbg_prints);
}

// This is called when SC is analysis subscriber
template< typename TRANS >
void tli_tlm_bind_analysis_subscriber(tlm::tlm_analysis_if<TRANS>& conn,std::string port_name,bool dbg_prints = false, bool is_uvm = false)
{
   tli_tlm_sc_analysis_parent<TRANS> *p_ana_parent;
   p_ana_parent = new tli_tlm_sc_analysis_parent<TRANS>(sc_gen_unique_name("m_ana_parent"),port_name,0, is_uvm);
   G_analysis_map[port_name] = p_ana_parent;   
   p_ana_parent->m_anal_port.bind(conn);
   if(dbg_prints) p_ana_parent->debug_enable(dbg_prints);
}

#endif

