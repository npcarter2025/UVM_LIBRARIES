/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/

#ifndef _TLI_TLM_FIFO_PUTIF_H_
#define _TLI_TLM_FIFO_PUTIF_H_

#include <systemc.h>
#include "tli_user.h"
#include "tli_packunpack.h"

#define TLI_TLM_TBLOG 1
#define TLI_TLM_DEBUG 1

using tlm::tlm_fifo;

class tli_tlm_fifo_putif
:public sc_core::sc_module
{
public:
   sc_export<tlm::tlm_fifo_put_if<tli_pack_data*> > bw_xport;

   SC_HAS_PROCESS(tli_tlm_fifo_putif);
// constructor
   tli_tlm_fifo_putif(sc_core::sc_module_name name, std::string, const unsigned int ID=0);

// thread to get data from tli and put into fifo
   void driver(void);

private:

// fifo to store packed data
   tlm_fifo<tli_pack_data*> bw_fifo;

// tli dpi class instance to acess dpi methods peek(), pop(), update() etc
   tli_tlm_dpi     m_tlm_dpi;
};

#endif
