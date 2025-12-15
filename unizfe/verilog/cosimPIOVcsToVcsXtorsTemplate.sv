
/********************************************************
 * File:        cosimPIO.v
 *              Cosimulation PIO Module
 * Author:      Ching-Ping Chou
 * Date:        2017/06/12,
 *              2017/06/14 change oact to level sensitive
 *              2017/06/26 use zemi3_event
 *              2017/07/11 optimize pi handshaking logic
 *              2017/08/30 add "void" for export DPI functions
 *
 * Changes specific to VcsToVcsXtors:
 * 1) change type of input/output port named "out"/"in" from
 *    "reg" to "bit".
 *    (this change may be done in default xtor also)
 * 2) cosimPI_Rx : iflag[gi]: instead of flipping its value,
 *    set it to 1. Effect should effectively be same.
 * 3) always block for cosimPI_Rx:
 *    a) changed sync_edge to "1" in if-condition.
 *    b) changed nba to non-nba assignment for "in"
 *    c) set iflag[gi] to 0, instead of flipping it.
 * 4) change type of out0 from "reg" to "bit"
 *    (this may be done in default xtor also)
 * 5) added "firstTxCall" for time0 value propagation from Dut-to-TB.
 *    (this is to make sure cosimTx get called for very first
 *     uclock edge)
 * 6) always block for cosimTx: changed "oact" in if-cond to "1". 
 *
 ********************************************************/

(* name="cosimPIO", configuration="ID", rename="cosimPIO_ID_", hwcosim_internal *)
module cosimPIOVcsToVcsXtorsTemplate // require: substitute ID with actual instance number
  #( parameter IWIDTH = 256,    // primary in, ind, inc and padding
     parameter OWIDTH = 512,    // primary out and padding
     parameter ISIZE  = 128,    // PI message port size (32n)
     parameter OSIZE  = 256,    // PO message port size (32n)
     parameter IWORD  = (IWIDTH + ISIZE - 1) / ISIZE,   // derived parameter
     parameter OWORD  = (OWIDTH + OSIZE - 1) / OSIZE )
  ( // reversed direction port list
     output reg [IWORD*ISIZE-1:0] in,   // generate if ( IWIDTH > 0 )
     input  bit [OWORD*OSIZE-1:0] out,   // generate if ( OWIDTH > 0 )
    // control
    output                      iready, // generate if ( IWIDTH > 0 )
    input                       isync,  // generate if ( IWIDTH > 0 )
    input                       piprop, // PI propagation
    input                       oact,   // generate if ( OWIDTH > 0 )
    output                      oready, // generate if ( OWIDTH > 0 )
    output                      busy,
    output                      error,
    input uclock,
    input ureset
    );

  integer go, gi;
  reg [IWORD*ISIZE-1:0] in_temp;

  /**********************************************
   *                    input                   *
   **********************************************/

  localparam [IWORD*ISIZE-1:0] in0 = 0;         // initial value

  reg [IWORD-1:0] iflag, iflag0, iflag1, iforce;
  reg           iready0;

  initial begin
     iflag = 0;  iflag0 = 0;  iflag1 = 0;  iready0 = 0; iforce = 0;
  end

  reg isync_r = 0;
  always @(posedge uclock)
    (* BA2NBA *)isync_r = isync;

  wire isync_edge = isync ^ isync_r;

  export "DPI-C" function cosimPI_Rx;
  (* genVar="gi", genLoop="IWORD" *)
  (* name="cosimPI_Rx", rename="cosimPI_Rx_ID_gi_" *)
  function void cosimPI_Rx ( input bit [ISIZE-1:0] value, input bit frc );
    begin
      // (* BA2NBA *)iflag[gi] = ~iflag[gi];
      (* BA2NBA *)iflag[gi] = 1;
      (* BA2NBA *)in_temp[gi*ISIZE+ISIZE-1 -: ISIZE] = value;
      (* BA2NBA *)iforce[gi] = frc;
`ifdef VCS_SIMXL_TRACE_PIO
      $display("Time:%4d  cosimPI_Rx: in_temp: %x", $time, in_temp);
`endif
    end
  endfunction

  (* genVar="gi", genLoop="IWORD" *)
  always @(posedge uclock)
  begin
    if (1 /*isync_edge*/) begin
      if (iflag[gi])
      begin
        // make it non-nba assignment 
        (* BA2NBA *)in[gi*ISIZE+ISIZE-1 -: ISIZE] = in_temp[gi*ISIZE+ISIZE-1 -: ISIZE];
        (* BA2NBA *)iflag[gi] = 0;
        //(* BA2NBA *)iflag0[gi] = ~iflag0[gi];
      end
        if (piprop) begin
            (* BA2NBA *)in[gi*ISIZE+ISIZE-1 -: ISIZE] = in_temp[gi*ISIZE+ISIZE-1 -: ISIZE];
        end
    end
  end

  export "DPI-C" function cosimPI_Mask;
  (* name="cosimPI_Mask", rename="cosimPI_Mask_ID_" *)
  function void cosimPI_Mask( input bit [IWORD-1:0] mask );
    begin
      (* BA2NBA *)iflag1 = iflag1 ^ mask;
    end
  endfunction

   always @(posedge uclock)
    if (isync_edge) begin
	(* BA2NBA *)iready0 = ~iready0;
    end	

  assign iready = !((~(iflag^iflag0)) & (iflag1^iflag0)) && (iflag1^iflag0) != 0 ? ~iready0 : iready0;
  assign error = ((iflag^iflag0) != (iflag1^iflag0)) && (iflag1^iflag0) != 0;


  /**********************************************
   *                    output                  *
   **********************************************/

  bit [OWORD*OSIZE-1:0] out0;
  reg [OWORD-1:0]       omask, oflag, oflag0;
  reg                   oready0, oready1;

  // firstTxCall: special flag for testing mode, to make sure initial-value
  // gets propagated via Tx calls from DUT-to-TB, even if omask[] is not set
  // (say all signals have default 0 value)
  bit firstTxCall;

  initial begin
      firstTxCall <= 1;
      @(posedge uclock);
      // Using NBA here to make sure all Tx always block waiting on
      // posedge-uclock are done, before we reset firstTxCall.
      firstTxCall <= 0;
  end

  (* genVar="go", genLoop="OWORD" *)
  (* name="cosimPO_Tx", rename="cosimPO_Tx_ID_go_" *)
  import "DPI-C" function void cosimPO_Tx( input bit [OSIZE-1:0] value );

  (* genVar="go", genLoop="OWORD" *)
  always @(*) omask[go] = out0[go*OSIZE+OSIZE-1 -: OSIZE] != out[go*OSIZE+OSIZE-1 -: OSIZE];

  (* genVar="go", genLoop="OWORD" *)
  (* name="cosimPO_Tx", rename="cosimPO_Tx_ID_go_" *)
  always @(posedge uclock) begin
    if ( ureset ) begin
      (* BA2NBA *)out0[go*OSIZE+OSIZE-1 -: OSIZE] = out[go*OSIZE+OSIZE-1 -: OSIZE];
      (* BA2NBA *)oflag0[go] = 0;  (* BA2NBA *)oflag[go] = 0;
    end else if ( 1 /*oact*/ ) begin
      (* BA2NBA *)out0[go*OSIZE+OSIZE-1 -: OSIZE] = out[go*OSIZE+OSIZE-1 -: OSIZE];
      if ( firstTxCall || omask[go] ) begin
        (* BA2NBA *)oflag[go] = ~oflag[go];
        cosimPO_Tx(out[go*OSIZE+OSIZE-1 -: OSIZE]);
`ifdef VCS_SIMXL_TRACE_PIO
      $display("Time:%4d  cosimPO_Tx: out:     %x", $time, out);
`endif
        (* BA2NBA *)oflag0[go] = ~oflag0[go];
      end
    end
  end

  (* name="cosimPO_Mask", rename="cosimPO_Mask_ID_" *)
  import "DPI-C" function void cosimPIO_PO_Mask( input bit [OWORD-1:0] mask );

  (* genLoop="OWORD" *)
  (* name="cosimPIO_PO_Mask", rename="cosimPO_Mask_ID_" *)
  always @(posedge uclock) begin
    if ( ureset ) begin
      (* BA2NBA *)oready0 = 0;  (* BA2NBA *)oready1 = 0;
    end else if ( oact ) begin
      if ( |omask ) begin
        (* BA2NBA *)oready1 = ~oready1;
        cosimPIO_PO_Mask(omask);
        (* BA2NBA *)oready0 = ~oready0;
      end
    end
  end

  assign oready = omask ? ~oready1 : oready1;

  /**********************************************
   *               module busy                  *
   **********************************************/
  assign busy = (OWORD > 0) ? (oready != oready0 || oflag != oflag0 ) : 0;      // variable undefined when OWORD==0

endmodule // cosimPIO_ID_
