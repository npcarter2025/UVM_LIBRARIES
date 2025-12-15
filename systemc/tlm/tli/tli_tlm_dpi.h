/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/

#ifndef _tli_tlm_dpi_h_
#define _tli_tlm_dpi_h_

#include <systemc.h>
#include "svdpi.h"
#include "tli_packunpack.h"

#define TLI_TLM_TBLOG 1
#define TLI_TLM_DEBUG 1

// ===========================================================================
// tli_tlm_dpi: These TLI methods makes VMM interface available to SystemC
//
//  @brief:    This is part of TLI connection VMM <--> SystemC TLM 2.0.
//           This is a generic version for user-define TLM packet types
//
//  @details:
//        
// Tasks that can be accessed from SystemC:
//
//    1.put(pck,id) ->Convert C transaction to SV and
//          Uploads the packed data from SC
//          Calls a dpi exported task which downloads packed data
//          and transfers to Global pacakge.
//    2.update(pck,id) -> Copy return values of the transaction back from 
//          Uploads the packed data from SC
//          Calls a dpi exported task which downloads packed data into
//          the object handle (which was earlier sent to SC) 
//          to update the response
//    3.pop() -> acknowledge
//          Calls a dpi exported task which indicates that the 
//          data is transfered to SC 
//    4.peek(pck,id) -> Gets the packed data from SV
//          Calls a dpi exported task which uploads the packed data.
//          Then downloads the packed data and transfers to SC 
//    5.get(pck,id) -> Transfers response to SC
//          Downloads the packed data for response (response from SV to SC)
//
//   @usage:
//
//    Instantiate the tli_tlm_dpi class inside the TLI SystemC module.
//    Specify the unique id name as the 2nd string argument.
//
// Function debug_enable(true) activates printing debugging statements to cout.
// All such debug statments start with prefix "TLI dbg ".
//==========================================================================


class tli_tlm_dpi : public sc_module
{
 protected:
  int m_id;
  std::string m_uniq_port_id;
 public:
  SC_HAS_PROCESS(tli_tlm_dpi);
  void end_of_elaboration();

// last argument is no longer needed, but for downwards compatibility issues,
// not removed
  tli_tlm_dpi(sc_module_name name_, const std::string uniq_port_id, int id = 0) 
      : sc_module(name_), m_uniq_port_id(uniq_port_id), m_debug_flag(false)
    {
      m_id = m_G_id++;
      std::cerr << "CONSTRUCTOR tli_tlm_dpi for " << uniq_port_id << "\n";
    }
          ~tli_tlm_dpi();
  void put(tli_pack_data & , void*,int d = 0);
  //void peek(tli_pack_data &, void*,int& d);
  void peek(tli_pack_data &, void*,int& d = m_default );
  void pop( );
  void update(tli_pack_data &, void*,int d = 0 );
  void get(tli_pack_data &, void*, int& d = m_default);


  int get_methodology();   
  // configure to print debug information
  // Value true=print to cout, false=don't print. Return previous setting.
  bool debug_enable(bool new_setting);
   
  // print debug info to cout
  void debug_print(const char* prefix, const tli_pack_data* gp) const;

  int call_nb_bw(void*, tli_pack_data&, int&, int&);
  int call_nb_fw(void*, tli_pack_data&, int&, int&);
  
  void call_write(tli_pack_data&, void*); 

 public:
  sc_event m_peek_end_event;
  sc_event m_pop_end_event;
  sc_event m_put_end_event;
  sc_event m_update_end_event;

 protected:
  bool m_debug_flag;
  bool m_tblog_flag;
  static int m_G_id;
 private:
  static int m_default;    
};
#endif
