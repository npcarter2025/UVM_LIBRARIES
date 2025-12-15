
/********************************************************
 * File:        cosimPIO.v
 *              Cosimulation PIO Module
 * Author:      Ching-Ping Chou, Lucien Hsu
 * Date:        2017/06/12,
 *              2017/06/14 change oact to level sensitive
 *              2017/06/26 use zemi3_event
 *              2017/07/11 optimize pi handshaking logic
 *              2017/08/17 remove output port isync_edge and change its
 *                         circuit.
 *              2017/08/17 matching oact cycle with task function;
 *                         conditional update in[] and iflag0[].
 *              2017/08/18 replace zemi3_event with zemi3_pure_event
 *              2017/08/21 use `cosimUclkCycle
 *                         rollback to fast sync cycle for HW test
 *                         use COSIM_SIM
 *              2017/08/30 add "void" for export DPI functions
 *		        2017/09/01 iready0 only update to iready
 *			               move ureset block to initial block
 *		        2017/09/13 use blocking assignment to avoid zemi3 inserting 1 uclock delay
 ********************************************************/

`ifdef COSIM_SIM
 `define cosimUclkCycle @( posedge uclock )
`else
 `define cosimUclkCycle (* zemi3_pure_event *)
`endif


(* zebu_model, name="cosimPIO", configuration="ID", rename="cosimPIO_ID_", hwcosim_internal *)
module cosimPIOTemplate // require: substitute ID with actual instance number
  #( parameter IWIDTH = 256,    // primary in, ind, inc and padding
     parameter OWIDTH = 512,    // primary out and padding
     parameter ISIZE  = 128,    // PI message port size (32n)
     parameter OSIZE  = 256,    // PO message port size (32n)
     parameter IWORD  = (IWIDTH + ISIZE - 1) / ISIZE,   // derived parameter
     parameter OWORD  = (OWIDTH + OSIZE - 1) / OSIZE )
  ( // reversed direction port list
     output bit [IWORD*ISIZE-1:0] in,   // generate if ( IWIDTH > 0 )
     input [OWORD*OSIZE-1:0]     out,   // generate if ( OWIDTH > 0 )
    // control
    output                      iready, // generate if ( IWIDTH > 0 )
    input                       isync,  // generate if ( IWIDTH > 0 )
    input                       piprop, // PI propagation
    input                       oact,   // generate if ( OWIDTH > 0 )
    output                      oready, // generate if ( OWIDTH > 0 )
    output                      busy,
    output                      error,
    input                       uclock,
    input                       ureset );

  integer go, gi;
  bit [IWORD*ISIZE-1:0] in_temp;

  /**********************************************
   *                    input                   *
   **********************************************/

  localparam [IWORD*ISIZE-1:0] in0 = 0;         // initial value

  bit [IWORD-1:0] iflag, iflag0, iflag1, iforce, iforce0;
  bit           iready0, isync0;

  initial begin
    iflag = 0;  iflag1 = 0;  in_temp = in0;
    iflag0 = 0;  in = in0;
    iready0 = 0;  isync0 = 0; iforce = 0; iforce0 = 0;
  end

  wire isync_edge = isync ^ isync0;

  export "DPI-C" function cosimPI_Rx;
  (* genVar="gi", genLoop="IWORD" *)
  (* name="cosimPI_Rx", rename="cosimPI_Rx_ID_gi_" *)
  function void cosimPI_Rx ( input bit [ISIZE-1:0] value, input bit frc );
    begin
      if (!frc) begin
        (* BA2NBA *)iflag[gi] = ~iflag[gi];
      end
      else begin
        (* BA2NBA *) iforce[gi] = ~iforce[gi];
      end
      (* BA2NBA *)in_temp[gi*ISIZE+ISIZE-1 -: ISIZE] = value;
    end
  endfunction

  (* genVar="gi", genLoop="IWORD" *)
  always begin
    `cosimUclkCycle;
    /* if ( ureset ) begin
      (* BA2NBA *)in[gi*ISIZE+ISIZE-1 -: ISIZE] = in_temp[gi*ISIZE+ISIZE-1 -: ISIZE];
      (* BA2NBA *)iflag0[gi] = 0;
    end else */ if (isync_edge && (iflag[gi]^iflag0[gi])) begin
//      (* BA2NBA *)in[gi*ISIZE+ISIZE-1 -: ISIZE] = in_temp[gi*ISIZE+ISIZE-1 -: ISIZE];
      (* BA2NBA *)iflag0[gi] = ~iflag0[gi];
    end

    if (piprop || (iforce[gi] ^ iforce0[gi])) begin
       (* BA2NBA *)in[gi*ISIZE+ISIZE-1 -: ISIZE] = in_temp[gi*ISIZE+ISIZE-1 -: ISIZE];
       if (iforce[gi] ^ iforce0[gi]) begin
          (* BA2NBA *)iforce0[gi] = ~iforce0[gi];
       end
    end
  end


  export "DPI-C" function cosimPI_Mask;
  (* name="cosimPI_Mask", rename="cosimPI_Mask_ID_" *)
  function void cosimPI_Mask( input bit [(IWORD > 0? IWORD: 1)-1:0] mask );
    begin
      (* BA2NBA *)iflag1 = iflag1 ^ mask;
    end
  endfunction

   always begin
     `cosimUclkCycle;
     /* if ( ureset ) (* BA2NBA *)iready0 = 0;
      else */ begin
        if (isync_edge) (* BA2NBA *)iready0 = iready;
        (* BA2NBA *)isync0 = isync;
      end
   end

// comparator ">=" in previous version code " (iflag^iflag0) >= (iflag1^iflag0) " creates huge circuit
// refactor as below 
// the bit of iflag1 is 1 but the corresponding bit of iflag is 0, iready keep waiting iready = iready0.
// the bit of iflag1 is 1 and the corresponding bit of iflag is 1, iready toggles iready = ~iready0.
  assign iready = !((~(iflag^iflag0)) & (iflag1^iflag0)) && (iflag1^iflag0) != 0 ? ~iready0 : iready0;
// comparator ">" in previous version code " (iflag^iflag0) > (iflag1^iflag0) " creates huge circuit
// refactor as below that issue error signal whenever only one of iflag and iflag1 bit is toggled.
  assign error = ((iflag^iflag0) != (iflag1^iflag0)) && (iflag1^iflag0) != 0;

  /**********************************************
   *                    output                  *
   **********************************************/

  bit [OWORD*OSIZE-1:0] out0;
  bit [OWORD-1:0]       omask = 0, oflag = 0, oflag0 = 0;
  bit                   oready0 = 0, oready1 = 0;
  initial begin
    out0 = 0;  oflag = 0;  oflag0 = 0;
    oready0 = 0;  oready1 = 0;
  end

  (* genVar="go", genLoop="OWORD" *)
  (* name="cosimPO_Tx", rename="cosimPO_Tx_ID_go_" *)
  import "DPI-C" function void cosimPO_Tx( input bit [OSIZE-1:0] value );

  (* genVar="go", genLoop="OWORD" *)
  always @(*) omask[go] = out0[go*OSIZE+OSIZE-1 -: OSIZE] != out[go*OSIZE+OSIZE-1 -: OSIZE];

  (* genVar="go", genLoop="OWORD" *)
  (* name="cosimPO_Tx", rename="cosimPO_Tx_ID_go_" *)
  always begin
    `cosimUclkCycle;
    /* if ( ureset ) begin
      (* BA2NBA *)out0[go*OSIZE+OSIZE-1 -: OSIZE] = 0; //out[go*OSIZE+OSIZE-1 -: OSIZE];
      (* BA2NBA *)oflag0[go] = 0;  (* BA2NBA *)oflag[go] = 0;
    end else */ if ( oact ) begin
      (* BA2NBA *)out0[go*OSIZE+OSIZE-1 -: OSIZE] = out[go*OSIZE+OSIZE-1 -: OSIZE];
      if ( omask[go] ) begin
        (* BA2NBA *)oflag[go] = ~oflag[go];
        cosimPO_Tx(out[go*OSIZE+OSIZE-1 -: OSIZE]);
        (* BA2NBA *)oflag0[go] = ~oflag0[go];
      end
    end
  end

  (* name="cosimPO_Mask", rename="cosimPO_Mask_ID_" *)
  import "DPI-C" function void cosimPIO_PO_Mask( input bit [OWORD-1:0] mask );

  (* genLoop="OWORD" *)
  (* name="cosimPIO_PO_Mask", rename="cosimPO_Mask_ID_" *)
  always begin
    `cosimUclkCycle;
    /* if ( ureset ) begin
      (* BA2NBA *)oready0 = 0;  (* BA2NBA *)oready1 = 0;
    end else */ if ( oact ) begin
      if ( |omask ) begin
        (* BA2NBA *)oready1 = ~oready1;
        cosimPIO_PO_Mask(omask);
        (* BA2NBA *)oready0 = ~oready0;
      end
    end
  end

  assign oready = oact && omask ? ~oready1 : oready1;

  /**********************************************
   *               module busy                  *
   **********************************************/
  assign busy = (OWORD > 0) ? (oready != oready0 || oflag != oflag0 ) : 0;      // variable undefined when OWORD==0

endmodule // cosimPIO_ID_
