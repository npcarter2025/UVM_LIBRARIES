//------------------------------------------------------------------------------
// SYNOPSYS CONFIDENTIAL -- This is an unpublished, proprietary work of
// Synopsys, Inc., and is fully protected under copyright and trade secret
// laws. You may not view, use, disclose, copy, or distribute this file or
// any information contained herein except pursuant to a valid written
// license from Synopsys.
//------------------------------------------------------------------------------
//
// File          : zceiMessageOutPort_stat.v
// Description   : BB of zceiMessageOutPort_stat.
//
//------------------------------------------------------------------------------

// Module
module zceiMessageOutPort_stat #(

  PWIDTH = 1600

) (

  input                 transmitReady,
  output                receiveReady,
  input  [PWIDTH - 1:0] message

);

endmodule
