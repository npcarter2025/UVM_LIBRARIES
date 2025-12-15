/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/

#include "tli_tlm_fifo_getif.h"

tli_tlm_fifo_getif::tli_tlm_fifo_getif(sc_core::sc_module_name name,
         std::string channel_id,
         const unsigned int ID):
         sc_module(name),
         m_tlm_dpi("tli_tlm_fifo_getif",channel_id,ID)
{
   SC_THREAD(driver);
// bind the export with internal fifo
   fw_xport(fw_fifo);
}

void tli_tlm_fifo_getif::driver()
{
   while(1)
   {
   tli_pack_data tpd;
// get the packed data from TLI
   m_tlm_dpi.peek(tpd,&tpd);
// put the data into fifo
      fw_fifo.put(&tpd);
// call pop() to indicate to TLI that data is received
      m_tlm_dpi.pop();
   }  
}

