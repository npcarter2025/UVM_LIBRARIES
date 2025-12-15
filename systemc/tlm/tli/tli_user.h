/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/

#ifndef TLI_USER_H
#define TLI_USER_H

// -----------------------------------------------------------------------
//
// tli_user.h : central include file for TLI support connecting VMM <--> SystemC TLM 2.0
//
// ------------------------------------------------------------------------

#include "tli_type_tlmgp.h"
#include "tli_conv2_tlmgp.h"
#include "tli_tlm_dpi.h"
#include "tli_tlm_sc_at_phase_base.h"
#include "tli_msglog.h"

#ifdef NON_VCS
   #define IO_PRINTF(x) printf("%s",x);
#else
   #include "vcsuser.h"
   #define IO_PRINTF(x) io_printf(x);
#endif

#endif  //ifndef TLI_USER_H

