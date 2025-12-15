/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/

#ifndef TLI_TLM_SC_AT_PHASE_BASE_H_
#define TLI_TLM_SC_AT_PHASE_BASE_H_

class tli_tlm_sc_at_phase_base
{
public:
   tli_pack_data     *m_pck;
   virtual ~tli_tlm_sc_at_phase_base() {}
   virtual int driver(void*,int&,int&) = 0; 
   virtual void* allocate_gp() = 0;
};

class tli_tlm_sc_analysis_base
{
public:
  tli_pack_data   *m_pck;
   virtual ~tli_tlm_sc_analysis_base(){}
   virtual void write(void*) = 0;
   virtual void* allocate_gp() = 0; 
};
#endif
