
/********************************************************
 * File:        cosimTF.v
 *              Cosimulation Task Function Alignment Module
 * Author:      Ching-Ping Chou
 * Date:        2017/08/16
 *		2017/08/17 use zemi3_event
 *		2017/09/01 use cosimTF.vh in user codes
 *		2017/09/13 use blocking assignment to avoid zemi3 inserting 1 uclock delay
 ********************************************************/

`ifdef COSIM_SIM
 `define posedgeUclock	@( posedge uclock );
`else
 `define posedgeUclock (* zemi3_pure_event *);
`endif

  
(* zebu_model, name="cosimTF", configuration="ID", rename="cosimTF_ID_", hwcosim_internal *)
module cosimTFTemplateHalt // require: substitute ID with actual instance number
  #( parameter IWORD  = 2,	// # of import msg output ports and export msg input ports
     parameter OWORD  = 2 )	// # of import msg input ports and export msg output ports
  ( // control
    output	iready,	// generate if ( IWORD > 0 )
    input	isync,	// generate if ( IWORD > 0 )
    input	oact,	// generate if ( OWORD > 0 )
    output	oready, // generate if ( OWORD > 0 )
    output	busy,
    output	error,
    output      tfpo,
    output      decouple_tfpo,
    output      decouple_tfpi,
    input	uclock,
    input	ureset );


  /**********************************************
   *         handshaking flags example          *
   **********************************************/

  wire [IWORD-1:0]	iflag, iflag0;
  wire [OWORD-1:0]	oflag, oflag0, oflag1;

`ifdef COSIM_EXAMPLE
  // XMR from/to Task/Function instances
  assign {iflag[0],iflag0[0],oflag[0],oflag1[0], oflag0[0]}
    = {userHierInstA.cosimIflag_ix>,userHierInstA.cosimIflag0_ix>,userHierInstA.cosimOflag_<ox>,userHierInstA.cosimOflag1_<ox>, userHierInstA.cosimOflag0_<ox>};
  assign {iflag[1],iflag0[1],oflag[1],oflag1[1], oflag0[1]}
    = {userHierInstB.cosimIflag_iy>,userHierInstB.cosimIflag0_iy>,userHierInstB.cosimOflag_<oy>,userHierInstB.cosimOflag1_<oy>, userHierInstB.cosimOflag0_<oy>};
  // ...
`endif

  integer go, gi;

  /**********************************************
   *                    input                   *
   **********************************************/

  reg [IWORD-1:0] iflag1;
  reg 		  iready0, isync0;

  initial begin
    // ureset won't work in zemi3
    iflag1 = 0;  iready0 = 0;  isync0 = 0;
  end

  export "DPI-C" function cosimPI_Mask;
  (* name="cosimPI_Mask", rename="cosimPI_Mask_ID_" *)
  function void cosimPI_Mask( input bit [IWORD-1:0] mask );
    begin
      (* BA2NBA *)iflag1 = iflag1 ^ mask;
    end
  endfunction

  always begin
    `cosimUclkCycle;
    if ( isync ^ isync0 ) (* BA2NBA *)iready0 = iready;
    (* BA2NBA *)isync0 = isync;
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

  wire [OWORD-1:0]      omask = oflag ^ oflag0;
  reg                   oready0, oready1;
  reg  [OWORD-1:0]	oflag1_r;

  initial begin
    // ureset won't work in zemi3
    oready0 = 0; oready1 = 0; oflag1_r = 0;
  end

  always begin
    `cosimUclkCycle;
    (* BA2NBA *)oflag1_r = oflag1;
  end

  assign tfpo = ((oflag1 ^ oflag1_r) != 0);

  (* name="cosimPO_Mask", rename="cosimPO_Mask_ID_" *)
  import "DPI-C" function void cosimTF_PO_Mask( input bit [OWORD-1:0] mask );

  (* name="cosimTF_PO_Mask", rename="cosimPO_Mask_ID_" *)
  always begin
    `posedgeUclock
    if ( oact ) begin
      if ( |omask ) begin
        (* BA2NBA *)oready1 = ~oready1;
        cosimTF_PO_Mask(omask);
        (* BA2NBA *)oready0 = ~oready0;
      end
    end
  end

  assign oready = oact && omask ? ~oready1 : oready1;

  /**********************************************
   *               module busy                  *
   **********************************************/
  assign busy = (OWORD > 0) ? (oready != oready0) : 0;      // variable undefined when OWORD==0

endmodule
