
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
 *                      2017/09/01 move ureset block to initial block
 *                      2017/09/13 use blocking assignment to avoid zemi3 inserting 1 uclock delay
 *              2017/09/19 oready0 update after call cosimCtrlOSync
 *                         update ss before change accdtsw to avoid potential racing at next*
 *              2017/11/17 advance HW timestamp by accdtsw from SWRX->HWTX
 *              2017/11/21 use real HW clock control
 *              2017/11/30 dt tx/rx should not be treated as PO/PI
 *                         isync with no PI but dtsw==0 will flush HW time
 *              2017/12/01 workaround zemi3 inserting oready_0
 *              2017/12/04 fix dtsim timing.
 *                         force HWTXpre between HWTX burst to wait for OSync zemi3 state machine
 *              2017/12/07 fix HW time advancing value in HWTXpre state
 *              2017/12/26 1. Protect dtemu by the condition: accdtsw != DTIMERES'hff
 *                         2. Fix the tracking error for simulation delta (dtsw0)
 *              2018/04/03 add accdtemu, dtskip outputs for cosimTime to postpone dtemu TX
 *              2018/04/03 skip osync when nopo
 *              2018/04/18 fix advt latch race or glitch
 *              2018/07/10 Send accdtemu to SW when nextsw and nexthw are asserted
 *              2018/09/10 Create the signal tolerance_effect to detect tolerance mode
 *              and use it to prevent the incorrect dtemu being subtracted from
 *              incoming dtsw.          
 *              2018/09/20 Support passive procedure PO: the passive PO is sent only
 *              when a) struct PO is also sent b) the next event belongs to SW. The
 *              xtor ID of cosimPassivePO should be the largest number for simplicity.
 *              2018/09/29 Support halt/resume for driver clock synchronization issue between
 *                         zemi3 and cosimCtrl XTOR; add port "tfpo" to support regen for
 *                         back2back DPI calls.
 *              2018/12/27 Alternative Execution integrated with Halt
 *              2019/03/05 Removed regen from if(no_event_hs) to fix the on-site hang
 *              2019/04/21 Skip INIT state for tfpo to regen oact because oact_r is set to 1'b1
 *                         unconditionally at INIT state and oact is also 1 if there is no halt
 *              2019/06/05 Sampling dthw and dtsw by cclkrdy. If
 *                         cclkrdy==1 but cen==0, such sample can reflect actual
 *                         delta time moved by HW faithfully.
 *              2020/04/16 New PO propagation with hwdelta: if the non-zero dtemu/accdtemu and
 *                         a PO are sent to SW in the same transaction, VCS scheduler will move
 *                         timestamp by dtemu first then propagate PO at the
 *                         beginning of new timestamp. 
 *                         Modify HW state machine to support new PO
 *                         propagation.
 *              2020/06/19 Use PPO_BIT_MASK to mask out the corresponding bit
 *              of cosimPassivePO from oready to detect other active po and to
 *              fix the combinational loop introduced by cosimConf.
 *              2020/10/16 Refactor the RTL code of the sequential part and the combinational part for the HW state machine ss.
 ********************************************************/

`ifdef COSIM_SIM
 `define cosimUclkCycle @( posedge uclock )
`else
 `define cosimUclkCycle (* zemi3_pure_event *)
`endif

(* zebu_model, name="cosimCtrl", hwcosim_internal *)
module cosimCtrlTemplateAlt
  #( parameter NCOSIM = 1,  // Number of cosim xtors excluding cosimPassivePO
     parameter NPCOSIM = 1, // Number of cosimPassivePO xtors. Will be changed to 0 internally if there is no passive PO. 
     parameter PPO_BIT_POSITIONS = {(NCOSIM+NPCOSIM){1'b0}}, // The bit position of cosimPassivePO in oready based on its xtorId. E.g. if xtorId=6, PPO_BIT_POSITIONS should be 'b0100_0000
     parameter PPO_BIT_MASK = {(NCOSIM+NPCOSIM){1'b1}}, // The bit mask to mask out cosimPassivePO from oready. E.g. if xtorId=6, PPO_BIT_MASK should be 'b1011_1111
     parameter DTIMERES = 24,  // 16, 24, 32, 64
     parameter STATUSWORD = 10,     // 32-bit-word width of status
     parameter COSIMCTRL_TYPE_ALT = 0 )
  ( input [63:0]                dtsim,accdtsim,
    output [63:0]               dtemu,
    output reg [63:0]   accdtemu,
    output reg          dtskip,
    input [NCOSIM+NPCOSIM-1:0]          iready, // toggle
    output [NCOSIM+NPCOSIM-1:0]         isync,  // toggle
    output reg                  piprop,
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
    output [STATUSWORD*32-1:0] status, // For cosimConfMonitor
    input                       uclock, 
    input                       ureset, 
    output reg                  cclkrdy, 
    input                       cclken,
    input                       tfpo, // oflag1 toggle
    input                       decouple_tfpo,
    input                       decouple_tfpi,
    input                       zemi3_allUserXtorInternalEvent );

  // global internal event signal to be connected to a balckbox by zemi3
  wire zemi3_allUserXtorInternalEventNode;
  wire zemi3_haltEvent = zemi3_allUserXtorInternalEventNode;

  /**********************************************
   *                  time                      *
   **********************************************/

  localparam DTRES1 = DTIMERES <= 32 ? 32 : 64;

  wire [DTIMERES-1:0]   dthw;

  reg [DTIMERES-1:0]    advt, advt0;
  wire [DTIMERES-1:0]   dtsw_dtimeres;
  wire                  cen;    // replace cclken
  reg                   cclkenR, synciR, rxpiR;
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
      iwrite = ~iwrite;
      imask = sync;
      isync1 = isync1 ^ sync;
    end
  endfunction

  initial begin
      isync0 = 0;  iwrite0 = 0;
  end
  always begin
    `cosimUclkCycle;
    if (synci) begin
      isync0 = isync1;
      iwrite0 = ~iwrite0; 
    end
  end
  assign cosimctrl_type = COSIMCTRL_TYPE_ALT;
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
    if ( oact ) begin
      owrite = ~owrite;
      oready0 = oready;                 // to avoid zemi3 inserting oready_0
      if ( !dtskip )
      cosimCtrlOSync(oready ^ oready00); // streaming, min 0 cycle, rx is ready except full
      oready00 = oready0;
      owrite0 = ~owrite0;
    end
  end

  assign busyo = (oready ^ oready0) || owrite != owrite0 || busy;


  /**********************************************
   *            main control                    *
   **********************************************/

  // TODO: should it be 64 or DTIMERES?
  reg [63:0] dtsw, dtsw0, dtswPrev;
  reg [31:0]  dtcount;
  reg [DTIMERES-1:0]    dthwPrev;
 
  wire dtcount_rst = (dtcount == dtcount_max)?1'b1:1'b0;
  wire rxrdy = synci;
  wire rxpi = (imask>>1) != 0;
  wire txrdy = !busyo;
  wire txpo = (oready>>1) != (oready0>>1);
  // Mask out passive po xtor to detect if any active po occurs
  wire struct_po = ((oready&PPO_BIT_MASK)>>1) != ((oready0&PPO_BIT_MASK)>>1);
  // Alternative fix: the following conditions are all evaluated at XTX states
  wire nexthw = dtemu <= dtswPrev;
  wire nextsw = dtswPrev <= dtemu;
  wire nexths = dtemu == dtswPrev;
  
  // Boundary condition: no more event on both SW and HW side
  wire no_event_hs_ori =  advt == {DTIMERES{1'b1}} && dthw == {DTIMERES{1'b1}};
  wire no_event_hs = disable_ccc? no_event_hs_ori:!txpo&no_event_hs_ori;
  assign dtemu = dthwPrev;
  assign dtsw_dtimeres = dtsw < {DTIMERES{1'b1}} || dtsw == {64{1'b1}} ? dtsw : {DTIMERES{1'b1}} - 1;

  // If there are struct POs sent to SW or next event belogs to SW, check the
  // VC of passive POs.
  assign check_passive_po = struct_po | nextsw;

  //reg  dt, error;
  reg  dt, error, isHSTX, rxpi_HSRXnPO_SWRX, sch_accdtsim, sch0;
  reg [4:0] line;
  reg [2:0] ss, ss_r;

  reg  oact_r;
  wire real_halt;
  reg  init_done;

  // to resume oact 1 uclock cycle after it's halted by any zemi3 internal event
  wire resume;

  // to regenerate oact 1 uclock cycle when clkrdy is disabled but need send PO for back2back TF calls
  // a new event is introduced for the loop: while (!oact) begin (* zemi3_simxl_nohalt_event *) end
  // it is similar to zemi3_blocking_event but not added to zemi3 internal event list
  wire regen;
  reg  regen_off;

  localparam INIT = 0;
  //localparam HSTX = 7;
  localparam HSRXPO = 5;
  localparam HSRXnPO = 6;
  localparam SWRX = 2;
  localparam RXpre = 3;
  localparam XTXpre = 1;
  localparam XTX = 4;
  //localparam HWTX = 4;
  //localparam HSTXpre = 3;
  //localparam HWTXpre = 1;

  wire txrdy_nccc1 = disable_ccc & txrdy & (cen | regen);
  wire txrdy_nccc2 = disable_ccc & txrdy & (!dt | (cen | regen | swreq));
  wire txrdy_ccc = !disable_ccc & txrdy ;

  initial begin
      ss = INIT;  oact_r = 0;  igo = 0;  dt = 0; line = 0;
      dtswPrev = 0; dthwPrev = 0; isHSTX = 0; rxpi_HSRXnPO_SWRX = 0; regen_off = 0; init_done = 1'b0;
      sch0 = 0; 
  end
  always begin
    `cosimUclkCycle;
    begin
      oact_r = 0;        // single cycle pulse
      regen_off = disable_ccc? 1'b0:regen;
      case ( ss )
        INIT:
          begin
            if (init_finished) begin
              oact_r = 1;
              igo = 0;
              ss = XTX;
              isHSTX = 1;
              init_done = 1'b1;
            end else begin
              line = 18;
            end
          end
        HSRXPO:
          if ( rxrdy ) begin
            // propagate PI,dtsw
            if ( rxpi ) begin
              igo = 0;
              isHSTX = 1;
              if ( txrdy ) begin
                oact_r = 1;
                ss = XTX;  line = 1;
                regen_off = regen;
              end else begin
                ss = XTXpre;  line = 2;
              end
            end else begin
              ss = SWRX;  line = 3;
            end
          end
        RXpre:
          if (cen) begin
            dt = 0; sch0 = 1; ss = SWRX; line = 16;
          end
        HSRXnPO, SWRX:
          if ( rxrdy ) begin
            // propagate PI,dtsw
            if ( rxpi ) begin
              rxpi_HSRXnPO_SWRX = 1;
              if (0 != accdtsim) begin // For SW co-emu only: schedule accdtsim
                if (cen) begin
                  sch0 = 1; line = 19;
                end
                else begin
                  dt = 1; ss = RXpre; line = 20;
                end
              end
              else begin
                igo = 0;
                if (txrdy_ccc ||txrdy_nccc1 ) begin
                  oact_r = 1;
                  isHSTX = disable_ccc?no_event_hs:isHSTX; // boundary condtion to end emulaiton
                  ss = XTX; line = 21;
                  regen_off = regen;
                end
                else begin
                  dt = disable_ccc? 1 : dt;
                  ss = XTXpre; line = 22;
                end
              end
            end
            else begin // else: !rxpi 
              igo = 0;
              if (txrdy_ccc && cen || txrdy_nccc1) begin
                oact_r = 1;
                isHSTX = no_event_hs; // boundary condition to end emulation
                ss = XTX; line = 4;
                regen_off = regen;
              end
              else begin
                dt = 1;
                ss = XTXpre; line = 5;
              end
            end 
          end 
          else if (sch0) begin // For SW co-emu only: schedule 0 for PI prop.
            igo = 0;
            sch0 = 0;
            if (txrdy_ccc || txrdy_nccc1) begin
              oact_r = 1;
              isHSTX = no_event_hs; // boundary condition to end emulation
              ss = XTX; line = 23;
              regen_off = regen;
            end
            else begin
              dt = disable_ccc?1:dt;
              ss = XTXpre; line = 24;
            end
          end
          else line = 6;
        XTXpre: begin
          if (no_event_hs) begin
            // Boundary condition: no more event on both SW and HW side
            // Change to HSTX to send dtemu=24'hffffff even if clock is
            // disabled.
            // swreg = 1: SVA/HWN/Dynamic Trigger detected in SW runtime
            oact_r = 1;
            dt = 0;
            isHSTX = 1;
            ss = XTX; line = 7;
          end
          else if ( txrdy_ccc && (!dt | (cen | swreq)) ||  txrdy_nccc2 ) begin
            oact_r = 1;
            dt = 0;
            ss = XTX; line = 8;
            regen_off = regen;
          end else line = 9;
        end
        XTX: begin
          if ( !real_halt ) begin
            if (isHSTX || (!rxpi_HSRXnPO_SWRX & nextsw)) begin
              // HSTX
              if ((dthwPrev | accdtemu) != 0 && txpo) begin
                  // It means PO and hwdelta were sent together, change to HSRXnPO
                  // So that if this Timed-PO doesn't triger a PI, the 
                  // ss can change to HSTX when dtemu==dtswPrev
                  ss = HSRXnPO; line = 17;
              end
              else begin
                // TX PO,dthw
                if ( txpo ) begin
                  ss = HSRXPO;  line = 10;
                end else begin
                  ss = HSRXnPO;  line = 11;
                end // else: !if( txpo )
              end
              igo = 1;
              isHSTX = 0;
            end else begin
              // HWTX
              // TX PO,dthw
              rxpi_HSRXnPO_SWRX = 0;
              if ( txpo ) begin
                igo = 1;
                ss = SWRX;  line = 12;
              end else begin
                if ( nexthw ) begin
                  igo = 0;
                  if ( txrdy_ccc && cen || txrdy_nccc1) begin
                    oact_r = 1;
                    ss = XTX;  line = 13;
                    regen_off = regen;
                  end else begin
                    dt = 1;
                    ss = XTXpre;  line = 14;
                  end
                end else begin // if ( nexthw )
                  igo = 1;
                  ss = SWRX;  line = 15;
                end // else: !if( nexthw )
              end
            end 
          end
        end
      endcase // case ( ss )
    end // else: !if( ureset )
  end

  reg [2:0] oss, oss_r;
  reg       cosim_cclkrdy;
  wire      latch_FF;
  wire      halt_monitor;

  assign halt_monitor = zemi3_haltEvent & oact_r;

  localparam OSYNC_INIT = 0;
  localparam OSYNC_HALT = 1;
  localparam OSYNC_RESUME = 2;
  localparam OSYNC_REGEN_PRE = 3;
  localparam OSYNC_REGEN = 4;

  initial begin
    ss_r  = 0;
    oss_r = 0;
  end

  always begin
    `cosimUclkCycle;
    ss_r  = ss;
    oss_r = oss;
  end

  assign real_halt = (oss == OSYNC_HALT);
  assign resume    = (oss == OSYNC_RESUME);
  assign regen     = (oss == OSYNC_REGEN);

  // oact_r is original oact which is synchrous to clock edge
  assign oact = (oact_r & (~real_halt)) | resume;

  // regen need stop clock which means HW need wait cosimXTOR to finish the sequential OSYNC action
  // (cen is 0, oact is already consumed by previous TF PO, need regen oact for b2b successive TF POs)
  assign cclkrdy = disable_ccc ?cosim_cclkrdy & (~regen):cosim_cclkrdy;

  always @(*) begin
    oss = oss_r;

    case(oss_r)
      OSYNC_INIT:
        if (halt_monitor) begin
          oss = OSYNC_HALT;
        end
        else if (init_done && tfpo && (!oact_r)) begin
          if (zemi3_haltEvent) begin
            oss = OSYNC_REGEN_PRE;
          end
          else begin
            oss = OSYNC_REGEN;
          end
        end
      OSYNC_HALT:
        if (!zemi3_haltEvent) begin
          oss = OSYNC_RESUME;  // retain only 1 uclock cycle
        end
      OSYNC_RESUME:
        if (halt_monitor) begin
          oss = OSYNC_HALT;
        end
        else if (tfpo && (!oact_r)) begin
          if (zemi3_haltEvent) begin
            oss = OSYNC_REGEN_PRE;
          end
          else begin
            oss = OSYNC_REGEN;
          end
        end
        else begin
          oss = OSYNC_INIT;
        end
      OSYNC_REGEN_PRE:  // clock is stopped
        if (!zemi3_haltEvent) begin
          oss = OSYNC_REGEN;
        end
      OSYNC_REGEN:  // clock is stopped
        if (regen_off) begin
          if (halt_monitor) begin
            oss = OSYNC_HALT;
          end
          else begin
            oss = OSYNC_INIT;
          end
        end
    endcase
  end

  always begin
    `cosimUclkCycle;
    advt0 = advt;
  end
  
  always begin
    `cosimUclkCycle;
    if (/*cen*/cosim_cclkrdy) begin
      dtswPrev = dtsw;
    end
  end

  assign latch_FF = disable_ccc ? no_event_hs : ((ss == XTXpre) && no_event_hs) ? 1 : 0;
//  assign latch_FF = ((ss == XTXpre) && no_event_hs) ? 1 : 0;

  always begin
    `cosimUclkCycle;
    if (cen || latch_FF/*cosim_cclkrdy || no_event_hs*/) begin
      dthwPrev = dthw;
    end
    else if (!real_halt) begin
      dthwPrev = 0;
    end
  end

  always @( * ) 
    if ( ureset ) begin
      cosim_cclkrdy = 0;  advt = dtsw_dtimeres; dtskip = 0;
      sch_accdtsim = 0; piprop = 0;
    end else begin
      advt = advt0;
      cosim_cclkrdy = 0; dtskip = 0;
      sch_accdtsim = 0; piprop = 0;
      // If PI is received, advt also needs to be updated under cclken being disabled
      if ( cclkenR || !disable_ccc&&(synciR && rxpiR) ) advt = dtsw_dtimeres;
      case ( ss )
        INIT:
          begin
          end
        HSRXPO:
          begin
            if (rxrdy && rxpi) begin
              piprop=1;
            end
          end
        RXpre:
          begin
            cosim_cclkrdy = dt;
          end
        HSRXnPO, SWRX:
          if ( rxrdy ) begin
            if ( rxpi ) begin
              if (0 != accdtsim) begin // For SW co-emu only: schedule accdtsim
                cosim_cclkrdy = 1; advt = accdtsim; piprop = 0; sch_accdtsim = 1;
              end
              else begin
                if(disable_ccc) begin
                  cosim_cclkrdy = txrdy; 
                  advt = 0; 
                end
                piprop = 1;
              end
            end else begin
              advt = dtsw_dtimeres;
              cosim_cclkrdy = txrdy;
            end
          end
          else if (sch0) begin // For SW co-emu only: schedule 0 for PI prop.
              if(disable_ccc) begin
                cosim_cclkrdy = txrdy; 
                advt = 0; 
              end
            piprop = 1;
          end
        XTXpre:
          if ( txrdy ) begin
            cosim_cclkrdy = dt;
          end
        XTX:
          if ( !real_halt ) begin
            if ( txpo ) begin
            end else if ( isHSTX || (!rxpi_HSRXnPO_SWRX & nextsw) ) begin // HSTX
            end else begin
              if ( nexthw ) begin
                if ( txrdy ) begin
                  cosim_cclkrdy = 1;    // 1204b insert dead cycle so cen==0 // rollback
                end else begin
                end
                if ( dtemu != 0 && !dtcount_rst && accdtemu + dtemu < (1<<DTRES1) && !nextsw ) dtskip = 1;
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
        dtcount = dtcount + 1;
        accdtemu = accdtemu + dtemu;
      end else begin
        dtcount = 0;
        accdtemu = 0;
      end
    end
  end // always begin

  // When advt is smaller than dthw, that means tolerance take effect
  // We should prevent dtsw from being subtracted by dtemu.
  wire tolerance_effect = cen & (advt < dthw);

  initial dtsw0 = 0;
  always begin
    `cosimUclkCycle;
    if ( cen && dtsw > dthw && !tolerance_effect && !sch_accdtsim) dtsw0 = dtsw - dthw;
    else if (synci) dtsw0 = dtsw;
  end

  assign dtsw = synci ? dtsim : dtsw0;

  
  /**********************************************
   *                  Monitor                   *
   **********************************************/

  //reg cclkrdyR, synciR, busyoR, rxrdyR, rxpiR, txrdyR, txpoR, nexthwR, nextswR, nexthsR;
  reg cclkrdyR, busyoR, rxrdyR, txrdyR, txpoR, nexthwR, nextswR, nexthsR, no_event_hsR;
  reg zemi3_haltEventR, tfpoR,resumeR,regenR,real_haltR,sch_accdtsimR,sch0R,pipropR;
  reg [NCOSIM+NPCOSIM-1:0] ireadyR, oreadyR, busyR;
  reg [31:0]       dtsimR, dtemuR, advtR;
  reg              dtskipR, tolerance_effectR, struct_poR, check_passive_poR;
  reg [31:0]       dtswR, accdtsimR;
  always begin
    `cosimUclkCycle;
    {cclkenR,cclkrdyR,synciR,busyoR,rxrdyR,rxpiR,txrdyR,txpoR,nexthwR,nextswR,nexthsR,dtskipR,tolerance_effectR,
     struct_poR,check_passive_poR,no_event_hsR,zemi3_haltEventR,tfpoR,resumeR,regenR,real_haltR,sch_accdtsimR,sch0R,pipropR}
      = {cen,cclkrdy,synci,busyo,rxrdy,rxpi,txrdy,txpo,nexthw,nextsw,nexths,dtskip,tolerance_effect,
         struct_po,check_passive_po,no_event_hs,zemi3_haltEvent,tfpo,resume,regen,real_halt,sch_accdtsim,sch0,piprop};
    ireadyR = iready;  oreadyR = oready;  busyR = busy;
    dtsimR = dtsim;  dtemuR = dtemu;  advtR = advt;
    dtswR = dtsw; accdtsimR = accdtsim; 
  end

  // For cosimConfMonitor
  assign status[31:0] = {zemi3_haltEventR,tfpoR,resumeR,regenR,real_haltR,no_event_hsR,struct_poR,check_passive_poR,
                         cclkenR,cclkrdyR,synciR,busyoR,rxrdyR,rxpiR,txrdyR,txpoR,
                   tolerance_effectR,nexthwR,nextswR,nexthsR,dtskipR,igo,oact,dt,line,ss};
  assign status[63:32] = ireadyR;
  assign status[95:64] = oreadyR;
  assign status[127:96] = busyR;
  assign status[191:128] = {accdtsimR,dtsimR};
  assign status[7*32-1 -: 32] = advtR;
  assign status[8*32-1 -: 32] = dtemuR;
  assign status[9*32-1 -: 32] = dtswR;
  assign status[10*32-1 -: 32] = {29'h0,sch_accdtsimR,sch0R,pipropR};
/*
  export "DPI-C" function cosimCtrlMonitor;
  function cosimCtrlMonitor( output bit [9*32-1:0] status );
    begin
      status[31:0] = {zemi3_haltEventR,tfpoR,resumeR,regenR,real_haltR,no_event_hsR,struct_poR,check_passive_poR,
                      cclkenR,cclkrdyR,synciR,busyoR,rxrdyR,rxpiR,txrdyR,txpoR,
                      tolerance_effectR,nexthwR,nextswR,nexthsR,dtskipR,igo,oact,dt,line,ss};
      status[63:32] = ireadyR;
      status[95:64] = oreadyR;
      status[127:96] = busyR;
      status[191:128] = {dtemuR,dtsimR};
      status[7*32-1 -: 32] = advtR;
      status[8*32-1 -: 32] = dthwR;
      status[9*32-1 -: 32] = dtswR;
    end
  endfunction // cosimCtrlMonitor
*/
endmodule // cosimCtrl

