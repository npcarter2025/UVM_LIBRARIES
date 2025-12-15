
/********************************************************
 * File:        cosimTime.v
 *              Cosimulation Time Module
 * Author:      Ching-Ping Chou, Lucien Hsu
 * Date:        2017/06/12,
 *              2017/06/14 change oact to level sensitive
 *              2017/06/26 use zemi3_event
 *              2017/08/17 remove output port synci
 *              2017/08/17 matching oact cycle with task function
 *              2017/08/18 replace zemi3_event with zemi3_pure_event
 *              2017/08/21 use `cosimUclkCycle
 *                         rollback to fast sync cycle for HW test
 *              2017/08/22 fix dtvc latch enable too wide
 *                         use COSIM_SIM
 *              2017/08/30 add "void" for export DPI functions
 *		        2017/09/01 move ureset block to initial block
 *		        2017/09/13 use blocking assignment to avoid zemi3 inserting 1 uclock delay
 *		2017/09/19 correct dtemu0 update condition
 *		2017/12/01 workaround zemi3 inserting dtemu_0
 *		2017/12/04 add dtsim FIFO to handle unalign isync/time burst
 *		2018/04/03 add accdtemu, dtskip inputs for cosimTime to postpone dtemu TX
 ********************************************************/

`ifdef COSIM_SIM
 `define cosimUclkCycle @( posedge uclock )
`else
 `define cosimUclkCycle (* zemi3_pure_event *)
`endif


(* zebu_model, name="cosimTime", configuration="ID", rename="cosimTime_ID_", hwcosim_internal *)
module cosimTimeTemplate
  #( parameter DTIMERES = 24 )
  ( output [63:0]   dtsim,accdtsim,
    input [63:0] dtemu, accdtemu,
    input 	 dtskip,
    output 	     iready, // toggle
    input 	     isync, // toggle
    input 	     oact, // level
    output 	     oready, // toggle
    output 	     busy,
    input 	     uclock,
    input 	     ureset,
    output       error );

  /**********************************************
   *                    input                   *
   **********************************************/

  reg		iready0, isync0, iwerr, irerr;
  wire		synci;
  reg [63:0]	dtsimFF[15:0], accdtsimFF[15:0];
  reg [4:0]	iwp, irp;
  integer	ii;
  initial begin
    iwp = 0;  iwerr = 0;
    for ( ii=0; ii<16; ii=ii+1 ) begin
        dtsimFF[ii] = 0;
        accdtsimFF[ii] = 0;end
  end

  // when no PI change, write delta==dtsim with will also induce PO TX
  export "DPI-C" function cosimTime_0_simDelta;
  function void cosimTime_0_simDelta( input bit [63:0] delta, input bit [63:0] acc );
    begin
      (* BA2NBA *)dtsimFF[iwp[3:0]] = delta;
      (* BA2NBA *)accdtsimFF[iwp[3:0]] = acc;
      if ( (iwp^5'h10) != irp+synci ) (* BA2NBA *)iwp = iwp + 1;
      (* BA2NBA *)iwerr = (iwp^5'h10) == irp+synci;
    end
  endfunction // cosimTime_0_simDelta

  initial begin
    iready0 = 0;  isync0 = 0;  irp = 0;  irerr = 0;
  end
  always begin
    `cosimUclkCycle;
    /* if ( ureset ) begin
      (* BA2NBA *)iready0 = 0;  (* BA2NBA *)isync0 = 0;
      (* BA2NBA *)irp = 0;  (* BA2NBA *)irerr = 0;
    end else */ if (synci) begin
      (* BA2NBA *)iready0 = iready;
      if ( iwp != irp ) (* BA2NBA *)irp = irp + 1;
      (* BA2NBA *)irerr = iwp == irp;
    end
    (* BA2NBA *)isync0 = isync;
  end

  assign error = iwerr | irerr;
  assign dtsim = dtsimFF[irp-1+synci&15];
  assign accdtsim = accdtsimFF[irp-1+synci&15];
  assign iready = iwp == irp ? iready0 : ~iready0;
  assign synci = isync != isync0;


  /**********************************************
   *                    output                  *
   **********************************************/

  localparam DTRES1 = DTIMERES <= 32 ? 32 : 64;

  reg [DTIMERES-1:0]    dtemu0;
  reg [DTRES1-1:0]      accdtemu0;
  wire                  dtvc = dtemu0 != dtemu[DTIMERES-1:0] || accdtemu0 != accdtemu[DTRES1-1:0];
  reg                   oready0, oready1;

  import "DPI-C" function void cosimTime_0_emuDelta( input bit [DTRES1-1:0] delta, input bit [DTRES1-1:0] acc );

  initial begin
      dtemu0 = 0;  oready0 = 0;  oready1 = 0;
  end

`ifndef COSIM_SIM
  (* name="cosimTime_0_emuDelta" *)
  always begin
    `cosimUclkCycle;
    /* if ( ureset ) begin
      (* BA2NBA *)dtemu0 = 0;  (* BA2NBA *)oready0 = 0;  (* BA2NBA *)oready1 = 0;
    end else */ begin
      if ( oact & !dtskip ) begin
        if ( dtvc ) begin
          (* BA2NBA *)oready1 = ~oready1;
          (* BA2NBA *)dtemu0 = dtemu;		// move before DPI to avoid zemi3 inserting dtemu_0
          (* BA2NBA *)accdtemu0 = accdtemu;
          cosimTime_0_emuDelta(dtemu,accdtemu);  // streaming, min 0 cycle, rx is ready except full
          (* BA2NBA *)oready0 = ~oready0;
        end
      end
    end // else: !if( ureset )
  end
`endif

  assign oready = oact & ~dtskip & dtvc ? ~oready1 : oready1;
  assign busy = oready != oready0;

endmodule // cosimTime_0_
