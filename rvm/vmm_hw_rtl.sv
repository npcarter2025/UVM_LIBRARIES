//
// -------------------------------------------------------------
//    Copyright 2004-2009 Synopsys, Inc.
//    All Rights Reserved Worldwide
//
//    Licensed under the Apache License, Version 2.0 (the
//    "License"); you may not use this file except in
//    compliance with the License.  You may obtain a copy of
//    the License at
//
//        http://www.apache.org/licenses/LICENSE-2.0
//
//    Unless required by applicable law or agreed to in
//    writing, software distributed under the License is
//    distributed on an "AS IS" BASIS, WITHOUT WARRANTIES OR
//    CONDITIONS OF ANY KIND, either express or implied.  See
//    the License for the specific language governing
//    permissions and limitations under the License.
// -------------------------------------------------------------
//


`ifndef VMM_HW_DATA_WIDTH
`define VMM_HW_DATA_WIDTH 1024
`endif

`ifdef VMM_HW_RTL__SV
`else
`define VMM_HW_RTL__SV


//
// Select the target architecture
//
`undef VMM_HW_ARCH

`ifdef VMM_HW_ARCH_CHIPIT
   // Throw a syntax error if more than one architecture was selected
   `ifdef VMM_HW_ARCH
      `VMM_HW_More_than_one_HW_platform_architecture_selected
   `endif
   `define VMM_HW_ARCH
`endif
`ifdef VMM_HW_ARCH_SCEMI
   // Throw a syntax error if more than one architecture was selected
   `ifdef VMM_HW_ARCH
      `VMM_HW_More_than_one_HW_platform_architecture_selected
   `endif
   `define VMM_HW_ARCH
`endif

`ifdef VMM_HW_ARCH_ZEBU
   // Throw a syntax error if more than one architecture was selected
   `ifdef VMM_HW_ARCH
      `VMM_HW_More_than_one_HW_platform_architecture_selected
   `endif
   `define VMM_HW_ARCH
`endif

`ifdef VMM_HW_ARCH_NULL
   // Throw a syntax error if more than one architecture was selected
   `ifdef VMM_HW_ARCH
      `VMM_HW_More_than_one_HW_platform_architecture_selected
   `endif
   `include "vmm.sv"
   `define VMM_HW_ARCH
`endif


// Throw a syntax error if no architecture was selected
`ifdef VMM_HW_ARCH
`else
   `VMM_HW_No_HW_platform_architecture_selected
`endif


// Include the DUT if mapping to hardware platform (ie. synthesis)
// or using the NULL architecture
`ifdef VMM_HW_SYNTHESIS_ON
   `define VMM_HW_INCL_DUT
`endif
`ifdef VMM_HW_ARCH_NULL
   `define VMM_HW_INCL_DUT
`endif


//
//------------------------------------------------------------------
//


`ifdef VMM_HW_SYNTHESIS_ON
`else
interface vmm_hw_in_if_itf(input  logic                          rx_rdy,
                           output logic                          tx_rdy,
                           output logic [`VMM_HW_DATA_WIDTH-1:0] msg,
                           input  logic                          uclk,
                           input  logic                          urst,
                           input  int                            width,
                           input  bit [1024*8-1:0]               path);

`ifdef VMM_HW_ARCH_NULL

`ifdef NO_STRING_CAST
   string inst = path;
`else
   string inst = string'(path);
`endif

   vmm_log log = new("vmm_hw_in_if", inst);
   bit in_use = 0;

   clocking ck @(posedge uclk);
      input rx_rdy;
   endclocking
`endif

endinterface
`endif


`ifndef VMM_SVDOC
module vmm_hw_in_if(rx_rdy, tx_rdy, msg, uclk, urst);

   parameter width = 1;

   input              rx_rdy;
   output             tx_rdy;
   output [width-1:0] msg;
   input              uclk;
   input              urst;

`ifdef VMM_HW_SYNTHESIS_ON

   `ifdef VMM_HW_ARCH_CHIPIT
`protected
JJa2.]:[HF8P@aHK0HQfSP8d9a&I26T-LU0#@<e\.DOR_I?,7@9=1):<c3YeV0@6
)c]U</6@EE\>WAb^Q2?T/R7R:VB\4fZdK&MT.A(8_:4ILLSK,cE^C99.b.8-\FTN
Oc?3D]2H94dUDfD5K4OC(CB#JMP7\@dPNU+2Jb^1g2SIC$
`endprotected
   `endif

   `ifdef VMM_HW_ARCH_SCEMI
      SceMiMessageInPort #(width) scemi(rx_rdy, tx_rdy, msg);
   `endif

   `ifdef VMM_HW_ARCH_ZEBU
`protected
R2#\IR25D(3+OHG(F<aP8&CO@cCg7X+8H,6&K)>B489?D#\4=Q(O)).]UCAVX&C1
XEOJ?K99L<A@_N4D0&3&]X:eXM7AE5Pb6JeI-N4EP#B\WSGT/BJT[D6T_f=V(OC3
\c<e6<U[MSKD(fGCf=N9]#:e4$
`endprotected
   `endif

`else

   reg [1024*8-1:0] path = `vmm_sformatf("%m");

   initial
   begin
      if (vmm_hw.max_data_width < width) begin
         vmm_hw.max_data_width = width;
      end
   end

   wire [`VMM_HW_DATA_WIDTH-1:0] msg_i;
   assign msg = msg_i;

   vmm_hw_in_if_itf vitf(rx_rdy, tx_rdy, msg_i, uclk, urst, width, path);

`endif

endmodule
`endif


//
//------------------------------------------------------------------
//  
`ifdef VMM_HW_SYNTHESIS_ON
`else
interface vmm_hw_out_if_itf(input  logic                          tx_rdy,
                            output logic                          rx_rdy,
                            input  logic [`VMM_HW_DATA_WIDTH-1:0] msg,
                            input  logic                          uclk,
                            input  logic                          urst,
                            input  int                            width,
                            input  bit [1024*8-1:0]               path);

`ifdef VMM_HW_ARCH_NULL

`ifdef NO_STRING_CAST
   string inst = path;
`else
   string inst = string'(path);
`endif

   vmm_log log = new("vmm_hw_out_if", inst);
   bit in_use = 0;

   clocking ck @(posedge uclk);
      input tx_rdy;
      input msg;
   endclocking
`endif


endinterface
`endif


`ifndef VMM_SVDOC
module vmm_hw_out_if(tx_rdy, rx_rdy, msg, uclk, urst);
   parameter width = 1;
   parameter pri = 10;

   input               tx_rdy;
   output              rx_rdy;
   input  [width-1:0]  msg;
   input               uclk;
   input               urst;


`ifdef VMM_HW_SYNTHESIS_ON

   `ifdef VMM_HW_ARCH_CHIPIT
`protected
AA2DK?V0QG)\^#21F:AJfe_GT/7-HES3/:-KI(0fK0GQ?.HG9[G2)).T/8@-6Z<d
O8.FPFYU2CH\#H-?E3J8S<1=02TC=\V4@V1.01FF8+LHD7bK]/N[K,R)gKbfTD1b
0(JGP9\c/LZY(TM)SQcCR9#@Z60V=D4\OgdHaQ):(I^HD$
`endprotected
   `endif

   `ifdef VMM_HW_ARCH_SCEMI
      SceMiMessageOutPort #(width, pri) scemi(tx_rdy, rx_rdy, msg);
   `endif

   `ifdef VMM_HW_ARCH_ZEBU
`protected
\H8W@Pe(C@Abb&2)c(9X8<e/NU7<D7=AMcLXag>-3c5&]d8d>3G#6)CS#]Ce=NVb
3;IRI&4g4MQ2^#HUVWZUON@B0?=XW[[bY\^K-<EMd#Q(\35?Z[I#?LD[D2KB:SS]
aL.39\PV5OTK+WOI.?.7?F@B5$
`endprotected
   `endif

`else

   reg [1024*8-1:0] path = `vmm_sformatf("%m");

   initial
   begin
      if (vmm_hw.max_data_width < width) begin
         vmm_hw.max_data_width = width;
      end
   end

   wire [`VMM_HW_DATA_WIDTH-1:0] msg_i = msg;

   vmm_hw_out_if_itf vitf(tx_rdy, rx_rdy, msg_i, uclk, urst, width, path);

`endif

endmodule
`endif



//
//------------------------------------------------------------------
//  
`ifdef VMM_HW_SYNTHESIS_ON
`else
interface vmm_hw_clock_control_itf(input  logic            uclk,
                                   input  logic            urst,
                                   input  logic            rdy_for_cclk,
                                   output logic            cclk_en,
                                   input  logic            rdy_for_cclk_neg,
                                   output logic            cclk_neg_en,
                                   input  bit [1024*8-1:0] path,
                                   input  int              clock_num);

`ifdef VMM_SVDOC
reg foo;
`endif

endinterface
`endif


`ifndef VMM_SVDOC
module vmm_hw_clock_control(uclk, urst,
                            rdy_for_cclk, cclk_en,
                            rdy_for_cclk_neg, cclk_neg_en);
   parameter clock_num = 1;
`ifdef VMM_HW_SYNTHESIS_ON
   output uclk;
   output urst;
`else
   output reg uclk;
   output reg urst;
`endif

   input  rdy_for_cclk;
   output cclk_en;
   input  rdy_for_cclk_neg;
   output cclk_neg_en;


`ifdef VMM_HW_SYNTHESIS_ON
   `ifdef VMM_HW_ARCH_CHIPIT
`protected
-:cULT,2R]2)J1K>=5Ed:TJ^3-D7JN9RA9.-V6S[W/R=O?]Ja]ZZ-)#eU,,BI(Yd
T8>-KNS)P),&=60>>-OG@CgMRCXZ>OPd5+MDM)J&LfdSd4DUZIe=T7=.U/NC>?8V
BLQ[0a;?:/>:Oe_CX.<eYAY@?1d9V.:LY\B>/(15>JFFNE@3G81g7E1aRQQ@2Z[0
fUadJWL_,#L[7)A8ZP2C:.>\fE1]/KRZT>R;;L@+0):01(ZY/@FWJ;<^U^UNZQBI
W0[@H/b9<0LYdfQ#cP5b2gHSWQQ5,N8(AX4JWdY(U33Q&._20#U(>@P;L.#IJ&YX
;WRLX17YTQPY,$
`endprotected
   `endif

   `ifdef VMM_HW_ARCH_SCEMI
      SceMiClockControl #(clock_num) scemi(uclk, urst,
                                           rdy_for_cclk, cclk_en,
                                           rdy_for_cclk_neg, cclk_neg_en);
   `endif

   `ifdef VMM_HW_ARCH_ZEBU
`protected
,N/H(1J)^^UUB]#A+PgW[]7.VTb^4/PV5,SZ<ESJ]@+c,gBK7^f?.)3;gDZ:=4OH
U)+W<J/->.]5B(P81-5Je?7,NeFJ69G&eZO-?SY#-:M>?OBB/<4AEOQM]1DG;);,
4+]f=R_U9JaPCb@\8[QQ&H:=T0LRF7f<f^7+_B.<]Kf^F_0&d8Ce#(PP#RKE_fa<
gSP<.^:HGeg-WU.fa&;\C26?KfUW\fN&Oc<JeE&\WJBbH\H#]8;&c1>=RGCGCNWH
&6AgO8-&cU&-/$
`endprotected
   `endif

`else

   reg [1024*8-1:0] path = `vmm_sformatf("%m");

`ifdef VMM_HW_ARCH_NULL
   // Make sure uclk and cclk are delta-cycle aligned
   always @(vmm_hw.uclk) uclk <= vmm_hw.uclk;
   always @(vmm_hw.urst) urst <= vmm_hw.urst;

   initial
   begin
      repeat (2) @ (posedge uclk);
      if (cclk_en === 1'bx || cclk_neg_en === 1'bx) begin
         $write("ERROR: clock controller %m is not associated with a clock source\n");
         $finish();
      end
   end
`endif

   vmm_hw_clock_control_itf vitf(uclk, urst,
                                 rdy_for_cclk, cclk_en,
                                 rdy_for_cclk_neg, cclk_neg_en,
                                 path, clock_num);

`endif

endmodule
`endif


//
//------------------------------------------------------------------
//  
`ifndef VMM_SVDOC
module vmm_hw();

reg [31:0] max_data_width = 0;

initial
begin
   max_data_width = 0;
   #10;
   if (max_data_width > `VMM_HW_DATA_WIDTH) begin
      $write("ERROR: `VMM_HW_DATA_WIDTH must be set to %0d or greater instead of %0d\n",
             max_data_width, `VMM_HW_DATA_WIDTH);
      $finish();
   end
end


`ifdef VMM_HW_ARCH_NULL
reg uclk;
reg urst;
reg crst;
time stamp;

int reset_cycles = 8;

initial
begin
   stamp    = 0;
   uclk     = 0;

   #1; // Make sure 'urst' is asserted before clock rises
   forever begin
      #1 uclk = 1;
      stamp = stamp + 1;
      #1 uclk = 0;
   end
end

initial
begin
   urst = 0;
   crst = 0;
   #1; // To avoid race condition with 'always @(vmm_hw.urst)'
   urst = 1;
   repeat (5) @ (posedge uclk);
   crst <= 1'b1;
   repeat (5) @ (posedge uclk);
   urst <= 0;
   repeat (reset_cycles * 2) @ (posedge uclk);
   crst <= 1'b0;
end

`endif

endmodule
`endif


//
//------------------------------------------------------------------
//  
`ifdef VMM_HW_SYNTHESIS_ON
`else
interface vmm_hw_clock_itf(input int   clock_num,
                           input  bit [1024*8-1:0] path,
                           input logic ck_en,
                           input logic ckn_en,
                           output int  no_pos,
                           output int  no_neg);
   string controller[$];
   logic  rdy_pos[$];
   logic  rdy_neg[$];

   function void why();
      if (controller.size() == 0) begin
         $write("Clock source %M does not have any associated controllers\n");
         return;
      end
      $write("State of controllers associated with %M:\n");
      $write("  Pos Neg :: Instance\n");
      foreach(controller[i]) begin
         $write("   %b   %b :: %s\n", rdy_pos[i], rdy_neg[i], controller[i]);
      end
   endfunction: why

endinterface
`endif


`ifndef VMM_SVDOC
module vmm_hw_clock(cclk, crst, crstn);
   parameter clock_num         = 1;

   parameter ratio_numerator   = 1;
   parameter ratio_denominator = 1;
   parameter duty_hi           = 0;
   parameter duty_lo           = 100;
   parameter phase             = 0;
   parameter reset_cycles      = 8;

   output cclk;
   output crst, crstn;

`ifdef VMM_HW_SYNTHESIS_ON
`else
   bit ck_en;
   bit ckn_en;
   int no_pos;
   int no_neg;
`endif

`ifdef VMM_HW_ARCH_NULL
   assign crst  = vmm_hw.crst;
   assign crstn = ~vmm_hw.crst;

   wor no_posw;   // For Openvera
   wor no_negw;   // For Openvera

   reg cclk = 0;

   // Controlled clocks must run while ccrst is asserted
   assign ck_en  = (vmm_hw.urst === 1'b0) && (cclk == 1'b0) &&
                   ((no_pos == 0 && no_posw === 1'bz) || crst);
   assign ckn_en = (vmm_hw.urst === 1'b0) && (cclk == 1'b1) &&
                   ((no_neg == 0 && no_negw === 1'bz) || crst);

   initial
   begin
      if (vmm_hw.reset_cycles < reset_cycles) begin
         vmm_hw.reset_cycles = reset_cycles;
      end

      if (ratio_numerator != ratio_denominator) begin
         $write("WARNING: Unsupported ratio for clock source %M: %0d/%0d (must be 1/1)\n",
                ratio_numerator, ratio_denominator);
      end
      if (duty_hi != 0 && duty_lo != 0) begin
         $write("WARNING: Unsupported duty cycle for clock source %M: %0d/%0d (must be 0/x or x/0)\n",
                duty_hi, duty_lo);
      end
      if (phase != 0) begin
         $write("WARNING: Unsupported phase for clock source %M: %0d (must be 0)\n",
                phase);
      end
   end

   always @ (posedge vmm_hw.uclk)
   begin
      if (vmm_hw.urst) cclk <= 1'b0;
      else begin
         if (ck_en)  cclk <= 1'b1;
         if (ckn_en) cclk <= 1'b0;
      end
   end

`endif


`ifdef VMM_HW_SYNTHESIS_ON

   `ifdef VMM_HW_ARCH_CHIPIT
`protected
[26eLD9\0)DU<Ob@41:aeF)FT7A\[RFe=ebWe6->OVVA+Qd+4=7&.)cA34+Rf,IT
6ME:G#K-Ab7R6S6BS9&S&^-\5-g1EAdd71X_\C[,K&5,/3[+Q^Wg7</VX5KVR]KX
#DAD4F?d@VRg2;1&g)R+8,?XAg5R[4\#__D^:]g:&eUJ_B8[OTEV?Z#5gE,C]@M3
)_R@IUeBC53>J>1--]<^7^PRZ@W5SF<+SR[]d.Pb(b2&?I<9^PW,^P1\9:4IX7)X
]W3Ng;3R=Sf:0<e91WG]YZV9\/6WOL2\<1+RL(Q/\f-&F$
`endprotected
   `endif

   `ifdef VMM_HW_ARCH_SCEMI
      SceMiClockPort #(clock_num,
                       ratio_numerator, ratio_denominator,
                       duty_hi, duty_lo, phase, reset_cycles) scemi(cclk, crst);
   `endif

   `ifdef VMM_HW_ARCH_ZEBU
`protected
8DBSd2@&8:7CA&MH6?:_ggA=+&JQQI>LQaJOULM098b=4=7K0R9Z4)W6aW.HPN.b
:?@P[Ad85@70+1>\==e6#9R:^28.a,ZaT?W#9B(OZJd0TE,I:/?-c9>E-H9M:D_J
@V;@Mc.3O)YCd4fP@dU>XHJLL@CAa+9>,A=]_g?)dFG)#?PTH7Zdg#>(6,(1XXHG
#b4O^<0Y)FN#DFF0(1.e0c#,LFeNRUe2c7MZd]//(eU)C$
`endprotected
   `endif

`else

   reg [1024*8-1:0] path = `vmm_sformatf("%m");
   vmm_hw_clock_itf vitf(clock_num, path, ck_en, ckn_en, no_pos, no_neg);

`endif

endmodule
`endif

`endif // VMM_HW_RTL__SV
// Checksum: 6C0286EB
