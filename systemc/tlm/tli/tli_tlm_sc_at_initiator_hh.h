/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/

#ifndef _TLI_TLM_SC_AT_INITIATOR_HH_
#define _TLI_TLM_SC_AT_INITIATOR_HH_

#include <systemc.h>
#include "tlm.h"
#include <map>
#include "tlm_utils/peq_with_get.h" //payload event queue FIFO
#include "tli_user.h"

#define TLI_TLM_TBLOG 1
#define TLI_TLM_DEBUG 1

//------------------------------------------------------------------------------------
//
// tli_tlm_sc_at_initiator : TLI adapter VMM --> TLM2 with VMM = AT initiator
//
// This TLI adapter connects a VMM channel with a SystemC TLM2.0 AT
// initiator socket. Packet type is tlmgp = TLM generic payload with default settings.
// Generic payload extensions are not supported.
//
//    +-------------+                  +-----------+                        +------------+
//    |VMM testbench|===VMM-channel===>|TLI adapter[] ---nb_transport_fw---> [] TLM target |
//    +-------------+                  +-----------+  <--nb_transport_bw--- +------------+
//
//                                              LT initiator           target
//                                                 socket              socket
//
// Only nb_transport_fw() and nb_transport_bw() of the transport interfaces are supported.
// The DMI, or debug transport interface are not supported.
//
// Function debug_enable(true) activates printing debugging statements to cout.
// All such debug statments start with prefix "TLI dbg ".
//
//------------------------------------------------------------------------------------
template<
   unsigned int BUSWIDTH = 32,
   typename TYPES = tlm::tlm_base_protocol_types,
   int N=1,
   sc_core::sc_port_policy POL = sc_core::SC_ONE_OR_MORE_BOUND
   >
class tli_tlm_sc_at_initiator
: public sc_core::sc_module
, virtual public tlm::tlm_bw_transport_if<TYPES>
{
   SC_HAS_PROCESS(tli_tlm_sc_at_initiator);

public:
//============================================================
//  @fn: tli_tlm_sc_at_initiator
//  @brief: Constructor for AT Initiator
//============================================================
   tli_tlm_sc_at_initiator(sc_core::sc_module_name name,
               std::string channel_id,
               const unsigned int ID,
               bool is_uvm = false,
               sc_core::sc_time end_rsp_delay = sc_core::sc_time(0,SC_NS));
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
//  @brief: Thread to call nb_transport_fw()
//  @details:  This thread gets the trasnaction object from SV through 
//    dpi call and calls nb_transport_fw() of TLM2.0 to send 
//    the transaction data to SC.
//=========================================================================
   virtual void driver();

//=========================================================================
//  @fn:    send_end_rsp_method
//  @brief:     Method to send END RESP
//  @details:  
//    This routine takes transaction responses from the 
//    m_send_end_rsp_PEQ.
//    This method is registered as an SC_METHOD with the systemc 
//    kernel and is sensitive to m_send_end_rsp_PEQ.get_event()
//    and is sensitive to m_send_end_rsp_PEQ.get_event()
//=========================================================================
   void send_end_rsp_method();

//public:
private:

   enum previous_phase_enum
   {
      Rcved_UPDATED,
      Rcved_ACCEPTED,
      Rcved_END_REQ     
   };
   const unsigned int    m_ID;
   std::string           m_channel_id;
   tlm_utils::peq_with_get<typename TYPES::tlm_payload_type> m_send_end_rsp_PEQ;
   sc_core::sc_event     m_enable_next_request_event;
   typedef std::map<typename TYPES::tlm_payload_type *, previous_phase_enum> 
               waiting_bw_path_map;
   waiting_bw_path_map   m_waiting_bw_path_map;

   sc_time               m_end_rsp_delay;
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
      void acquire(typename TYPES::tlm_payload_type* t){ }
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
   tli_pack_data     *m_pck;
   bool              m_debug_flag;
   bool              m_tblog_flag;
   gp_mm             m_gp_mm;

};

#endif
