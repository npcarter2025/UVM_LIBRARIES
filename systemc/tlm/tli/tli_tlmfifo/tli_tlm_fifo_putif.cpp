/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/

#include "tli_tlm_fifo_putif.h"

tli_tlm_fifo_putif::tli_tlm_fifo_putif(sc_core::sc_module_name name,
         std::string channel_id,
         const unsigned int ID):
         sc_module(name),
         m_tlm_dpi("tli_tlm_fifo_putif",channel_id,ID)
{
   SC_THREAD(driver);
// bind the export with internal fifo
   bw_xport(bw_fifo);
}

void tli_tlm_fifo_putif::driver()
{
   tli_pack_data *tpd;
   while(1)
   {
// put the data into fifo
      tpd = bw_fifo.get();
// put the packed data to TLI
      m_tlm_dpi.put(*tpd,tpd);
   }  
}

