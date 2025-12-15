/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/

#ifndef _TLI_CONV2_TLMGP_H_
#define _TLI_CONV2_TLMGP_H_

#include <systemc.h>
#include "svdpi.h"
#include "tlm.h"
#include "tli_packunpack.h"
// ---------------------------------------------------------------------------
//
// tli_conv2_tlmgp: TLI type converter SV<->C++ for tlmgp = TLM 2.0 generic
// payload based on pack/unpack
// based on pack/unpack
//
// ---------------------------------------------------------------------------

template<typename T>
void tli_conv2_pack_tlmgp(tli_pack_data& P, T &gp);

template <typename T>
void tli_conv2_unpack_tlmgp(tli_pack_data& P, T &gp);


#endif
