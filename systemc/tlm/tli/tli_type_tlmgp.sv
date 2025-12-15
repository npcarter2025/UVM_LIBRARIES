/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/

`ifndef TLI_TYPE_TLMGP_SV
`define TLI_TYPE_TLMGP_SV

class tlmpkt;   // generic packet type
   logic[7:0] PBA[];
   byte unsigned UBA[];
   int phase;
   int delay;
endclass: tlmpkt
    
`endif
