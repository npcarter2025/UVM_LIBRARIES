/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/

#ifndef _TLI_TLM_SC_LT_INITIATOR_HH_
#define _TLI_TLM_SC_LT_INITIATOR_HH_

#include <systemc.h>
#include "tlm.h"
#include "svdpi.h"
#include "tli_user.h"


#define TLI_TLM_TBLOG 1
#define TLI_TLM_DEBUG 1

//------------------------------------------------------------------------------------
//
// tli_tlm_sc_lt_initiator : TLI adapter VMM --> TLM2 with VMM = LT initiator
//
// This TLI adapter connects a VMM channel with a SystemC TLM2.0 LT
// initiator socket. Packet type is tlmgp = TLM generic payload with default settings.
// Generic payload extensions are not supported.
//
//    +-------------+                  +-----------+                      +------------+
//    |VMM testbench|===VMM-channel===>|TLI adapter[] ---b_transport---> [] TLM target |
//    +-------------+                  +-----------+                      +------------+
//                                              LT initiator           target
//                                                 socket              socket
//
// Only b_transport() of the transport interface is supported.
// The DMI, or debug transport interface are not supported.
//
// The adapter continously pulls transaction from SV(any interface), calls
// b_transport() on the SystemC TLM socket, waits until the transaction has been
// completed and finally updates the transaction to SV so the
// testbench can access the return value. This is done in the the "driver"
// process which looks like this:
//
// void tli_tlm_sc_lt_initiator::driver() {
//   sc_core::sc_time delay= sc_core::SC_ZERO_TIME;
//   typename TYPES::tlm_payload_type gp;
//    while (1) {
//       m_tlm_dpi.peek(pck,&gp); //gets packed data
//       conv_unpack(pck,gp); // converts packed data to tlm generic payload
//       m_socket->b_transport(gp, delay);
//       m_tlm_dpi.pop(gp);
//       if (delay != SC_ZERO_TIME) wait(delay);
//       conv_pack(pck,gp); // pack the genereic payload data  
//       m_tlm_dpi.update(pck,&gp);
//     }
// }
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
class tli_tlm_sc_lt_initiator
: public sc_core::sc_module,tlm::tlm_bw_transport_if<TYPES>
{
   SC_HAS_PROCESS(tli_tlm_sc_lt_initiator);

public:
//=======================================================================
//  @fn  tli_tlm_sc_lt_initiator
//  @brief  Constructor for LT initiator
//=======================================================================
  tli_tlm_sc_lt_initiator(sc_core::sc_module_name name,
      std::string channel_id,
      const unsigned int ID,
      bool is_sv_vmmtlm = false,
      bool is_uvm = false );


// configure to print debug information
// Value true=print to cout, false=don't print. Return previous setting.
   bool debug_enable(bool new_setting);

// print debug info to cout
   void debug_print(const char* prefix, const typename TYPES::tlm_payload_type* gp) const;

public:
   tlm::tlm_initiator_socket<BUSWIDTH,TYPES,N,POL> m_socket;

//========================================================================
//   @fn:   driver
//   @brief     Thread to call b_transport()
//   @details
//    This thread gets the data object from SV through dpi call
//    and calls b_transport() to send the object to SC. Finally 
//    calls the dpi to update the respnse from SC
//========================================================================
   virtual void driver();

// Dummy implementations required for interface
virtual tlm::tlm_sync_enum nb_transport_bw(typename TYPES::tlm_payload_type& trans,
      typename TYPES::tlm_phase_type& phase,
      sc_core::sc_time& t){
   return tlm::TLM_COMPLETED;
}

virtual void invalidate_direct_mem_ptr(sc_dt::uint64,sc_dt::uint64)
{
// do nothing
}
private:
   const unsigned int    m_ID;
   bool                  m_vmmtlm;  

protected:
   tli_tlm_dpi          m_tlm_dpi;
   bool                 m_debug_flag;
   bool                 m_tblog_flag;
   tli_pack_data        *m_pck;  
};

#endif
