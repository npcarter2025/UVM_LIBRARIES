//------------------------------------------------------------------------------
// SYNOPSYS CONFIDENTIAL -- This is an unpublished, proprietary work of
// Synopsys, Inc., and is fully protected under copyright and trade secret
// laws. You may not view, use, disclose, copy, or distribute this file or
// any information contained herein except pursuant to a valid written
// license from Synopsys.
//------------------------------------------------------------------------------
//
// File          : zceiMessageInPort_cmd.v
// Description   : BB of zceiMessageInPort_cmd.
//
//------------------------------------------------------------------------------

// Module
module zceiMessageInPort_cmd #(

  PWIDTH = 32

) (

  output                transmitReady,
  input                 receiveReady,
  output [PWIDTH - 1:0] message

);

endmodule
