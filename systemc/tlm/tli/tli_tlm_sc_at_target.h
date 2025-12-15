/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/
#ifndef _TLI_TLM_SC_AT_TARGET_H_
#define _TLI_TLM_SC_AT_TARGET_H_

#include "tli_tlm_sc_at_target_hh.h"

//===============================================================
//  Constructor
//===============================================================
template<
   unsigned int BUSWIDTH,
   typename TYPES,
   int N,
   sc_core::sc_port_policy POL
   >
tli_tlm_sc_at_target<BUSWIDTH,TYPES,N,POL>::tli_tlm_sc_at_target(sc_core::sc_module_name name,
                  std::string channel_id,
                  const unsigned int ID,
                  bool is_uvm,
                  sc_core::sc_time end_req_delay):
            sc_module(name),
	    m_debug_flag(false),
	    m_tblog_flag(false),
            m_mirror("m_mirror",channel_id,ID),
            m_ID(ID),
            m_channel_id(channel_id),
            m_end_req_delay(end_req_delay)
{
   m_socket(*this);
//Register the response fifo in the global map with the id
   G_map.insert(std::make_pair(channel_id, &m_fifo));
//Register begin_response as an SC_METHOD
   SC_METHOD(begin_response_method);
   sensitive << m_fifo.data_written_event();
   dont_initialize();

   if(is_uvm)  
      m_pck = new tli_pack_data(TLI_UVM_PACK);
   else
      m_pck = new tli_pack_data(TLI_VMM_PACK);

}
//===============================================================
//   nb_transport_fw implementation calls from initiators
//===============================================================
template<
   unsigned int BUSWIDTH,
   typename TYPES,
   int N,
   sc_core::sc_port_policy POL
   >
tlm::tlm_sync_enum tli_tlm_sc_at_target<BUSWIDTH,TYPES,N,POL>::nb_transport_fw
            (typename TYPES::tlm_payload_type &gp
            ,typename TYPES::tlm_phase_type &phase
            ,sc_core::sc_time &delay_time)
{
   tlm::tlm_sync_enum return_status = tlm::TLM_COMPLETED;
   switch(phase)
   {
      case tlm::BEGIN_REQ:
      {
         delay_time += m_end_req_delay;
         phase = static_cast<typename TYPES::tlm_phase_type>(tlm::END_REQ);
         return_status = tlm::TLM_UPDATED;
// pack the generic payload data
         m_pck->reset();
         tli_conv2_pack_tlmgp(*m_pck,gp);  
// put the packed data into TLI buffer
         m_mirror.put(*m_pck,&gp);
         if(m_debug_flag) debug_print("TLI AT Target received transaction",&gp);
#ifndef USER_PAYLOAD
#ifdef TLI_DEBUG
         if(m_tblog_flag)
            sc_snps::tblog
               << "TLI SC AT Target received transaction:\n"
               << gp << "\n"
               << TBLOG_VAR(gp)
               << sc_snps::end;
#endif
#endif

         break;
      }
      case tlm::END_RESP:
      {
         m_end_rsp_rcvd_ev.notify(sc_core::SC_ZERO_TIME);
         return_status = tlm::TLM_COMPLETED;
         break;
      }
      case tlm::END_REQ:
      case tlm::BEGIN_RESP:
      {
         debug_print("ERROR!! Illegal phase received by target!!",0);
         return_status = tlm::TLM_ACCEPTED;
         break;
      }
      default: debug_print("ERROR!! Not a valid phase",0);
         break;
   }// end switch case
   return return_status;
}//end nb_trasnsport_fw

//======================================================================
//  begin_response_method implemntation
//    This is an SC_METHOD sensitive to data written event on FIFO
//======================================================================

template<
   unsigned int BUSWIDTH,
   typename TYPES,
   int N,
   sc_core::sc_port_policy POL
   >
void tli_tlm_sc_at_target<BUSWIDTH,TYPES,N,POL>::begin_response_method(void)
{
   tlm::tlm_sync_enum status = tlm::TLM_COMPLETED;
   typename TYPES::tlm_phase_type phase = static_cast<typename TYPES::tlm_phase_type>(tlm::BEGIN_RESP);
   //sc_core::sc_time delay = sc_core::SC_ZERO_TIME;
   sc_core::sc_time delay = m_end_req_delay;
   
   while(m_fifo.num_available() != 0)
   {
      typename TYPES::tlm_payload_type *gptr;

      gptr = reinterpret_cast<typename TYPES::tlm_payload_type*>(m_fifo.read());
// call the get function which downloads the response for that id(gptr)
      m_mirror.get(*m_pck,gptr);
// unpack the data into generic payload
      tli_conv2_unpack_tlmgp(*m_pck,*gptr);

#ifndef USER_PAYLOAD
#ifdef TLI_DEBUG
      if(m_tblog_flag)
         sc_snps::tblog
            << "TLI SC AT Target ends transaction:\n"
            << *gptr << "\n"
            << TBLOG_VAR(*gptr)
            << sc_snps::end;
#endif
#endif
 
//------------------------------------------------------------ 
//  Call nb_transport_bw with phase BEGIN_RESP.
//   Check the returned status
//-------------------------------------------------------------   
      if(m_debug_flag) debug_print("TLI AT TARGET sending BEGIN_RESP",gptr);
      status = m_socket->nb_transport_bw(*gptr,phase,delay);
      switch(status)
      {
         case tlm::TLM_COMPLETED:
            next_trigger(delay);
            return;
            break;
         case tlm::TLM_ACCEPTED:
            next_trigger(m_end_rsp_rcvd_ev);
            return;
            break;
         case tlm::TLM_UPDATED:
            if(phase == static_cast<typename TYPES::tlm_phase_type>(tlm::BEGIN_RESP))
               debug_print("ERROR!!! Invalid reponse to BEGIN_RESP",0);
            next_trigger(delay);
            return;
            break;
         default:
            debug_print("ERROR!!Invalid return type",0);
            break;
      }//end switch
   }//end while
   next_trigger(m_fifo.data_written_event());
}//end begin_response_method

//Not implemented here but required by interface
template<
   unsigned int BUSWIDTH,
   typename TYPES,
   int N,
   sc_core::sc_port_policy POL
   >
bool tli_tlm_sc_at_target<BUSWIDTH,TYPES,N,POL>::get_direct_mem_ptr
   (typename TYPES::tlm_payload_type &payload,
      tlm::tlm_dmi &data)
{
   return false;
}
   
//Not implemented here but required by interface
template<
   unsigned int BUSWIDTH,
   typename TYPES,
   int N,
   sc_core::sc_port_policy POL
   >
unsigned int tli_tlm_sc_at_target<BUSWIDTH,TYPES,N,POL>::transport_dbg
      ( typename TYPES::tlm_payload_type &payload)
{
   return false;
}

//==============================================================================
//  b_transport implementation calls from initiators 
//
//=============================================================================
template<
   unsigned int BUSWIDTH,
   typename TYPES,
   int N,
   sc_core::sc_port_policy POL
   >
void                                        
tli_tlm_sc_at_target<BUSWIDTH,TYPES,N,POL>::b_transport
( typename TYPES::tlm_payload_type  &payload                // ref to  Generic Payload 
, sc_core::sc_time          &delay_time             // delay time 
)
{
   typename TYPES::tlm_payload_type *gptr;
// pack the generic payload data
   m_pck->reset();
   tli_conv2_pack_tlmgp(*m_pck,payload);   
// Dpi call to put the packed data
   m_mirror.put(*m_pck,&payload);
// wait for the transaction response
   wait(m_fifo.data_written_event());
// Get the payload pointer from the fifo
   gptr = reinterpret_cast<typename TYPES::tlm_payload_type*>(m_fifo.read());
   m_mirror.get(*m_pck,gptr);
// Unpack the packed data into generic payload
   tli_conv2_unpack_tlmgp(*m_pck,payload);
   delay_time = m_end_req_delay;
  
  return;     
}

// Enable/disable printing debug statements             
template<
   unsigned int BUSWIDTH,
   typename TYPES,
   int N,
   sc_core::sc_port_policy POL
   >
bool tli_tlm_sc_at_target<BUSWIDTH,TYPES,N,POL>::debug_enable(bool new_setting)
{
   m_debug_flag = false;
   m_tblog_flag = false;
#ifdef TLI_DEBUG
   if(new_setting & TLI_TLM_TBLOG) m_tblog_flag = true;
   if(new_setting & TLI_TLM_DEBUG) m_debug_flag = true; 
   m_mirror.debug_enable(new_setting);
#endif
   return 0;
}

// Print a debug statement
template<
   unsigned int BUSWIDTH,
   typename TYPES,
   int N,
   sc_core::sc_port_policy POL
   >
void tli_tlm_sc_at_target<BUSWIDTH,TYPES,N,POL>::debug_print(const char* msg, const typename TYPES::tlm_payload_type* gp) const
{
   std::ostringstream S;
   S << "TLI dbg tli_tlm_sc_at_target at "
     << sc_core::sc_time_stamp() << " " << msg  << "\n";
#ifndef USER_PAYLOAD 
   if (gp)
   S << "TLI dbg   gp: " << *gp << "\n";
#endif
   IO_PRINTF(const_cast<char*>(S.str().c_str()));
}  
#endif
