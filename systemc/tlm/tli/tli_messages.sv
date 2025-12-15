/*********************************************************************
 * Copyright (c) 2011 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/

//############################################################################
//This file provides a macro to the core TLI adapter to issue the error messages
//#############################################################################

//# To align TLI adapter messages with UVM
`ifdef TLI_MSGALIGN_UVM

`define TLI_ERROR_MSG(msg1, msg2) \
	`uvm_error(msg1, msg2);

`endif


//## To align TLI adapter messages with VMM 
`ifdef TLI_MSGALIGN_VMM

`define TLI_ERROR_MSG(msg1, msg2) \
	`vmm_error(msg1, msg2);

`endif

`ifndef TLI_MSGALIGN_UVM
`ifndef TLI_MSGALIGN_VMM

`define TLI_ERROR_MSG(msg1, msg2) \
	$display(msg1, msg2);	
`endif
`endif



