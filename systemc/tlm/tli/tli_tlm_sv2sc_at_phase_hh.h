/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/

#ifndef _TLI_TLM_SV2SC_AT_PHASE_HH_
#define _TLI_TLM_SV2SC_AT_PHASE_HH_

#include <systemc.h>
#include "tlm.h"
#include <map>
#include "tli_user.h"
#include "tli_tlm_sc_at_phase_base.h"

#define TLI_TLM_TBLOG 1
#define TLI_TLM_DEBUG 1

template<
   unsigned int BUSWIDTH = 32,
   typename TYPES = tlm::tlm_base_protocol_types,
   int N=1,
   sc_core::sc_port_policy POL = sc_core::SC_ONE_OR_MORE_BOUND
   >
class tli_tlm_sv2sc_at_phase
: public sc_core::sc_module
, virtual public tlm::tlm_bw_transport_if<TYPES>
, public tli_tlm_sc_at_phase_base
{
   SC_HAS_PROCESS(tli_tlm_sv2sc_at_phase);

public:
//============================================================
//  @fn: tli_tlm_sv2sc_at_phase
//  @brief: Constructor for AT Initiator
//============================================================
   tli_tlm_sv2sc_at_phase(sc_core::sc_module_name name,
               std::string channel_id,
               const unsigned int ID,
               bool is_uvm = false);
//=================================================================
//  @fn: invalidate_direct_mem_ptr
//  @brief: Not implemented, but required by interface
//=================================================================
   void invalidate_direct_mem_ptr(sc_dt::uint64 start_range, 
               sc_dt::uint64 end_range);
//=================================================================
//  @fn: nb_transport_bw
//  @brief:    Implementation of backward interface method call of TLM2.0
//=================================================================
   tlm::tlm_sync_enum nb_transport_bw(typename TYPES::tlm_payload_type &payload,
                 typename TYPES::tlm_phase_type &phase,
                 sc_core::sc_time &delta);

// configure to print debug information
// Value true=print to cout, false=don't print. Return previous setting.
   bool debug_enable(bool new_setting);

// print debug info to cout
   void debug_print(const char* prefix, 
         const typename TYPES::tlm_payload_type* gp) const;

public:
   tlm::tlm_initiator_socket<BUSWIDTH,TYPES,N,POL > m_socket;

//=========================================================================
//  @fn:    driver
//  @brief: function to call nb_transport_fw()
//  @details:  This function gets the transaction object from SV through 
//    dpi call and calls nb_transport_fw() of TLM2.0 to send 
//    the transaction data to SC.
//=========================================================================
   virtual int driver(void*,int&, int&);

private:

   const unsigned int    m_ID;
   std::string           m_channel_id;
//==========================================================================
//  @class: gp_mm
//  @brief:    Class to maintain memory manager
//  @details:     Memory manager is required for AT initiator. It should provide 
//    acquire(),release() and free() methods of tlm::tlm_mm_interface.
//    These methods are used by the Interconnect that gets connected
//    to this AT initiator for memory management.  
//==========================================================================
   class gp_mm : public tlm::tlm_mm_interface
   {
   public:
      gp_mm() {}
      typename TYPES::tlm_payload_type* allocate()
      {
#ifdef USER_PAYLOAD
         typename TYPES::tlm_payload_type* t = new typename TYPES::tlm_payload_type;
#else
         typename TYPES::tlm_payload_type* t = new typename TYPES::tlm_payload_type(this);
#endif
         return t;
      }
#ifdef USER_PAYLOAD
      void acquire(typename TYPES::tlm_payload_type* t){  }
      void release(typename TYPES::tlm_payload_type* t){ }
      void free(tlm::tlm_generic_payload* t){ }
#else
      void acquire(typename TYPES::tlm_payload_type* t){ t->acquire(); }
      void release(typename TYPES::tlm_payload_type* t){ t->release(); }
      void free(tlm::tlm_generic_payload* t){ t-> reset(); delete t;}
#endif
   };
protected:
   tli_tlm_dpi       m_tlm_dpi;
   bool              m_debug_flag;
   bool              m_tblog_flag;
public:
   gp_mm             m_gp_mm;
   virtual void* allocate_gp()
   {
      typename TYPES::tlm_payload_type *gp = m_gp_mm.allocate();
#ifndef USER_PAYLOAD
      gp->acquire();
      gp->set_data_ptr(NULL); 
      gp->set_byte_enable_ptr(NULL); 
#endif
      return gp;
   }
};

#endif
