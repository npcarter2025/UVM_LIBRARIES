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


`ifndef VMM_HW__SV
`define VMM_HW__SV

`ifndef VMM_HW_DATA_WIDTH
`define VMM_HW_DATA_WIDTH 1024
`endif

`ifdef VMM_HW_SYNTHESIS_ON
`else
   `include "vmm.sv"
`endif

`include "vmm_hw_rtl.sv"  // DO NOT INLINE

`ifdef VMM_HW_SYNTHESIS_ON
`else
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

`ifndef VMM_HW_VERSION__SV
`define VMM_HW_VERSION__SV

class vmm_hw_version;
   extern function int major();
   extern function int minor();
   extern function int patch();

   extern function string vendor();
   extern function void display(string prefix = "");
   extern function string psdisplay(string prefix = "");
endclass: vmm_hw_version

function int vmm_hw_version::major();
   major = 2;
endfunction: major

function int vmm_hw_version::minor();
   minor = 2;
endfunction: minor

function int vmm_hw_version::patch();
   patch = 0;
endfunction: patch

function string vmm_hw_version::vendor();
   vendor = "Synopsys";
endfunction: vendor

function void vmm_hw_version::display(string prefix = "");
   $write("%s\n", this.psdisplay(prefix));
endfunction: display

function string vmm_hw_version::psdisplay(string prefix = "");
   $sformat(psdisplay, "%sVMM HAL Version %0d.%0d.%0d (%s)",
            prefix, this.major(), this.minor(), this.patch(), this.vendor());
endfunction: psdisplay
  
`endif // VMM_HW_VERSION__SV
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


`ifdef VMM_HW_XACTOR__SV
`else
`define VMM_HW_XACTOR__SV

typedef class vmm_hw_in_port;
typedef class vmm_hw_out_port;

virtual class vmm_hw_arch;
   vmm_log log = new("vmm_hw_arch", "base class");

   virtual function vmm_hw_in_port create_in_port(virtual vmm_hw_in_if_itf in_if,
                                                  string                   name = "");
      `vmm_fatal(this.log, "vmm_hw_arch::create_in_port() not overloaded");
      return null;
   endfunction: create_in_port

   virtual function vmm_hw_out_port create_out_port(virtual vmm_hw_out_if_itf out_if,
                                                    string                    name = "");
      `vmm_fatal(this.log, "vmm_hw_arch::create_out_port() not overloaded");
      return null;
   endfunction: create_out_port

   virtual function string connect_to(string hdl_path,
                                      string name);
      return hdl_path;
   endfunction: connect_to

   virtual function void clk_control(virtual vmm_hw_clock_itf clk,
                                     virtual vmm_hw_clock_control_itf ctl);
   endfunction: clk_control

   virtual function void init_sim();
   endfunction

endclass: vmm_hw_arch


virtual class vmm_hw_in_port;
   vmm_log log = new("vmm_hw_in_port", "base class");

   virtual function bit is_rdy();
      `vmm_fatal(this.log, "vmm_hw_in_port::is_rdy() not overloaded");
   endfunction: is_rdy

   virtual task wait_is_rdy();
      `vmm_fatal(this.log, "vmm_hw_in_port::wait_is_rdy() not overloaded");
   endtask: wait_is_rdy

   virtual task send(bit [`VMM_HW_DATA_WIDTH-1:0]  data);
      `vmm_fatal(this.log, "vmm_hw_in_port::send() not overloaded");
   endtask: send
endclass: vmm_hw_in_port


virtual class vmm_hw_out_port;
   vmm_log log = new("vmm_hw_out_port", "base class");

   virtual function bit is_rdy();
      `vmm_fatal(this.log, "vmm_hw_out_port::is_rdy() not overloaded");
   endfunction: is_rdy

   virtual task wait_is_rdy();
      `vmm_fatal(this.log, "vmm_hw_out_port::wait_is_rdy() not overloaded");
   endtask: wait_is_rdy

   virtual task receive(ref bit [`VMM_HW_DATA_WIDTH-1:0]  data,
                        ref time                          stamp);
      `vmm_fatal(this.log, "vmm_hw_out_port::receive() not overloaded");
   endtask: receive
endclass: vmm_hw_out_port

`endif
   `ifdef VMM_HW_ARCH_NULL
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


`ifdef VMM_HW_ARCH_NULL__SV
`else
`define VMM_HW_ARCH_NULL__SV

typedef class vmm_hw_arch_null_in_port;
typedef class vmm_hw_arch_null_out_port;

class vmm_hw_arch_null extends vmm_hw_arch;
   virtual function vmm_hw_in_port  create_in_port(virtual vmm_hw_in_if_itf in_if,
                                                   string                   name);
      vmm_hw_arch_null_in_port port = new(in_if);
      return port;
   endfunction: create_in_port

   virtual function vmm_hw_out_port create_out_port(virtual vmm_hw_out_if_itf out_if,
                                                    string                    name);
      vmm_hw_arch_null_out_port port = new(out_if);
      return port;
   endfunction: create_out_port

   virtual function string connect_to(string hdl_path,
                                      string name);
      return super.connect_to(hdl_path, name);
   endfunction: connect_to

   virtual function void clk_control(virtual vmm_hw_clock_itf clk,
                                     virtual vmm_hw_clock_control_itf ctl);
      int n;

      clk.no_pos = 0;
      clk.no_neg = 0;
      ctl.cclk_en = 0;
      ctl.cclk_neg_en = 0;

      n = clk.controller.size();
`ifdef VMM_HW_CLOCK_WHY
      clk.controller.push_back(ctl.path);
      clk.rdy_pos.push_back(1'b1);
      clk.rdy_neg.push_back(1'b1);
`endif

      fork
         automatic int i = n;

         forever begin
`ifdef VMM_HW_CLOCK_WHY
            clk.rdy_pos[i] = 1;
`endif
            wait (ctl.rdy_for_cclk === 1'b0);
`ifdef VMM_HW_CLOCK_WHY
            clk.rdy_pos[i] = ctl.rdy_for_cclk;
`endif
            clk.no_pos++;
            wait (ctl.rdy_for_cclk === 1'b1);
            clk.no_pos--;
         end

         forever begin
`ifdef VMM_HW_CLOCK_WHY
            clk.rdy_neg[i] = 1;
`endif
            wait (ctl.rdy_for_cclk_neg === 1'b0);
`ifdef VMM_HW_CLOCK_WHY
            clk.rdy_neg[i] = ctl.rdy_for_cclk_neg;
`endif
            clk.no_neg++;
            wait (ctl.rdy_for_cclk_neg === 1'b1);
            clk.no_neg--;
         end

         forever begin
            ctl.cclk_en = clk.ck_en;
            @ (clk.ck_en);
         end

         forever begin
            ctl.cclk_neg_en = clk.ckn_en;
            @ (clk.ckn_en);
         end
      join_none
   endfunction: clk_control
endclass: vmm_hw_arch_null


class vmm_hw_arch_null_in_port extends vmm_hw_in_port;
   
   local virtual vmm_hw_in_if_itf itf;

   function new(virtual vmm_hw_in_if_itf itf);
      log.set_instance(itf.path);

      this.itf = itf;
      this.itf.tx_rdy = 1'b0;
   endfunction: new

   virtual function bit is_rdy();
      return this.itf.rx_rdy;
   endfunction: is_rdy

   virtual task wait_is_rdy();
      `vmm_debug(log, "Waiting for RTL to be ready to receive message...");
      do begin
         @(this.itf.ck);
      end
      while (this.itf.rx_rdy !== 1'b1);
      `vmm_debug(log, "RTL is ready to receive message");
   endtask: wait_is_rdy

   virtual task send(bit [`VMM_HW_DATA_WIDTH-1:0]  data);
      if (this.itf.in_use) begin
         `vmm_fatal(log, "send() task concurrently activated");
      end
      this.itf.in_use  = 1;
      @(this.itf.ck);
      this.itf.tx_rdy <= 1'b1;
      this.itf.msg    <= data;
      `vmm_debug(log, "Waiting to send message...");
      do begin
         @(this.itf.ck);
      end
      while (this.itf.ck.rx_rdy !== 1'b1);
      this.itf.tx_rdy <= 1'b0;
      this.itf.in_use  = 0;
      `vmm_debug(log, $psprintf("Sent message 'h%h", this.itf.msg));
   endtask: send
endclass: vmm_hw_arch_null_in_port


class vmm_hw_arch_null_out_port extends vmm_hw_out_port;
   local virtual vmm_hw_out_if_itf itf;

   function new(virtual vmm_hw_out_if_itf itf);
      log.set_instance(itf.path);

      this.itf = itf;
      this.itf.rx_rdy = 1'b0;
   endfunction: new

   virtual function bit is_rdy();
      return this.itf.tx_rdy;
   endfunction: is_rdy

   virtual task wait_is_rdy();
      `vmm_debug(log, "Waiting for RTL to be ready to send message...");
      do begin
         @(this.itf.ck);
      end
      while (this.itf.ck.tx_rdy !== 1'b1);
      `vmm_debug(log, "RTL is ready to send message");
   endtask: wait_is_rdy

   virtual task receive(ref bit [`VMM_HW_DATA_WIDTH-1:0] data,
                        ref time                         stamp);
      if (this.itf.in_use) begin
         `vmm_fatal(log, "receive() task concurrently activated");
      end
      this.itf.in_use  = 1;
      `vmm_debug(log, "Waiting to receive message...");
      @(this.itf.ck);
      this.itf.rx_rdy <= 1'b1;
      do
         @(this.itf.ck);
      while (this.itf.ck.tx_rdy !== 1'b1);
      this.itf.rx_rdy <= 1'b0;
      this.itf.in_use  = 0;
      data  = this.itf.ck.msg;
      stamp = vmm_hw.stamp;
      `vmm_debug(log, $psprintf("Receive message 'h%h stamped %0d", data, stamp));
   endtask: receive
endclass: vmm_hw_arch_null_out_port

`endif
   `endif
   `ifdef VMM_HW_ARCH_ZEBU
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


`ifdef VMM_HW_ARCH_ZEBU__SV
`else
`define VMM_HW_ARCH_ZEBU__SV

`include "zebu.sv" // DO NOT INLINE

`protected
JJa2.]:[HF8P@aHK0HQfSP8d9a&I26T-LU0#@<e\.DOR_I?,7@9=1):<c3YeV0@6
<@W:3IDJDb]THDDUgQ;:,SebS9]]^X>aaN,BNb[H@ORB3&]I(1,#[a4>76A[Ee4,
#>CN&)ZZ@-Z;3KW0-J=_>gWE4cb=\.]0P<\/K^2_]aLa@E5?H]W7+?4>I$
`endprotected

class vmm_hw_arch_zebu extends vmm_hw_arch;

   ZEBU_Board board;

   function new(ZEBU_Board board);
`protected
R2#\IR25D(3+OHG(F<aP8&CO@cCg7X+8H,6&K)>B489?D#\4=Q(O)).]UCAVX&C1
MHfFZS<YaU\V0[H_R+-EY6R2\g16FZ2I/>.[FUS]T<A?B$
`endprotected
   endfunction: new

   virtual function vmm_hw_in_port  create_in_port(virtual vmm_hw_in_if_itf in_if,
                                                   string                   name);
`protected
AA2DK?V0QG)\^#21F:AJfe_GT/7-HES3/:-KI(0fK0GQ?.HG9[G2)).T/8@-6Z<d
Z1fC3TPP\Re_c,_Q?=[A9UDdIN3;U?21.Y&D.c-R;Y@C^W:^DK=#(V8Gd@M^@gJI
4_3:Q<4aU?M]_1)+T6W^AUf@0\OJ(#L/C;HJY],dTeJcWMNI-ZF/(;8GI$
`endprotected
   endfunction: create_in_port

   virtual function vmm_hw_out_port create_out_port(virtual vmm_hw_out_if_itf out_if,
                                                    string                    name);
`protected
\H8W@Pe(C@Abb&2)c(9X8<e/NU7<D7=AMcLXag>-3c5&]d8d>3G#6)CS#]Ce=NVb
[2]7;SeH783Ab2E14AHe.g-XgO<F\504R=>?WL+?)FE>Vb6I-4=d@A717UBNLg\_
J5SaHR:;K;eZf2AD76(cP.9Ba/=HU\2aM;M&L(bFE7G0D/=]6ZB6@\71K$
`endprotected
   endfunction: create_out_port

   virtual function string connect_to(string hdl_path,
                                      string name);
`protected
-:cULT,2R]2)J1K>=5Ed:TJ^3-D7JN9RA9.-V6S[W/R=O?]Ja]ZZ-)#eU,,BI(Yd
8M#88[#D<E=JaKDdGK@<I9CQN+_:U]0A3(<.H<6/+)D=N&3\Pf2.Y+]8VO_(WGfE
.?(7Z<4.f-GBZHL1ANT371[NQ=5OTGG(R\g=A+=Q>J6K.,]14@bD]Ff]#[aVd;.+
_7fJ-64<RRJRYPOfL,LOKLR&7:f)Fgb,J4J8Kd]@NKSZ@@]\3Zd+<:O#0^PB.e-@
.O48,G<TI4a=4I5;8LgRW,5a=^(5N/1f+19G0GI:_3,,/81\YX[f(F6VT+32/=PG
4;:&XXcR[-a,66^+c49Q6&<CK=7O[&E:0,(Z0[L8JGf>BVe0]S;_?@dQ(_H0<L=^
V85S(^4:T;JSM-f2F\ZbM5W-SQB[,_+4(N#PPH8Q9>??JEK;EY?]Jd[:GMPF)9)b
aUES2,Q0>H7B;<^dLV1<&]-UbU3<XF@d-,B2J@eE&>/GQ[.ea?>WI:C@-OBgCCcP
?]M#57)([,F6MHFg1U\,>_NY(&=6V>T>QDTSK7QZVe+\)4B[6_)EEc[6JQ#+0B6[
cS+--EgaFSW1f<OCVEOJ#1[D?,0_e@]H#7V=L4G\U5-NaV)+VfU0,,)0HaXAgcX(
#MfJb.1Ud6.G>a:,(bD6+QDdd,We+>_VdOAFZ3b9gJ-X2Q]V9ZZN_+N<NS6[:DgK
PKCO>&WPb><Q[U3-g^7e>G<@.0>D9_)aFMbgEN37a2^Xc0LN\B_?#GQ\3bNfGA&&
XP2Z=A/:OFQ=(_HPR&J/AVO&aC9--2ZE,MVAV6c:G3I4HB?=K^Feb0KL8H/)/QAf
;)7T0LMbQ9,Z(G5cc9eA[2Ec5B@4YDBPNZ8/MeF\JE\-bEVNHfQGGYIL30dTUJ5?
f&eOCC\1^b4ZPOLgaOG6/G_\A_G/)QKMET,b8HKE/FU0Z+FS-b4[S-+]U[HJS+-.
NC4fa=d=2G,D-GG@6RA6:?66/@Q=+6S-G7eg+#:)?ZHSQ@=,eC0NGIg2Y>dM1T_I
;.R/^Ff:b&OJHJ9@K705#RF:6+42^eUCgPG(WLHSC>?6d;M]P1B=<gNIB@4QL7K.
:<0.S]Ob-1,[f,K86=FeN&6FbR8>B@8:82(<FScCS[FP](XD5(T;]W5M.d:c9J;<
aKDH9GMP4bV+\b-<=BIG_STJ)7KfbJa)OND3P;&f3dc;3D;VfF@BIH^GH/\WR4C4
9e25g_#.L=2<>+RT>&.[S6B2aJW=:Y?A(?_;[1:C1FGY-STL(e(3IU)^HNbC#OU/
33ZDZUNG4K>fF126OTU(7PcGd^_(VU-9aK&K8(S/=_VYH$
`endprotected
   endfunction: connect_to


   virtual function void init_sim();
`protected
,N/H(1J)^^UUB]#A+PgW[]7.VTb^4/PV5,SZ<ESJ]@+c,gBK7^f?.)3;gDZ:=4OH
WR8MfaI,>?+EbGY)GOW6YI4bbP3;c@23cSL7/5>dE\(cA$
`endprotected
   endfunction


`protected
[26eLD9\0)DU<Ob@41:aeF)FT7A\[RFe=ebWe6->OVVA+Qd+4=7&.)cA34+Rf,IT
UHD3CR<64^(21J][1ULVb@=@4]JF5<3L,O<-)9cdXDAXJ04>_@=#DG/VN(WSdNTI
f,1VeDR59d&94La[E(c7.<ZP=M0]B&-(^2f><HX02e4CER;Vec8#Q4QJ8?IbEGP(
YMMfWF3&B&W9&A&_dES@^HD^F0a>#,XQW,2V-]I#-gZIU@.3LaCIVc5EEJ1a#IJb
]f\#V/OJ52<3fgOM(3F&.-BXZB<X8N1)f7DW:?:HUB33J\..\A&B:FQ&K-.WQVG-
2S;G+:AR#S_5AD]Xec/Be&L[8;CIAY@X;2gL+]H)bA\91d?4TS0GD6aJX[U\+E1a
_RWIUF^aU6BceA>Z)\fVM;&@5]O]FQBI&bcVcUR+U/e8Y(LIWOZCMW5+>a-(:Gb0
S/9LOCeWB8Ue8@:1fOH_QLESgXccQb<(g6,G+A@1XbL2]^A_NZ3_cgU//bcZaNKV
[=,?+fX(g=4=e4(UP<;&DXON^NSQc5VMNcNa=Q4Uf6=BUX?-d.7FSGFP<90DY>)^
9178/#4X8CENP7QUM2A@_Y>?bWO_LK?IUNJ;PT12+=BH3AdWN8\?;1&[_<4\XU[+
>92C4NN,cO=5_IIa)FHT1dA-KO/>9-.)g[E7-)d/=aWa[F@2e/]#0LH#VTPQ6>D-
)B7e_(g.;K?U5e66M(_:Gf(db;3(V>]]86bN.aZ@Rf;6OO,NI,f:YIKb_N22L?WZ
J\Z<IZ-7AY#5Na1?L+:[P=DXdV<6gGbT/^]N#PN>5A.9V-_F3Zb)D8ZFNUU0f0D;V$
`endprotected

endclass: vmm_hw_arch_zebu


`protected
8DBSd2@&8:7CA&MH6?:_ggA=+&JQQI>LQaJOULM098b=4=7K0R9Z4)W6aW.HPN.b
&S)L#>W44E\UJb=THWc&>15H^HN:@I#U<?\:Ba19d0b7]P6Ue9?ABCAe(JSJD2P:
YVR9>OQMNC-7QM//D8+MER&ZZ9C;8BefNYEJ9Z>cZ6g72>b^=19PU\SC0bL4DS#P
:[NdG]aI]Kd+(e.(PBg>JeX#Q-/4DRVfUfVg@ZZ\V&)#cXbA;Ff(7I7JAW_A/S&K
4(BCMTVKESf&XEL;T]XNX@Neg==ZG[>67d[U]G3DS;?a+Xf;NKM/,F8Ia56.bX8;
cfR\7G073@cUVZ\;RNLY3dRS<G&b^6P)_?OadLH<5;&9CBaP)c6f@b;JRIXASAP0
e&=5#:93/X32[eGI[(((:D25B3f6YAcgNO##SLO);//TFE?T;#8R#P[^UT-8cU3C
?#LS)>Q:YVMf5](^QcOWU=>J_RKY7;N.QK:c&,Y.+]_\S..3/ef8GQS6XVVc:.U]
eH/+[2WFeT>@F/G&E)W/]I?T8@0\F0.=-#]f(A\cT?OGLC.^8#@_5afD:e_Uf,?g
^UA0L4&(GagCcWJV#8Y-FHQgQPA\67(45XI(U=MTX5g#,B;^QN]:Z_7-(aPR:#H.
G1Y3<>YbQb]]+ebWHGTE3@:f:dO/T=6?;cTB^B#B?@IETbKLAcH:^_X(MgQ?)&:+
W/?1^)RPKdYe>g)X9c[UE6&9[:X@Id-c/A?[U1&@)Abg[15N9gR,gY(/M@LWJgW>
a(E-_?9?;F^&MX/)g9/cO)K5;<_@Q2V>c)<W9^\A2;L-_40QK^12&M/,Hd7@;7O]
FC(=UKP(1,#34>M\)+^.X;+7YO)_@PV;=0N9&P)<40YS+]T[J\D>/=>_0DT<?07:
9&8&VdQ\GWCF3@^(2Q3)3#c6_P=V[<@G./@2Db>fT<)G,D6g#J74,V0gEC-R[0MC
\8[K@KUSQ<2;;/F7O_)/6@/QLV\E/4XdR[1g+gR3>RG1eV(9?)2LW5ZgTHD-O+\a
c:D?a0/WA-TS:0;AFJGS?Z;6P0,gA/:VW5Z@Jd9#d&Y)6XZaX,-c.YH&Z)R+JJ)P
PMaDg4DP,F1S_#H2eb;\U]3Qb@WIZ]GJ?_7QYAOP?2WQ<+YPK?bP+fZWW\E7BP^:
4SHN[:e>6X6BZ8#bJ^KHU_?2-Ea7JD,Se1HA\K&#DD^Eadaa,RDX&:aW-B+I:ZYE
d/LBab/LG0I6M\.dRc\aaKT&DLXL(DN-)8)L=4K4^W84:.1Y;10g2\IWBT@\2I55
=\Q0M&0Nb0(a3I_+FK?CWOTUb-Xe11GO&AgKQ;[[3(GBEE\3BbVCVB&PA_ddVA@P
ge_bC+He\3=^FDFU[:9Oce8Q?SI02?(WX52@54,NH@X5[)dI?T@fB46#WER4BEH^
LA/=C=b;FV^Mg5AX<1]+MGCJDBe[^L2[&.eWC.<Ya6g?Z4I@Hb/C4/=S2>S]FPg3
2Ke0bK2V8QdJS.<ggTFH^6af@<U6E5I9RQB2=fUTZfW=9DCV24;?ET\U-KdDed<d
>+FZ5W:Ie6@W?(5WJ+<>=a95?-Lf92ec.,@A0fIM&?&>f;5]>;_S)&PT6d8DD>J9
5Q&WLJe@aVNcA<BN59P:CSN0MB6Jg[dSHJ[+4bKMR9;FK<6+edFEC3_4;C[986:B
P-<Ud@af(ZaQMY&WZTb+gO7X\C3:M.dJXSB,91LX+9X]D.,0CfEe9Z7XaH?W:AKE
B7&CMB9)#K5S;g117f/\WLX/3g+WaD&8;>]R?6^OZ_S#F;OaX1[IUADb]F23Z#9F
[?@\R&J#L0aNfK:B-(JdYF,Qg)a,e]1gE:MMCT9-V]4@ZA?1=Wg^N&BSWJNNbNdC
-7M7+^;+WT7.-U,fA+W@bB:(0bdFQ/VW2_4d,e:gG56]9R\_N1SCQ^D4FeQBJH&W
R>-G3&.]X?WDJb5<f3>.T&[^HRX;T&J8:T#1<VU,,6.6Fe_\NBJXT&>SJ[3Fdg37
FERJWIHSHRYe2eO(S/5eJKcP/&N<C\aL+P#E#US=S1:^WdS,30W.K=gU#TS:R9UK
9_:5=/TbZ3G,LeK9AJe67N?\)FX)QNESZ8T/07DWYC#NbUc-65a6eS/bVD?-_[0P
&4+]I/<d.aN8V;R)_U]A1#Cb?C@)>K],/_\FE3DS09RLGDSB,3,JDD#)F])gcR&[
D2H=aSb=,c=KOD9SESKD7I3JD]R2\eHSdB?_#_YZT71BDIW80=NGF]E8RP;6+/O8
UML,43dQ[f)E<>(1^<X9IPA0NZT4,TQ>H>Cg[Q0<W.30FZS;K_=B><,^H(BM?9R.
6PCTW&KG9<Z_^EGQ/;2=1KcMI?cN50HaC+E@1H3);ZS99Q0ZR(C^DDKZJ?aS?a<M
b4M&@GJ+=44G+LXgPLW5cfa#=6TT>PU-KW\Y_P:XRW1_@R]Q#^G(aPHHdaCF+Jd=
:OF05KYHDGOU_Y<GP]QG,>3[1SLdA(I<U16MAfCe#.^TFeJI#CJ#-+==L=D:T<\W
FCaSe<KDS,N2J)J+L/\2RQ3P-(+T:6acS1)@I#YEGgCN[I#/(K-#^=W:1]PX&JL/
8+_-,YULZ)?&&#M42-KZO[a5H<@>2@#G7PJCRbM)XaC/E\FDUSHZ/)&;+9#(71,,
ENb)Q1]E#/96PS6SAR00\.#L<CLL3I(F)9U=eL[XJ&BgW.;;)7XWW3O^C;_a(L[\
1CFMf_KDWC:^XJ?L?)F8bY7<a#Z6H&a]dA6:Q[gd:J)dL73WZ(3b2J3]\@6CD:(-
LBQ\Sg^9&(2@G@QWf_OE7B>28HWA^#/ABg^E-cR7.HSR+?=VEcB.P^\G531:<aT[
X=]Be4H.+\0KLK8X^?O3dAHd33XV[4Z8Efc:+f(>+I6.X1bQ;N3aQ#\1;]\Q1F+/
2MNc_?Z>@XYTa&TO&#:)<9SSfUfc^)8c)5[AZ@bZT1NaJ-CFeBBHNV=\](,eNf9M
]gEa@Q^K[c.L\+cZT>2Re>Za8Odb0cOU\fRd@,[&1.c4BX]F<OIV3U\9.Lg56/:L
+OgCK(aNegZQ8/W?L79b44<2H7B.,D#7D/8>CaT#Z^E^@WM\?Zg+_/)V/JDff4>4
Xa:GZ:(6=WJZ&3>#.C-:^EeF5N9I)KG,45e.Af:D;OD3P+2G3Ce:7U7aX28,W]RA
82YO&e1OPe&_0KVP0H>OD>AMC<3[\F]SQZ3+?:caE,3(X^J._:^bZBZF)/NTI>gM
Y7/T1G(4.YS(EfRdVSVGd(f1,WaE?50ENKNXR,2-K7&JgRbL;@WYG:;f/H8Oaa?1
KS2IRH,^;?<8,0UCbaEcYK[P(6UPe/1M,S=Y<-#XBI;#LMIS5M\(O4GO15PW2@P_
)F6LXGDBgMc3Ab:7D[7E=RU-WE2[W_-Pa^KEe.O[]0C/]DKcb:)S62/O)7Z9?;C.
RN^GLINcVW:De3TK8;O&@f423CUC5g0ZEdN)>SX)<g0>A&Y(ccTb:b#DfTAF6ePW
[bL51,b:E.84#/HWI#76eGafK.J[9Y;H/d)?CYH+0W\a_bVEES4A;M,cMXE;BP;8
1:8;D@XEJREN.+I2.B]0:3g>P\b3QJMAN0O2/c#J.Ye]2ZE/-;TMSS9N?BX>3CB=
&II_]1O^\YT7ZfI<?g-;^&C@#:#:/ZF.?,:9d=>(J_(]94a5=\;JUQ3C).@@K)e-
0+\)g#:+N4P<&?PKS?ZW3bf9VV[3CGdMYN)Y@O&;YI=;B[e=:]H5HJ4L>La7fJ=R
?6VF92OE4_7T7#\EU>aJ)@_a#5HWJ:JVRR((H[L^LY2JURGRRS]MHaN;<?U-d^G9
:G=^f:^9cKb]UZGSC\R;#D\a&P1E\fDPRJ-;YV:B51b4/JKcd8W9LH&)D-T9K8L0
RPXK/>#61/;03&^Rbcc]5;RP7+5V7A\:3P7WOK&cT0H1V<?0,.a)/^c5#XXea?D;
[ffQ/TM;_[f-B>^8]<C7DLW?NOLfdWbY14\/REUHKLRQG&8^?HL;c=F]Z+,(#7N@
JSQ6b_3c48EQ1L.TP/a6&Z+QH@;:H&E)_]1d<EJ6](U>V6^)(]SWSMJ39/SKPX\]
;&QAD;+,PQT=.4]gXP81846FBA:;UP=dNfeQ4\)IGG1=Jf14]T&JZdXNYWX(/.-F
5f457X7^RNKO2g,K5VYU;?->AVO9.d[(.+TLAfH23^BH/]cO&SDVa=L)0&<O:PR\
V[S@fI#V<Lb#94.H4g9dUELKX[d)>SI7NABN0L8c)3TJXa#Og>Aa8GH/<H-E>W5e
C].BB+.4WP)PN>9=.b;:T=Qd.JgVZSR,d9cI@BZQ05>c49QF5e1e)fKXP82+C5e&
F\dJSeVVIaI8L8Ia>J,EEM;DC82R[UG3:&.8<;X>K.U_]_/MKY\H[H>cf@D(C-H7
70\f)CbPPM497GM/FK=:G#f@).LQ41VZ?:V),M1TDHC_U0R&A^ZaYT^PEg9<@1#)
>S9=VIJ8;OQd^0X4781O/2UUA3O,UL3A/b+X@A<Z:MAZID-4^X9[IV^PM$
`endprotected

`endif
   `endif
   `ifdef VMM_HW_ARCH_CHIPIT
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


`ifdef VMM_HW_ARCH_CHIPIT__SV
`else
`define VMM_HW_ARCH_CHIPIT__SV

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

`protected
9M/5#DH8ZeT;KX/_e#=g)XRC#&G2)SW#I#Ff,A,,a946O5,1P;_[2)FAIP?W,P.A
92Yf.3WP(\N;-c-60)&\UU7/:=C@O1g6+V=aEa\cf+^;AFK7YX5@]L<K:aC9#TL6
/\D2JL7[XBK7RA#9Qe@6]<?Fd96N(U^#:Q,/>?H[:W2bb]73.>,6.WeJBX2X?TN&
:XDa#+>VWJ#X1RR2@5MMJ/^W32e_M+KVZX^1<TCXa6..M;W]CGUX?S<&M&(?X)P+
((T);(VU=JOLfNO5[\e;374UD#bX+()Q3#M;F8;&bUSJ<,<O)@C[6E3SM1B<PbH#
G0U0E<L:0#FfT@)X]9KEU\GU+X(JAe(GVbY39[/_fHJ&4;fb?5GI4>9VA.P;;:,R
c[Lef(?&L]bZR&^eXD#J@@\X[W:/_T<IH^Sd?fNa7H#R)#JQYX8_4-K]F1U[)3A]
YZH@5+g<VL@DQRJ-#J<)VR-gNdBO]KEH<D5DB;>gB:8^2ZeZcC<5G).Ug&BC+;&_
Uff_JEbOad^X<BB4HH#J89(XA:cC@D-c&8K>G(K_R;FN@0SUH^-G#VIJ+XMZ)G@N
K&?KW[N1=fVF@;04-dbL2X<R<H]9G\:WS1QDc2:\RCWLIf?QMEEAOY<IBS+8G.\=
)Y\326c8e)K/bW6U0e&>61;.FBQK34W)^(aMHcUa_HRfBeGcGSGS2FV<&];CSdMg
g+@d=?+^fa[=#/ALO:C6XfQYM5/2D(F_YL:9<)WB(8=D=8ddX<<L9CB)T?H;BPE8
/gPENVY,\.R7-]\71/>8cNW7P9bQ4cB(8LcD7D+G\V&d_e5a7-HRU?f/QUd9E#:;
HUReEYG@S/JOO-MQ+_I+R+J,@;_=3,dcRZJOVS&F,d551EYKW:g=SHB:=D7RWZUK
=I#+:@&d]#cb.R2.1ID[0K4_/\G>eE0c+g--6I,^Hf\F+)FHEDg@1-MJ0>CcCN<N
0V(=#@8R;4a,=Eb&):MfR<,9E9UPQ5P\02M?0d.a4/d:OF>NeG&L(FQ(/S.<aQ?_
H\_b1\@LQ^KC]14>bKTPdRQ-/#E>f.=L2;N/,PePN^&7;<#X0/QNMZ2-3Q+QNL@_
3KB17F@3D:RQfYJ0&HHgH)BN\1dU5(\JT]/b1e0G_-TK]gZ\NS_ddLM-H>d;JW/.
d73@-49\d1DJ7b(5WadOK5YO#c-T7.;TV5^RBUNN5:5_LP-.+Led.UcYN<BA66M-
Q7Y@U];)Tc9b?44HMeM2P6W+0(UG2((S:6(2GMBd>@++=^/X[_eM?VT_\>5E9>,J
D29S^9bNHY5]&J4]8bZ1XF:FcNU9=?SQH3QIKNa)(L;QQ0,PH,edb@Gb1>E>\<C+
9I-5_=#85QH&CFZ-1)W9c055>LdTT[\W-N#?6AA0c_GO9bO3R8@b4b\RBP8/aH.^
Y[RDU#I<GE?C@64+5:(f9_V3cJ+3(OY?Y,fUG<FHfRW3ed55F<K_>J[EVX;1CC=D
GH\JGC=6D-cFNbaQ8O95a\=2GSGegC@G-ZVW>HOO(9eg4ffK)bCO9)_TJX]PI1NJ
H^)\2Y^2X]\G.Z9X0-6[gb#@CHI6>D)^6)c;Je<L>ePJgFT?bB6.f:_/Y?Tdf34c
fNU]&1\M.P;+.3-(@5<HF)FNL2E+Aa0?;B,#\^bYU2HO@MVA70/J4L7TJXfag3UT
a,OE,\/9G(DeF28.8&(U^<W;gM,/e^6N#W@K5#V7<,82LK<B..g-GC]@(bc:?QR;
)22^Of,ZQ([Ha^9;9_K>B)7Y[4_gT-LLO8A,aW^M2W<DfDZe0,9N7^M=d;A_TW:W
+>QC.1[BffC]67bRT4A8K;(FNRI3L0c^:X-[CYH20b7.=IG3UPAP.9gZ&+_D1ZZE
.J^[_5b=]5gD\_(R8T49UWYKRDdF34\:F2TOQ#^]MY8Q9]d=AL4Q44a5+ZQ3eZH2
,77[/ec-NaTLQ)CLI(W>T?V<7G>J#7(IcL72.fAW1\ZDT#C0@C;C?]-)[T6:Mb0]
D;XX[[(4(A-?7Z[[<5W9:E5>]N4;=e3MSK16bW;[<UBM:F,Z8.&0XUO?K-V.#X3+
JS[4/BC#U0^KE5^T[(BS++FLPAGQR5^11H0WaaJ0+82^_5?._a\Q3Q9+).3(PR@R
7f9A/QDH#U250T:9PGDLZe+\e7a3=<;5AK:M[H;FTBO7e:8)69#;[EWT]&,F7K6=
1P(XI@b^;]AOU<BReK#CTRFB#M<]\=,^I0bT,=[1HBgZ(>L-QG0ca8#J8//DO627
@_=SPA,,_V8H#_F@^3Ae5<K_I<CUQW2EY8?)9(K6aa#X@^JX[57aPXO+/R?5HY[b
=d99CPJb88<TG9Lff&(36_;DY(fFPZH;9EEDO&(#VAY8aW)gef:RY+8Te9ZQGK]Z
N\cg&Z,X_3\LFEIM(a,aA0)cRW9Hf7[O#2Aa,IM4@Qe47[(\LTbMNSS;4Cca>HZ]
)-.ZDSV\egN^R]\E+>6>[d2e+]H<;d[PJ8Jd^<3PII94(RD)c&@)gR)F?d0E6Qe#
-b]gLL1ag\<Y=JK+(PTZU;O4F>,(]0^J7Ig9(_^)5.-=e9],C)&PH,ASC?0+C],#
CD1ecLAI2f_SR)bXHB>D4Z#DGJ1XD9@3_@[[fcCDE&7CRGfK+ObQfC<OQS[UU.YZ
#3cVU.Y8#F5-bRTAWg:-QC9LNJ;M-CUK60C4I,Q_,;_J/UBfaPLEQ8#G9B(ADf]7
EeSOD;#7V^VGbI3L.Y)16--?\@)a_/O]GC?LZTKaJR]FXNd9JX(N]7a>1AA38;be
0Ic^->S^;OH=FY>KAQI2F0YMgT\d8.66.RU]Lb^.d;+^0@L>_\,R8WQYA8S@_O1<
1TTRDFOQU[5_gP0aT@[Y6.&3bPB#@7W/:L(d7/^&ZF>aT2SZSW-S?#+DJSJ0>_Qb
,1&JX02A6cM41NNb>K-9Me6K/GAU79\g2:I-_]=#^TG(9[^->6?FBQ6F>\;gA@2X
K5:X;P.=31dFS&?WD5&)L]CP<(1(Qe>2g+&gC_=XI:UbbfN;=-N6C+7?5JEQ>S95
H#eVA<f31Q0:Ge?ScE++?c.UPEE)+EceA+^C-a0EYgKV)].A6U>)B+H6Ed.:S]?^
@7?eEa/#?9WcW>e3C71&WeX;P[S+-.6HGZZ&^)3GIN9<ZWK5M#3>4K(;&dcJRJDf
>_K@e\FSE[B2#T.-J&4QG[]Y+EMM5N,0e_:(@^+T:ZXON/RO,Y12XdCJcg7_^@63
242#91D<7O;>[;IYQ9+]f)4-=[=JO#[Yc\,G^[(.ASLGAE#\6Q&?AZ/D:;9?=42\
;YgAI6e59.^_SMQS]dJMS:Hc>b[3dX40ARMVb\-dXS&6;;U=OFd#O/aJbZLQGUY]
\&V)^2a9WMQK\f[YL)+fBfJK,M(@;_c(8:2?^\WSH#aG.9WIXRI7:_EHV6_9JTL]
9H^[GA1@Pc=]5J(6/#E>NR_c>L@d>P43VfYW=TLGbZ8/673LCK:0bS4L;b8ZJ.+B
^(_I]Tfd5&N9U<LAH:=8&]Q@(EMe1^1-2LT-?Hb[AQSC.);B]L8TDNGG&/8RE&)0
,Z?5d,SX76fN(,[,V/SH0BLEc6K^1eY.<28S-/;A1#)2VP>eZ.LMR@3,PWPbD80e
YG^91^fXIB)..e/M-(9X[UET)XUN;-_FSG]WSEG+A0bRGYGYDf5LSU1]D;,;GHAa
VOSGA-TEQ#MHc1S^8RH6FK(A)=\H&YP?JKFG87R\<fN-EHMgb#Rd)^BaL=]c&JBe
CG^PS<,9JUJ3MPL4EG<Fcfc7Je@]b<G5a>-)CB[E7#_ScY[EZ]KJ1^M\M=fd.TJ]
FI@8Me1\869(N0K+P?M#_]E6Z1@4a63VPV,=H[1F(AC\PE<XOZV2IG2]-.M@@)^S
EP&,#c#X<AB<EFT;,W&\LU7(YGC5/>@QcZ\-_J:DMc[bM?HOX&>DCG3+REb-]7C6
E-R#8R@UG_RI[dERYWYU#d9Z8[[13@c?\E>,B.,f6&,g_c-1OfT[3R4Id8?#BOf?
HaZS0_JT,NOg>Z8g>9T5-HQb.Xc:,^30ZK;@7a1;Y0OJ+f5-Q1/g)8V7T:_?G045
-fdNCZ[_:WTZR3GIa<[.9X+fdKJ+.1f)\4<\)1&ATFL22f21CXZ4L[f1QWF2.T_B
GYV_Fbc,JZYEDb\EQb-#^?=-2P3X2[E98EYYJ,:Y@EB2;[++RcQCdQWT-P8=2-_0
>?0E-P>QW4aaTBPWR;Q@X/H=c)gVXBd00KYP12SFZH<dNXRK/0]@D[CaPOZ_N-Jc
:/UWVA\_N&0Vd7bK,HAZNPNO-f>cNBRTS)a8<A.53DbFX0c&I0VG]X2:bN+Mb+J3
(e?C_L[@1L2YR&KNMTd3MU&CPKC^OS5;=B+XO)RdbT#[Y5N.&V7@-3Q/9?b+4&DP
/EN#Xf&aLC>c6E[88+^X,JY&/cJEc?R=ZIUK78_O.\?Ig/;RJa6HUDSf,bdbb0)I
(RBUgER?A)9HP#D<UcIL:bKWU92M+WHTWEMcQ#_\Za)QPI_Ce#[]@GHPCLGb(Sd;
VD?SBeHWCR@<L0Tc=GV2PV>fK-5F2H^YObJ&[M1:AGP2:_\^ZI?,(00T52+(^N(a
TOGG;N,Y#8H]6)=S,KeWPVSZ-9\;2O\7J^H)U\G?K]7e/]1dH@MM.6\.O=&V)f@@
(6U=f5RWH1#)2<3_WR))Jb>:56)KM#-#U-b#7^c.T;6C1a3>Sd+B)(aM.gY9MP]^
,IK/1R1YVZIVQB_5:O>S>4fNWBFG=]ZAUBLT5:&b-]H1,^QV0B))@3H@)(gM7I,Q
SHWG9gXF+#,LLB+[C\KcGF^1:EH<[-Ze7F3@7[Wfa+fL-U-GN?A(G,Vc\Ie8R-5H
5dUDfCO>F=2NDU;ag>PC<#F<@2#AKF/B:-;b2Q\GXZ,#KB;)gb&&d8c#<g7f49F1
HVS=+FVc0K[Y-CQD<-O2ddC+,XV>AOSF89Cd0HLD-5F1a7Of&:2@f\JW1KBO[+>1
KW\4>05WW_6_HI^##aPL+I9WFYPNM./g<W^DXDeHP\2?G:MJV2=?&Z83cCEG6f;]
.>eZ8QPA,SCP0&aJ(Z/0\C38)O/7=V=Sbe6[.>.;H22db<>fW>]CU#6BKU?^2[QG
\52^ffFM3VTQ+\/[=7Vd\C3#+/8QG;e\:2>4[59B6OP^P\M^2Hg_(Cd.@11+R20>
_M1.74+Kf.K8O>G7\c]/[I\C\>D&bFUHcBHQ]&90g-7fY_J^WT&/.,a7+XV4Y6b&
KXO_cZb9C<-Xc;3&cb._E4FF=\I<:R4T59OKHHKDPX/D3?)MYebc&aZbD7U?XWC6
?G>+/?H#cP8_NV\/RBV?8Y^cSCR>WH+0I>>)._7B10WFP/NO2GcBKHKIO;?26M=G
JRDK4bMA#@Z>,Tc=fC1FJK^5IU;NbdE1S#I8I_H89+E4&03VE<.D_eO6W/GR_f\b
B.E,320LD6AL?]#)36,17P;bZ^dI.8WB9MM[J>YN]WLK^;N-3U\/<fD5,cdD2Md0
Q6=TU>HSeeg.MK0@g6;;cccf=]8gN0B9KRW_XEZG2S<K/H?:_>^-X4Q[aH\IDU8O
@[U\g&,U:?EJb-^^XQRe+EPa&0b.G&4HgQXC>-R;[[]2_J-?gd.=N]K03T@+/_->
10^LXeCbcHYGPL:_DT7W_(#K,(:cUW5<E\#-F=RKOaPI_T\6KKK&9HZ\SJJV)/NA
S-]>UU(/VfDRQ&WVEdZ[^FY\@^b/3A-d+V5<BOV#PSNa1a,A8]M3;_H@O,CX2R1E
OgMO(8#5XOC+RL50O(E&0GF:]Z4/67XAN[Q_We[P84BL1F7?KTGKeBL(3T+,+.EG
[MY]\^NJM&3ND@VeEXQE;\T/,93Q7R.=-_\TK7N(cbbbW:,U58]<L9K(b-fZF^:5
O.((TGE#LPL_ggb.76#(;FRSe#I;0_]W<=@?6>]S:WV^_;6]@WO2]FJ3(8)=7Zb,
+B)P125G+9@LAW&cC#f5\F>IeNBb918C)2UKPB4430[3E0c^8RLWbZ[4a?VZbeR1
=+M>geN4B1YDJgJRS3;2M[>RNA.P1VL_U)Y:U)?MbUaQU_97Z?C9@]A.=cdJ8HAV
,3@=@,[3,;\TZ9K)8EbX\&L.G1=80&1B_&ZL@FPY@J6#Y#=JZWT5EdF5U9YDWDAM
&MW)_=D3TIZ6dP&Fbc2?DSL8911,7&YPI5F=(^^<C7X>MaW:EQN#,R@[(HYNTP.T
D<261>Q&dd;]GDK0;ZgWTFFcH76T?_gT)ZKX&CBNV7gbIfI2f66#HFbX>+@(G@FI
[YM8^??AQSe&/=?b7R;@IO2^3?OQ+ME@^YQ>E62@R#P#Q.VLN-gMJ8,DbSB6dP]#
/]YA<KUG.JKEM50aE/P,[]=DX]N2L7(.F-X&3:IB,C<W)6+V\?Tc2F]Yfag@?=JO
#V6fB5g.c@&dY7,4G.(?M1@TdAg:L3Vd^QXBNcT(ce.)E/J&bU)-9S^U3,F.R-YQ
NB#+.FI)B#_19907)8HD6OHfA0L+./d@<-=.4^+@.?#9&36XKX/,;D\UCfE>OA0.
/46OBd5c,N>f2YX7X&)bGQe_+01N_]W5Y\[#;-)ZAVFA0b]INF7bGb9:I\P6e0D4
7a8NQRQb5;,W=cEZ;\;_-;Z18\:SS@gX#[BLZWZH1:+;d#2@:B5F=ab3:?4->ef8
c=UT?REg97P;6/)/C;H7X+Z?JO..5TEg]4:6:[0G2gL(&;:e=8HTK0\0b,)Pd_8_
\7V(:B6U-RfaA-&:J[9a,LWdWCd+Kd#f[F:Z.]SXAW</#98PgaYYV<,FMU4V5d)\
;S3]b2bL&N?I4HW_S>[Z>8e_+7=B@;W/5]/U)>6O-K@7HQ^T<<d?,PU:bH):C<NE
7c)4JaPC6?_5_B]5U2,R6)@59fQK6;Ng=G<FD/9<I<9G@XgDY]SCC9N91fF[DeIb
^QL=](,\:&+X^XXgCK8;(L7gIC[?7_F9B-Ea3eF:OQ1:0[M(GK@KQN;)VB/,WTT/
<;QeOY<&fRMEBAffOY:+@_C-X>_WGX+KeeGfR96\ZI4?SK5^L]+bF7L34U:]UG1,
)FW,/>JYQL/?.H)<e(NUOOYL,e6d]4e)_F@F)&b<Z3\X?YOFD^3+S[0#=NfMOEa3
9.aFL;#9#Lc0#Ie>f90@8#>[]1.15TFDC2]faUF1S5&=/g-44f2X;b?7#fG;=g2F
?&:eOJV-f;<QJU+<\&af(b^d[XI2.GVDdWV\A>f9GT05(>[DL&(eT3>dY]E&Ed&.
\;0BZ8<Q5,(a]2R+;g6WPD8/E#[8]N(A&JDLV]V9I[7bNffYFPdTd@\(QZOaa7Gd
7aD,5=2](/,=RC_d=-DDUJ(;f&.3Y<B?fD/II:\,<)-8:GU\D3KIY9>[6dXJTX-Z
Q.G>4G@+e3Z=aBL5JQ=ULP?NfK-a+VZf@R)&^TM)K;2NPD.[&8YIL2F+XC8.C.0G
(LP.R_D-K+B(H?.J#S5HTFIb4BH])2Ug\O&4-EeA;bD32Dc7,_b3,[f;H0K5>O.e
OP)U3Q/d5)(PZRNJUN5^A:K?KfbI\G]XAe]Jab5WdM^RG<KeZe6Z_Z1Qg7IA53aA
C,W2d>B=ABHg1&b\\]R\,Ob&<7XV\=/TUeHCaK]UL-<dN@T/7CPTVg-Z^9?(aaK1
eSH^;Z8Q+3I)B_[TFNY5Z1-8/96HcE^/R1J7ND?6C_[><4b00JI-RTU82]00dKF\
c>d?cN/d^^6H&NSE-X48+9?UfKIJ2=EeU-:XS17S>D5-..BMXB6.GGH<==#7DG2#
>+XcaOa]Q_4W,eaK0BFS(e2D0[H_X(\9ES@H-IVE2=8\1W1;.9F)>Q=.fFZ;cZRZ
?.gZ^H>)&a9=-O6))W#F/,8NA8+I]VQd<fRfP76&)>@NBZ<d>#SXW9MB,F/aJCR>
XB>DV:W9cXG(O;7:f:dA>4)@TOXF_3FU<KNcc/4.<7R]fMCPHM+R(B3P?(1K:Wga
=0:OZ3_H,T4)3@92U()YW;.-.Oc?4f(>gH6L=ZZKD&_#]<C/a[(V<&@5.eeJLa0Y
17(L+@YG&C-=cAX]4ceLDE3:S88aM6P3a:#8PH@VT14C8P4gF?WW^EW?4dYVb-B5
(>7Zd[_A7(-L)L,<LMUg,a#JU=0T]UX#fS0/K-IFC;2EB.[)HH_V??J+OcP5#=]B
_1AI:IW@TAO)F3Ld-DI;8OFVFSP6WGO+-R)GD]TG[@2F+4,Q;]AY>gKRc8\OV:#A
8XDS1U)ZY<1_&AH:e;a&eV2H6D19Jf]G0(G>FTg_RQ]KKF,^=&D;+ZU6GHMMWMSJ
.TILA5e(H+_aS)R@8>V:B<;@5b._ILK-+>/[QZ?&,KAX>f.5OS_Vd/8^1bc@(+>\
8K9afMK^,OSA45g9=-1eOW9G]<9ZeVNLS.AB5(Q\43SC2e_]T.ZI]QS6EZ:O/b([
+-UC;79Kb_]DC1\b[.:X^4ebU0bV><J+=OZ?e3<D@/+@,M.+(/+29S5&[AS568X^
5G-LdK5-@6g-M+&M\P<?\GS(\>D=YSWQf_5M>^bc8=U9X=Te7MY>ZHLdG#5?6Z]e
f=QF,[>bFXPb4M3A8_8I]f-#FZ1+4<K2a8gCbN(N53+TJ#fZLPQeS9HGN@3[5C<e
KeG2GQ5)7R(]+79=KeV=)E&AAeG?>-PR2ZWB0ARZLB3f))2BRGAMTaI@MDAJ/^U#
b)&OSPO,a#D0<#45Ab?N/I,9&###AR#]F:^P:3Me5D9/(.ab:]W4PA8)OC57U<V@
+-1TUEEY&2(_VIS[,Fg#V:Le?-IQSVP3+5K4)8P/A[T1a,;LIcSf(G.65CXA2\IO
QL?8U(b]0=@C:<bG8?MfNZ#P9,<:4)E9Oe<\J_\-&0#c\EQJO0[Bb0@XG1gY9Y:H
b9]2G@geYS91G?EUgAbS.\TK2M]Yb)N\gK:a/Ta;T]]2JOd_bM(_])]YH4FeJGGa
,47CbN@=QGXbCU.=8I@R+[Ke@+(\\3GeQ0UHJcf6Z::+e#D@OU>>+&F8(c/I=?M&
03HI0Z_7MT>-16/K]c@1K8Ke5$
`endprotected

`protected
+QJ]XdW(Zc4,cg&0L+<0(5)U(gGBF;6#]T_6ZCF<d[A;f@;0H)V)()ScBEU7#Kb8
fXXfC]BN#P,KQ/]gF]F4Vc=^6g#-S]1T\PO=FL#L-f/K;=WBTHN#:fL&b3FI/)1@
&4E7G/DN@2cP8)(cJf(ca8]?]=;NO>;[d0=f?&C?YRZD-N<#</>T:QL&M$
`endprotected

class vmm_hw_arch_CHIPit extends vmm_hw_arch;

   CHIPIT system;

   function new(CHIPIT system);
`protected
aN,9(HJASeaZJW;8B,.WAGX@4U),dM>VQGZC2W><Ue[;f-g)cC0J,)JJXQMO3@+?
B9=0\dJ+,M[XJNTM<^gK0X1cFX62YbZFFVFbgB@T9Yg;D$
`endprotected
   endfunction: new

   virtual function vmm_hw_in_port create_in_port(virtual vmm_hw_in_if_itf in_if,
                                                  string  name = "");
`protected
ZFL_>3NcbJHI>bK^+7HDHB3U_ZYF6)2gKJ[Kg02NIH]O7?abAdH#7).&]d<Je@VU
&:0;bGaD)VX&Qde1M<4(W3],;KKI;7M7K.f?dM)JVU&=6GUXT[/LJ060+26^Ca=b
OV=K?<E9@Hg>02,CfAF?5BF7cd^B\7,Z]1PX0A)988<,)Eg^]893&G60K$
`endprotected
   endfunction: create_in_port

   virtual function vmm_hw_out_port create_out_port(virtual vmm_hw_out_if_itf out_if,
                                                    string  name = "");
`protected
e\6HV<#f+RcA.-2L]SQFH&J2UU.=(65DA80W5YHF0FdTY3f22cGG/)SP-G?:gc@Z
WU0/;dT@LTL.+,M#80.^2Q^BI>2^1P+>B]2K5_/3<BT5FL15b&HOJ<b=NEK=/_7S
ZU2W)T2@?N(+L38W,)B+6MAN(DV#?3O=<8)7/4LNQW7(.&ILb69<&#b=M$
`endprotected

   endfunction: create_out_port

    virtual function string connect_to(string hdl_path,
                                       string name);
 `protect
  	if(name.len() > 0) return name;
	else               return hdl_path;
 `endprotect
    endfunction: connect_to

      virtual function void init_sim();
   `protect
      // nothing to do, everything should be ready to rock'n'roll
   `endprotect
      endfunction

   virtual function void clk_control(virtual vmm_hw_clock_itf clk,
                                     virtual vmm_hw_clock_control_itf ctl);
   `protect
   clk_info_s clk_info;
   string  clockpath;

   clockpath = clk.path;

   if(ctl.clock_num != clk.clock_num) begin
	`vmm_fatal(log, $psprintf("clock numbers do not match for clock %s (domain %d), supposedly controlled by %s (domain %d)",
                        clk.path, clk.clock_num, ctl.path, ctl.clock_num));
   end
   
   else if(clockpath != this.system.GetClkPath(clk.clock_num)) begin
		`vmm_fatal(log, $psprintf("clock names do not match for testbench clock %s (domain %d), which is clock %s in hardware",
                        clk.path, clk.clock_num, this.system.GetClkPath(clk.clock_num)));
   end
   else begin
         this.system.GetClkParameters(clk.clock_num, clk_info);

	`vmm_note(log, $psprintf("%0s is controlling clock domain %0d (%0s: Ratio=%0d/%0d, Hi/Lo=%0d/%0d, Phase=%0d, Reset=%0d cycles)",
                       ctl.path, clk.clock_num, clk.path, clk_info.numerator, clk_info.denominator, clk_info.duty_high,
		       clk_info.duty_low, clk_info.phase, clk_info.resetcycles));
   end // else: !if(clockpath != this.system.GetClkPath(clk.clock_num))
  `endprotect
  endfunction: clk_control
      

   
endclass: vmm_hw_arch_CHIPit


`protected
=ZgK=a4I[c?5:M;U:&X9AfR@6D2fLb.RWJKg=\F@9OQXS1,32^3b1)=KfG>;^W=d
E/A)ZPP;E:&Fe\1Ge49XL0OUdIa?;6(,._<a/R65N\P<AU1.QN^agA(-7W)W4&)(
04(5^XXLID#CO67])[K6<:,MFUGD7C-2?>-KbU@&F<?6PD,)<\W.(BHX3-R,Z+(N
Y-C72\(7<ALFI>0C118[cWA4\0XMZ/P2\KN9MNY#Q,PV(&3T&-g=71,4P-=+@\:=
_EL+<Y4,CT9MWD9<&e[a2E1WTB@e+6W(HUDDCD;-G<^IO[1IV#].MQN<B\H\-KUQ
[F>1/:Q=bdfe-9?)411aMUY;#^SaL>PZW+\#51?U1c-R@9EfPB3BQ;7dMbHP,[B,
@6#8E<F?ICRIL4B\@/UPM]/_)fV33XbW6F=4^d+3UMT=PIDF<2-eU7Z.HLQ:)e)6
;[bJ\1I813&CUKLYM2:]eZX3_1YB+g4eOJZdR&Z,7[NObOUPW2:FP^+11,gEZU)g
-3Q^cB<:3AUVRL6+CT..Wb8D,O,ca_2JFK?25,2>G6Z:Z;6L:#EPdTP_8e?K.-9T
KWL5>8c1J+e.:cKUTK419IJ];U(FdH<cK&>]WL([0]-]X;H74e4BJ0FdBFcO\B)9
_g]J.9f,F@T[AR6Q]D1Z0:eRA>4ISZcWMGc)9SCH&E&F1Og(3cGHbc.)X(aX<N?d
I-Qd<+E@YfI<gD;\@X@5&YD)4E7(EVSd6Q&]R42/LOTg&P1bKEg?V#ZB0<[^KVPY
MK75(;831FMZ(gHPD@aJBJTTAg?71X0[A#@#RLG_faWA3c&VTdgDYZC58\1A,5?d
BaAR60ZG8ZPO6gBa0?F3AdLH,8Lbe(:M;0P<#X8)a5HHL:)7@.gUXEaEWW;Z8MbB
J;13I=@+JM;&R(MNBSXC7[(.J)CO&&bH8LS9&KK3;OPP-E0J.B+^1P+SaCG^,V6M
Y?J@DW(ZBbIRR01GK6#.I^U/gR&<M)@9NIYZQ^<CWBAK7;7S+/7GcO]^>-@6Y:3[
RKPU?PL0Sg<aS/O4_\Y&[&KQFG6_dUWQfZb/B-?,5dO0]QQ6FfO_6:bN5cA1\8Yc
4?\e099FGB]G8Q>D=IK;7+bWKaL,e#&X4N:]I?M5c/H-N,0V3bLf?F01cEa3T<.F
T3W=,&J2f3VA_e)>FOLQXHN.OXO1DS#g?,V4e2#P\V]]?9Z)4VaUa>ZcTTaed\Pa
M:3X_gVf^WAUH7TfJAd&#bFGAbUbfV@#eR&K,de-=TC1Z5eCMNGUMb2.\aTWIO&K
P4.9Q-&ZM+e5J219fbTM98<dXE@^Z;J<&:A-,94=<9>&N3I+[A1/#D2Q#LbWC^82
2<B2Q5?(:MVM+KN#K:@\Cdd]\4d^LSJVMDegJJD++Z[:+/90\^P7;S;>:Y5JR#DE
/K\.a(#WC67E0/^b2OHfDX(C4W_42EfPV3?HVK#.e1Q2_eI:24407c,g@5.3>C3R
80WZ^YO-)bJ]C1GFJe(6b56FUH0>g[TF#\.8b,R18TD,(:WRHMLb^LN\NC/gDOT^
O\4gAPMS18NXE:+O0,gR^fJ))H5c16]<5Ub1NB(],Y@J^EL-;K/J8TLeYaV11>eK
X+V4a(,CEL@(,:Z&R1cSW;,,VT=N.#5c>H3\PbG_:EPG0R3fTA/#Q66#7@8>bGc9
d-0D6P_/S6YZV\XDNT4O_X:PBUP:FUA,BR666M;N(b0B>4M\gM;OQ/@b>U(O2.VW
&Z]Jb)gc)DPKM4V?KE),YE2(_GL/G\JIGM,eBgR_O@B14ZL2B)2X-SaVeMR0GWDC
S&T8L4P^[ad(D\QUaQaE6QP+O7R^^P<aE=#(T/,LV>-Dc.[g@SYd1Kc^gSXd)1U6
_>H<e&d]+K;+W8#<E@@P38fM+0&adBRCIEZ(J_:H-9GXGO_<574KYSM&BW)Of@Zb
JBg;,X>/)M,T[2D[VGL,=2(@^-6;YO4I=KI]b2+XS(1^ZVBVU+7\E8ZS3<.dO6RC
GY(C7>EP9VFSB@55:;/fEK?H/54(3b>6FZ1e-6C3f)HNDS)77??GY-e3SG\HT[Yb
Dg3B>F(PgA1aBX[_A=([[O1^#cgE?.+ZLEfPG:RSI]e+NOCc:Z>S<KS]LWILM?T1
N_7P.@fEcZ:<f:88WA)<d<HO]a9OE1d@AHP+1GZ9JWL1^d5TI63>DM^?94dIQI0<
CPTDQ.]QXFeJWX1+Sc;.JV6V3V=R:WSL[7YdfVX\-INQXf8EV4]1G^&KO68W>05/
IcWVKO>_Gc-&Z0ZTZP#PDQa_dQ?O+WJAcCQ<#[]#5=7&\9+TTTd@;cE;[[&0<;3A
;>+_^e6-&VHZX>Y8U#C]57:D:12,=?I-0bHL=Z[;I82,6^aY=?f+ad_B.@;U]U_U
P5&(XN0X:3b<D?FAF-Z2?=ZSHR/(XFRP5P-a;1c,:C8Yf][5?YY1bDZdf.a7cZ82
IM/S,Gf3[:_2->L7JA&@<9@2F+=G15GI;VKc\\\eEN;:>8-a>K;YTaU[GJS9ZRM=
O,eaQJ81=FT:NeET>.Bg6SBO),#6IH?Q19NAG>;1W?1I:5\B)PQaL_R5G0L/+>DQ
=]P(48<>7QPLcJ2:;g2[ZC&(A;&]+IeM2G#,:8eP=H5BN5Td&5N<._>:X_ff]UCZ
V3M(A^(;fIbQVQN^KNe@7HGYe+I2f&OY[.Kc6;,6&=-JdSX7fJ)ceB_POJ3bG)/g
]+K+cVc9/>1)12?2BO(^-UBQdC5#XQ+&]e^RaeH@S]?dBS#6#;0\-f#-K7Y=T0PH
a47NDW][/D.Dcf/BFI^a-&>A>S,\4<<9fMS.PgdfQJIKeHeM5W\3b[I\?JW5d&5A
.ZZ(AL\Qgc,NZTLA90#OWD?G?\+,QRW3./Ba?a5b\@CW,OX(/X\DNK=(6RRKC0_O
\DNf&2_aW()7^K.B6LPb_-;62NM)g_;QS&PD=8DY9[Wa86EV_+K:Z4VUBAQ2dI/S
QR-[R9KC.B=#G(K6]NLZF7/04AR109,P?Y[.X=LA=VFQ>deX,cXd?T.)ge)A6(>4
J2U>N_[1d1df3#dNB^eV.UadfO[Tgfd_W@&b<E2@YXgK9_8>f_99aF:Z<O/>/Ub3
I[ZL6<c/,OQJa0L-MM=bV;)/M3YOF5)0TGSc^Q6IX1YD;5aHZ0<<Y,1I>KI5b-5Y
1Mdc8SRP9cYGYI?6W_BfdH;bSA9>R?+AZ)4(Tc8M?P<)BEd:YBa2^[C>,P7>3L1O
-[0ZXHSR/?>,dKN,Cab@W3:5c1>B#[LG8>5JKAKd88#UF+RC:H/)AT6SbFPVMVfN
G/P&;K=_FM^HB=B?8TLg>T5@^1,U2g0P,c)CXg):F>8PNSa_)O]CVa]]GFMH/AIE
<?IZ]YBI0)>R64../T8C+L<>JTP#3dQ>O-.^T>ICS3T6dWd?CCfGKFIW3K]\e7Q[
UYUN3eJT#E-8@09ZV[7Z2,TfMEML0fF:PLOI][8VEbOH;R8>e<HT-#_G>KVLUZ,B
aa2Y>MH9OG5bJJTFP\OV5FAgCb=dW1^:6O//QGG],3Z2,9(J>Z.aCE@;&5J^\8&C
=MZ.W4PL=7JM5]aE7d4@5C\^(E\LXD2d_9Zb?5WYFE7>3LT201]6HVeN3P8PW=gc
DQd4cU/J+Y^fVdL<L(I3CUR8QS:R#6HI8F/1N24\,JYfYO5=G-[OdSUR3&MH+7#[
TG>L\I5^ME8UW_e+d0B)8#7PCCA+A,4b/XT3XZeJ>L9bSFOCLCV]TVN-E:bA,?>4
;aK1:6SD/8Z&1].Iff_)d,Q@VKVJLA:E6dd(0^CSe-9O^PN>#21M##?]TM1:8N-<
^Z@A<f\Ig^A8e=c;&]S]38_HW(79QQ?KJe3Y.#J&S6_UgKZ74;Jb[S)B[)=C)]c6
:(F-V2W-TKJ+U46B@,2M\Z<]EOH>,8bJA>?R,)e:HE)+f)D/T-PA<TV2^dSO2f>C
T\XgBSd)=<Q>-(PWS/+-\SFIZ](.+IS5]VX(OC77La?W)2=8,N1M:?[Z@L-7Egf4
0\GBfIY1&X.MKc\/JDWR966U(:Xf1NSYA9633L((ENKMR&3Ve:HW]X6+B>Ng6QQJ
S1?CJM>Wg,I46Q[6dMd6(85Ie>/2T]=F?CgcKXVd)a0;HN72Q]W.A?]&8,(]gP.C
Td&ZQHca)UcNG5H-I[_b)S:b)#QTK&&L8_A8EE2+UBS?3ON)@.f\FC6C=.GcB-?a
]BaC:/40AQ^aZ0BC7^K0:d8)672EAPWCC:7-LM(+^1_TJG:)D&QFa9]G(CYJ:L&0
I6N-UU(F70-.K2-IaBX^HPZT)7Ud9EIV<$
`endprotected

`endif
   `endif
  
`endif

`endif // VMM_HW__SV
// Checksum: 2F620720
