
/********************************************************
 * File:        cosimPassivePO.v
 *              Cosimulation Passive PO Module
 * Author:      Lucien Hsu
 * Date:        2018/09/06,
 ********************************************************/

`ifdef COSIM_SIM
 `define cosimUclkCycle @( posedge uclock )
`else
 `define cosimUclkCycle (* zemi3_pure_event *)
`endif


(* zebu_model, name="cosimPassivePO", configuration="ID", rename="cosimPassivePO_ID_", hwcosim_internal *)
module cosimPassivePOVcsToVcsXtorsTemplate // require: substitute ID with actual instance number
  #( parameter OWIDTH = 512,    // passive primary out and padding
     parameter OSIZE  = 256,    // passive PO message port size (32n)
     parameter OWORD  = (OWIDTH + OSIZE - 1) / OSIZE )
  ( // reversed direction port list
    input bit [OWORD*OSIZE-1:0]     out,   // generate if ( OWIDTH > 0 )
    // control
    input                       oact,   // generate if ( OWIDTH > 0 )
    output                      oready, // generate if ( OWIDTH > 0 )
    input                       check_passive_po, // from cosimCtrl
    output                      busy,
    output                      error,
    input                       uclock,
    input                       ureset );


  /**********************************************
   *                    output                  *
   **********************************************/

  integer go;
  bit [OWORD*OSIZE-1:0] out0;
  reg [OWORD-1:0]       omask, oflag, oflag0;
  reg                   oready0, oready1;
  bit [OWORD*OSIZE-1:0] out_passive;
  bit firstTxCall;
  initial begin
    firstTxCall <= 1;
    out0 = 0;  oflag = 0;  oflag0 = 0;
    oready0 = 0;  oready1 = 0;
    @(posedge uclock)
    firstTxCall <= 0;
  end

  // Xtor only sends VC of procedure PO w.r.t previous sent value and sends only for sync in 
  // with next event time same as next SW event time or structure PO
  assign out_passive = check_passive_po ? out : out0;

  (* genVar="go", genLoop="OWORD" *)
  (* name="cosimPassivePO_Tx", rename="cosimPassivePO_Tx_ID_go_" *)
  import "DPI-C" function void cosimPassivePO_Tx( input bit [OSIZE-1:0] value );

  (* genVar="go", genLoop="OWORD" *)
  always @(*) omask[go] = out0[go*OSIZE+OSIZE-1 -: OSIZE] != out_passive[go*OSIZE+OSIZE-1 -: OSIZE];

  (* genVar="go", genLoop="OWORD" *)
  (* name="cosimPassivePO_Tx", rename="cosimPassivePO_Tx_ID_go_" *)
  always begin
    `cosimUclkCycle;
    if ( /*oact*/ 1 ) begin
      out0[go*OSIZE+OSIZE-1 -: OSIZE] = out_passive[go*OSIZE+OSIZE-1 -: OSIZE];
      if ( firstTxCall || omask[go] ) begin
        oflag[go] = ~oflag[go];
        cosimPassivePO_Tx(out_passive[go*OSIZE+OSIZE-1 -: OSIZE]);
        oflag0[go] = ~oflag0[go];
      end
    end
  end

  (* name="cosimPassivePO_Mask", rename="cosimPassivePO_Mask_ID_" *)
  import "DPI-C" function void cosimPassivePO_Mask( input bit [OWORD-1:0] mask );

  (* genLoop="OWORD" *)
  (* name="cosimPassivePO_Mask", rename="cosimPassivePO_Mask_ID_" *)
  always begin
    `cosimUclkCycle;
    if ( oact ) begin
      if ( |omask ) begin
        oready1 = ~oready1;
        cosimPassivePO_Mask(omask);
        oready0 = ~oready0;
      end
    end
  end

  assign oready = oact && omask ? ~oready1 : oready1;

  /**********************************************
   *               module busy                  *
   **********************************************/
  assign busy = (OWORD > 0) ? (oready != oready0 || oflag != oflag0 ) : 0;      // variable undefined when OWORD==0

endmodule // cosimPassivePO_ID_
