
/********************************************************
 * File:        cosimCtrl.v
 *              Cosimulation Control Module
 * Author:      Ching-Ping Chou, Lucien Hsu, Lloyd Luo
 * Date:        2017/06/12,
 *              2017/06/14 change oact to level sensitive
 *              2017/06/26 use zemi3_event; update dthw and dtsw
 *              2017/08/08 bug-fix for allsync assignment
 *              2017/08/17 Lucien: removed the redundant circuit
 *              2017/08/17 matching oact cycle with task function
 *              2017/08/21 use `cosimUclkCycle
 *                         rollback to fast sync cycle for HW test
 *              2017/08/22 add monitor;
 *                         shouldn't mix ss= and ss<=
 *                         use COSIM_SIM
 *              2017/08/30 add "void" for export DPI functions
 *		        2017/09/01 move ureset block to initial block
 *		        2017/09/13 use blocking assignment to avoid zemi3 inserting 1 uclock delay
 *		2017/09/19 oready0 update after call cosimCtrlOSync
 *			   update ss before change accdtsw to avoid potential racing at next*
 *		2017/11/17 advance HW timestamp by accdtsw from SWRX->HWTX
 *		2017/11/21 use real HW clock control
 *		2017/11/30 dt tx/rx should not be treated as PO/PI
 *			   isync with no PI but dtsw==0 will flush HW time
 *		2017/12/01 workaround zemi3 inserting oready_0
 *		2017/12/04 fix dtsim timing.
 *			   force HWTXpre between HWTX burst to wait for OSync zemi3 state machine
 *		2017/12/07 fix HW time advancing value in HWTXpre state
 *		2017/12/26 1. Protect dtemu by the condition: accdtsw != DTIMERES'hff
 *		           2. Fix the tracking error for simulation delta (dtsw0)
 *		2018/04/03 add accdtemu, dtskip outputs for cosimTime to postpone dtemu TX
 *		2018/04/03 skip osync when nopo
 *		2018/04/18 fix advt latch race or glitch
 *		2018/07/10 Send accdtemu to SW when nextsw and nexthw are asserted
 *		2018/09/10 Create the signal tolerance_effect to detect tolerance mode
 *		and use it to prevent the incorrect dtemu being subtracted from
 *		incoming dtsw.		
 *		2018/09/20 Support passive procedure PO: the passive PO is sent only
 *		when a) struct PO is also sent b) the next event belongs to SW. The
 *		xtor ID of cosimPassivePO should be the largest number for simplicity.
 *              2020/06/19 Use PPO_BIT_MASK to mask out the corresponding bit
 *              of cosimPassivePO from oready to detect other active po and to
 *              fix the combinational loop introduced by cosimConf.
 ********************************************************/

`ifdef COSIM_SIM
 `define cosimUclkCycle	@( posedge uclock )
`else
 `define cosimUclkCycle	(* zemi3_pure_event *)
`endif

`ifndef COSIM_SIM
(* zebu_model, ZebuIgnoreZemi3Processing *)
module cosimRtlClkCtrl
  #( parameter DTIMERES = 24 )
  ( input  [DTIMERES-1:0]  advt,
    input                  cclkrdy,
    output [DTIMERES-1:0]  dthw,
    output                 cen );

  wire uclock;

  /* Earlier, COSIM_ZS4 directive was used to include the specific module
   * instances based on the target hardware (ZS4 vs ZS3).
   * `ifndef COSIM_ZS4
   *      zebu_bb_gdelay GDT(.out(dthw));
   *      zebu_bb_delay DT(.in(advt),.clk(uclock),.inDis(1'b0),.load(1'b1),.out());
   * `else
   *      zebu_bb_ts_rtl_clock GDTDT(.ts_g_min(dthw),.ts_g_en(),.ts_l_min(advt),.ts_l_rdy(1'b1));
   * `endif
   * The above style would demand maintaining two different precompiled AN.DB,
   * one for ZS3 and another for ZS4, for the UUM flow.
   * To avoid the overhead of maintaining two differnt precompiled AN.DB, the
   * module instances needed for both ZS3 and ZS4 are instantiated
   * unconditonally in the module definition. Later, in the elaboration,
   * depending on the target hardware, SIMXL instrumentation prunes the module
   * instances not needed for the target hardware flow */

  /**************************************************************************/
  /* The following module instances (GDT, DT) will be deleted in Orion flow */
  /* Module instances related to non-Orion flow */  

  zebu_bb_gdelay GDT(.out(dthw));
  zebu_bb_delay DT(.in(advt),.clk(uclock),.inDis(1'b0),.load(1'b1),.out());

  /****************************************************************************/
  /* The following module instance (GDTDT) would be deleted in non-Orion flow */
  /* The attribute 'hwcosim_zs4' is just an indication and of no significance as of now */

  (* hwcosim_zs4 *)
  zebu_bb_ts_rtl_clock GDTDT(.ts_g_min(dthw),.ts_g_en(),.ts_l_min(advt),.ts_l_rdy(1'b1));

  rtlClockControl CCLK(.uclock(uclock),.ureset(),.readyForCclock(cclkrdy),.cclockEnabled(cen));
endmodule
`endif

(* zebu_model, name="cosimCtrl", hwcosim_internal *)
module cosimCtrlTemplate
  #( parameter NCOSIM = 1,  // Number of cosim xtors excluding cosimPassivePO
     parameter NPCOSIM = 1, // Number of cosimPassivePO xtors. Will be changed to 0 internally if there is no passive PO. 
     parameter PPO_BIT_POSITIONS = {(NCOSIM+NPCOSIM){1'b0}}, // The bit position of cosimPassivePO in oready based on its xtorId. E.g. if xtorId=6, PPO_BIT_POSITIONS should be 'b0100_0000
     parameter PPO_BIT_MASK = {(NCOSIM+NPCOSIM){1'b1}}, // The bit mask to mask out cosimPassivePO from oready. E.g. if xtorId=6, PPO_BIT_MASK should be 'b1011_1111
     parameter DTIMERES = 24,  // 16, 24, 32, 64
     parameter STATUSWORD = 10,     // 32-bit-word width of status
     parameter COSIMCTRL_TYPE_ORIGINAL = 2 )
  ( input [63:0]                dtsim, accdtsim,
    output [63:0]               dtemu,
    output reg [63:0] 	accdtemu,
    output reg 		dtskip,
    input [NCOSIM+NPCOSIM-1:0]          iready, // toggle
    output [NCOSIM+NPCOSIM-1:0]		isync,  // toggle
    output                  piprop,
    output reg                  oact,   // level
    input [NCOSIM+NPCOSIM-1:0]          oready, // toggle
    output                      check_passive_po,  // to cosimPassivePO
    input [NCOSIM+NPCOSIM-1:0]          busy, // level
    // From cosimConf
    input           gdecouple,
    input           swreq,
    input [31:0]    dtcount_max,
    input           init_finished,
    input           disable_ccc,
    // To cosimConf
    output [3:0]                cosimctrl_type,
    output [STATUSWORD*32-1:0] status,
    input			uclock, 
    input			ureset, 
    output reg			cclkrdy, 
    input			cclken,
    input			decouple_tfpo,
    input 			decouple_tfpi);


  /**********************************************
   *                  time                      *
   **********************************************/

  localparam DTRES1 = DTIMERES <= 32 ? 32 : 64;

  wire [DTIMERES-1:0] 	dthw;
  // TODO: should it be 64 or DTIMERES?
  reg [63:0]            accdtsw;
  assign dtemu = dthw - ((0 != accdtsim)?(accdtsim+accdtsw) : accdtsw);

  reg [DTIMERES-1:0] 	advt, advt0;
  wire 			cen;	// replace cclken
  reg 			cclkenR;
  // if DTIMERES != 24, replace with the matching width module
  // zebu_bb_ts_rtl_clock CCLK(.ts_g_min(dthw),.ts_g_en(cen),.ts_l_min(advt),.ts_l_rdy(cclkrdy));

/*
  zebu_bb_gdelay GDT(.out(dthw));
  zebu_bb_delay DT(.in(advt),.clk(uclock),.inDis(1'b0),.load(1'b1),.out());
  rtlClockControl CCLK(.uclock(),.ureset(),.readyForCclock(cclkrdy),.cclockEnabled(cen));
*/
`ifndef COSIM_SIM
  cosimRtlClkCtrl #(DTIMERES) clkCtrlInst(advt, cclkrdy, dthw, cen);
`endif

  /**********************************************
   *                 input                      *
   **********************************************/

  reg [NCOSIM+NPCOSIM-1:0]      isync0, isync1, imask;
  reg                   iwrite0, iwrite;
  wire                  synci;
  reg                   igo;
  initial begin
    isync1 = 0;  imask = 0;  iwrite = 0;
  end


  export "DPI-C" function cosimCtrlISync;
  function void cosimCtrlISync( input bit [NCOSIM+NPCOSIM-1:0] sync );       // sync==0 allowed
    begin
      (* BA2NBA *)iwrite = ~iwrite;
      (* BA2NBA *)imask = sync;
      (* BA2NBA *)isync1 = isync1 ^ sync;
    end
  endfunction

  initial begin
      isync0 = 0;  iwrite0 = 0;
  end
  always begin
    `cosimUclkCycle;
    /* if ( ureset ) begin
      (* BA2NBA *)isync0 = 0;  (* BA2NBA *)iwrite0 = 0;
    end else */ if (synci) begin
      (* BA2NBA *)isync0 = isync1;
      (* BA2NBA *)iwrite0 = ~iwrite0; 
    end
  end

  assign cosimctrl_type = COSIMCTRL_TYPE_ORIGINAL;
  assign isync = synci ? isync1 : isync0;
  assign synci = igo && iwrite != iwrite0 && ((iready ^ isync0) & imask) == imask;


  /**********************************************
   *                 output                     *
   **********************************************/

  reg [NCOSIM+NPCOSIM-1:0] oready0, oready00;
  reg              owrite0, owrite;
  wire             busyo;

  import "DPI-C" function void cosimCtrlOSync( input bit [NCOSIM+NPCOSIM-1:0] sync ); // sync==0 allowed

  initial begin
    oready0 = 0;  oready00 = 0;  owrite0 = 0;  owrite = 0;
  end
  (* name="cosimCtrlOSync" *)
  always begin
    `cosimUclkCycle;
    /* if ( ureset ) begin
      (* BA2NBA *)oready0 = 0;  (* BA2NBA *)oready00 = 0;  (* BA2NBA *)owrite0 = 0;  (* BA2NBA *)owrite = 0;
    end else */ if ( oact ) begin
      (* BA2NBA *)owrite = ~owrite;
      (* BA2NBA *)oready0 = oready;			// to avoid zemi3 inserting oready_0
      if ( !dtskip )
      cosimCtrlOSync(oready ^ oready00); // streaming, min 0 cycle, rx is ready except full
      (* BA2NBA *)oready00 = oready0;
      (* BA2NBA *)owrite0 = ~owrite0;
    end
  end

  assign busyo = (oready ^ oready0) || owrite != owrite0 || busy;


  /**********************************************
   *            main control                    *
   **********************************************/
  localparam INIT = 0;
  localparam HSTX = 7;
  localparam HSRXPO = 5;
  localparam HSRXnPO = 6;
  localparam SWRX = 2;
  localparam HWTX = 4;
  localparam HSTXpre = 3;
  localparam HWTXpre = 1;

  // TODO: should it be 64 or DTIMERES?
  reg [63:0] dtsw, dtsw0;
  reg [31:0]  dtcount;
  reg [2:0] ss;
 
  wire dtcount_rst = (dtcount == dtcount_max)?1'b1:1'b0; 
  wire rxrdy = synci;
  wire rxpi = (imask>>1) != 0 || ((ss != INIT) &&  dtsim == 0);
  wire txrdy = !busyo;
  wire txpo = (oready>>1) != (oready0>>1);
  // Mask out passive po xtor to detect if any active po occurs
  wire struct_po = ((oready&PPO_BIT_MASK)>>1) != ((oready0&PPO_BIT_MASK)>>1);
  wire nexthw = dtemu <= dtsw;
  wire nextsw = dtsw <= dtemu;
  wire nexths = dtemu == dtsw;

  // If there are struct POs sent to SW or next event belogs to SW, check the
  // VC of passive POs.
  assign check_passive_po = struct_po | nextsw;

  reg  dt, error, rxpi_HSRXnPO_SWRX;
  reg [4:0] line;

  initial begin
      ss = INIT;  oact = 0;  igo = 0;  dt = 0;  accdtsw = 0;  line = 0; advt0 = {DTIMERES{1'b1}}; rxpi_HSRXnPO_SWRX = 0;
  end
  always begin
    `cosimUclkCycle;
    /* if ( ureset ) begin
      (* BA2NBA *)ss = INIT;  (* BA2NBA *)oact = 0;  (* BA2NBA *)igo = 0;  (* BA2NBA *)dt = 0;  (* BA2NBA *)accdtsw = 0;  (* BA2NBA *)line = 0;
    end else */ begin
      (* BA2NBA *)oact = 0;        // single cycle pulse
      case ( ss )
        INIT:
          begin
            if (init_finished) begin
              (* BA2NBA *)oact = 1;
              (* BA2NBA *)igo = 0;
              (* BA2NBA *)ss = HSTX;
            end else begin
              (* BA2NBA *)line = 20;
            end
          end
        HSTXpre:
          if ( txrdy && (!dt | cen) ) begin
            // if ( dt ) TS += dthw
            (* BA2NBA *)oact = 1;
            (* BA2NBA *)dt = 0;  (* BA2NBA *)accdtsw = 0;
            (* BA2NBA *)ss = HSTX;  (* BA2NBA *)line = 1;
          end else (* BA2NBA *)line = 2;
        HSTX:
          begin
            // TX PO,dthw
            if ( txpo ) begin
              (* BA2NBA *)ss = HSRXPO;  (* BA2NBA *)line = 3;
            end else begin
              (* BA2NBA *)ss = HSRXnPO;  (* BA2NBA *)line = 4;
            end // else: !if( txpo )
            (* BA2NBA *)igo = 1;
          end
        HSRXPO:
          if ( rxrdy ) begin
            // propagate PI,dtsw
            if ( rxpi ) begin
              (* BA2NBA *)igo = 0;
              if ( txrdy ) begin
                (* BA2NBA *)oact = 1;
                (* BA2NBA *)ss = HSTX;  (* BA2NBA *)line = 5;
              end else begin
                (* BA2NBA *)ss = HSTXpre;  (* BA2NBA *)line = 6;
              end
            end else begin
              (* BA2NBA *)ss = SWRX;  (* BA2NBA *)line = 7;
            end
          end
        HSRXnPO, SWRX:
          if ( rxrdy ) begin
            // propagate PI,dtsw
            if ( rxpi ) begin
              (* BA2NBA *)rxpi_HSRXnPO_SWRX = 1;
              (* BA2NBA *)igo = 0;
              if ( txrdy && cen ) begin
                (* BA2NBA *)oact = 1;  (* BA2NBA *)accdtsw = 0;
                (* BA2NBA *)rxpi_HSRXnPO_SWRX = 0;
                (* BA2NBA *)ss = HWTX;  (* BA2NBA *)line = 8;
              end else begin
                (* BA2NBA *)dt = 1;
                (* BA2NBA *)ss = HWTXpre;  (* BA2NBA *)line = 9;
              end
            end else begin
              if ( nexthw ) begin
                (* BA2NBA *)igo = 0;
                if ( txrdy && cen ) begin
                  // TS += dthw
                  (* BA2NBA *)oact = 1;
                  (* BA2NBA *)ss = nextsw ? HSTX : HWTX;  (* BA2NBA *)line = 10;
                  (* BA2NBA *)accdtsw = 0;
                end else begin
                  (* BA2NBA *)dt = 1;
                  (* BA2NBA *)ss = nextsw ? HSTXpre : HWTXpre;  (* BA2NBA *)line = 11;
                end
              end else begin // if ( nexthw )
                // dthw -= dtsw
                (* BA2NBA *)accdtsw = accdtsw + dtsw;
                (* BA2NBA *)igo = 1;
                (* BA2NBA *)ss = SWRX;  (* BA2NBA *)line = 12;
              end
            end
          end else (* BA2NBA *)line = 13;
        HWTXpre:
          if ( txrdy && (!dt | (cen | swreq))) begin
            // if ( dt ) TS += dthw
            (* BA2NBA *)rxpi_HSRXnPO_SWRX = 0;
            (* BA2NBA *)oact = 1;
            (* BA2NBA *)dt = 0;  (* BA2NBA *)accdtsw = 0;
            (* BA2NBA *)ss = HWTX;  (* BA2NBA *)line = 14;
          end else (* BA2NBA *)line = 15;
        HWTX:
          begin
            // TX PO,dthw
            if ( txpo ) begin
              (* BA2NBA *)igo = 1;
              (* BA2NBA *)ss = SWRX;  (* BA2NBA *)line = 16;
            end else begin
              if ( nexthw ) begin
                (* BA2NBA *)igo = 0;
                if ( txrdy && cen ) begin
                  // TS += dthw
                  (* BA2NBA *)oact = 1;
                  (* BA2NBA *)ss = nextsw ? HSTX : HWTX;  (* BA2NBA *)line = 17;
                  (* BA2NBA *)accdtsw = 0;
                end else begin
                  (* BA2NBA *)dt = 1;
                  (* BA2NBA *)ss = nextsw ? HSTXpre : HWTXpre;  (* BA2NBA *)line = 18;
		  (* BA2NBA *)accdtsw = 0;
                end
              end else begin // if ( nexthw )
                // dthw -= dtsw
                (* BA2NBA *)accdtsw = accdtsw + dtsw;
                (* BA2NBA *)igo = 1;
                (* BA2NBA *)ss = SWRX;  (* BA2NBA *)line = 19;
              end // else: !if( nexthw )
            end
          end
      endcase // case ( ss )
    end // else: !if( ureset )
  end

  always begin
    `cosimUclkCycle;
    (* BA2NBA *)advt0 = advt;
  end
  reg piprop_now;
  assign piprop = piprop_now | cen & ((rxrdy&rxpi) | rxpi_HSRXnPO_SWRX); 

  always @( * ) 
    if ( ureset ) begin
      cclkrdy = 0;  advt = {DTIMERES{1'b1}}; dtskip = 0; piprop_now = 0;
    end else begin
      advt = advt0;
      cclkrdy = 0;  /*advt = {DTIMERES{1'b1}};*/  dtskip = 0; piprop_now = 0;
      if ( cclkenR ) advt = {DTIMERES{1'b1}};
      case ( ss )
        INIT:
          begin
          end
        HSTXpre:
          if ( txrdy ) begin
            // if ( dt ) TS += dthw
            cclkrdy = dt;
          end
        HSTX:
          begin
          end
        HSRXPO:
          begin
            piprop_now = rxrdy & rxpi;
          end
        HSRXnPO, SWRX:
          if ( rxrdy ) begin
            if ( rxpi ) begin
	      cclkrdy = txrdy;  advt = (0 != accdtsim)? accdtsim + accdtsw : accdtsw; 
            end else begin
              if(0 != accdtsim || accdtsim > dtsim )begin
                advt = accdtsim+accdtsw;
              end
              if ( nexthw ) begin
                if ( txrdy ) begin
                  // TS += dthw
                  cclkrdy = 1;
                end else begin
                end
              end else begin
              end
            end
          end
        HWTXpre:
          if ( txrdy ) begin
            // if ( dt ) TS += dthw
            cclkrdy = dt;
          end
        HWTX:
          begin
            if ( txpo ) begin
            end else begin
              if ( nexthw ) begin
                if ( txrdy ) begin
                  // TS += dthw
                   cclkrdy = 1;	// 1204b insert dead cycle so cen==0 // rollback
                end else begin
                end
                if ( !dtcount_rst && accdtemu + dtemu < (1<<DTRES1) && !nextsw ) dtskip = 1;
              end else begin
              end // else: !if( nexthw )
            end
          end
      endcase // case ( ss )
    end

  initial begin  dtcount = 0;  accdtemu = 0;  end
  always begin
    `cosimUclkCycle;
    if ( oact ) begin
      if ( dtskip ) begin
        (* BA2NBA *)dtcount = dtcount + 1;
        (* BA2NBA *)accdtemu = accdtemu + dtemu;
      end else begin
        (* BA2NBA *)dtcount = 0;
        (* BA2NBA *)accdtemu = 0;
      end
    end
  end // always begin

  // When advt is smaller than dthw, that means tolerance take effect
  // We should prevent dtsw from being subtracted by dtemu.
  wire tolerance_effect = cen & (advt < dthw);

  initial dtsw0 = 0;
  always begin
    `cosimUclkCycle;
    /* if ( ureset ) begin
      (* BA2NBA *)dtsw = 0;
    end else */ /*begin
      if ( iwrite != iwrite0 ) (* BA2NBA *)dtsw0 = dtsim;
      else if ( cen && dtsw > dtemu ) (* BA2NBA *)dtsw0 = dtsw - dtemu;
    end */
    if ( cen && dtsw > dtemu && !tolerance_effect) (* BA2NBA *)dtsw0 = dtsw - dtemu;
    else if (synci) (* BA2NBA *)dtsw0 = dtsw;
  end

  assign dtsw = synci ? dtsim : dtsw0;

  
  /**********************************************
   *		      Monitor                   *
   **********************************************/

  reg cclkrdyR, synciR, busyoR, rxrdyR, rxpiR, txrdyR, txpoR, nexthwR, nextswR, nexthsR,pipropR;
  reg [NCOSIM+NPCOSIM-1:0] ireadyR, oreadyR, busyR;
  reg [31:0] 	   dtsimR, dtemuR, advtR;
  reg 		   dtskipR, tolerance_effectR, struct_poR, check_passive_poR;
  reg [31:0] 	   dtswR,accdtswR;

  always begin
    `cosimUclkCycle;
    (* BA2NBA *){cclkenR,cclkrdyR,synciR,busyoR,rxrdyR,rxpiR,txrdyR,txpoR,nexthwR,nextswR,nexthsR,dtskipR,tolerance_effectR,struct_poR,check_passive_poR,pipropR}
      = {cen,cclkrdy,synci,busyo,rxrdy,rxpi,txrdy,txpo,nexthw,nextsw,nexths,dtskip,tolerance_effect,struct_po,check_passive_po,piprop};
    (* BA2NBA *)ireadyR = iready;  (* BA2NBA *)oreadyR = oready;  (* BA2NBA *)busyR = busy;
    (* BA2NBA *)dtsimR = dtsim;  (* BA2NBA *)dtemuR = dtemu;  (* BA2NBA *)advtR = advt;
    (* BA2NBA *) dtswR = dtsw;  (* BA2NBA *)accdtswR = accdtsw;
  end

  // For cosimConfMonitor
  assign status[31:0] = {6'b0,struct_poR,check_passive_poR,
                  cclkenR,cclkrdyR,synciR,busyoR,rxrdyR,rxpiR,txrdyR,txpoR,
                  tolerance_effectR,nexthwR,nextswR,nexthsR,dtskipR,igo,oact,dt,line,ss};
  assign status[63:32] = ireadyR;
  assign status[95:64] = oreadyR;
  assign status[127:96] = busyR;
  assign status[191:128] = {accdtswR,dtsimR};
  assign status[7*32-1 -: 32] = advtR;
  assign status[8*32-1 -: 32] = dtemuR;
  assign status[9*32-1 -: 32] = dtswR;
  assign status[10*32-1 -: 32] ={ 31'b0,pipropR};
/*
  export "DPI-C" function cosimCtrlMonitor;
  function cosimCtrlMonitor( output bit [9*32-1:0] status );
    begin
      (* BA2NBA *)status[31:0] = {struct_poR,check_passive_poR,cclkenR,cclkrdyR,synciR,busyoR,rxrdyR,rxpiR,txrdyR,txpoR,
                      tolerance_effectR,nexthwR,nextswR,nexthsR,dtskipR,igo,oact,dt,line,ss};
      (* BA2NBA *)status[63:32] = ireadyR;
      (* BA2NBA *)status[95:64] = oreadyR;
      (* BA2NBA *)status[127:96] = busyR;
      (* BA2NBA *)status[191:128] = {dtemuR,dtsimR};
      (* BA2NBA *)status[7*32-1 -: 32] = advtR;
      (* BA2NBA *)status[8*32-1 -: 32] = dthwR;
      (* BA2NBA *)status[9*32-1 -: 32] = dtswR;
    end
  endfunction // cosimCtrlMonitor
*/
endmodule // cosimCtrl

