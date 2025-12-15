/********************************************************
 * File:        cosimTF.vh
 *              Cosimulation Task Function Alignment Macros
 * Author:      Ching-Ping Chou
 * Date:        2017/08/31 create macros
 *		2017/09/13 use blocking assignment to avoid zemi3 inserting 1 uclock delay
 ********************************************************/

`ifndef COSIM_TF_VH
`define COSIM_TF_VH


`ifdef COSIM_SIM
 `define cosimUclkcycle	@( posedge uclock )
`else
 `define cosimUclkCycle  (* zemi3_pure_event *)
 `define cosimUclkCycle2 (* zemi3_blocking_event *)
`endif


`define cosimTFModDeclare \
  wire cosimOact, cosimIsync; \
  reg cosimIsync0; initial cosimIsync0 = 0; \
  always begin \
    `cosimUclkCycle \
    cosimIsync0 = cosimIsync; \
  end

`define cosimTFExpDeclare(iid,oid,fname,iw,ow,rw) \
  reg cosimIflag_``iid, cosimIflag0_``iid, cosimOflag0_``oid, cosimOflag1_``oid; \
  wire cosimOflag_``oid = cosimOact ? cosimOflag1_``oid : cosimOflag0_``oid; \
  initial begin \
    cosimIflag_``iid = 0; cosimIflag0_``iid = 0; cosimOflag0_``oid = 0; cosimOflag1_``oid = 0; \
  end \
  \
  reg [iw-1:0] cosim_``iid``_``fname``_i; \
  reg [ow-1:0] cosim_``oid``_``fname``_o; \
  reg [rw-1:0] cosim_``oid``_``fname``_r; \
  \
  export "DPI-C" function cosimExpRx_``fname;
  function void cosimExpRx_``iid``_``fname( input [iw-1:0] in ); \
    begin \
      cosimIflag_``iid = ~cosimIflag_``iid; \
      cosim_``iid``_``fname``_i = in; \
    end \
  endfunction \
  \
  import "DPI-C" function void cosimExpTx_``oid``_``fname( input [rw-1:0] rtn, input [ow-1:0] out ); \
  \
  always begin \
    `cosimUclkCycle; \
    if ( cosimIflag_``iid ^ cosimIflag0_``iid ) begin \
      while ( cosimIsync == cosimIsync0 ) `cosimUclkCycle; \
      cosimIflag0_``iid = ~cosimIflag0_``iid; \
      \
      cosim_``oid``_``fname``_r = fname(cosim_``iid``_``fname``_i,cosim_``oid``_``fname``_o); \
      \
      cosimOflag1_``oid = ~cosimOflag1_``oid; \
      while ( !cosimOact ) `cosimUclkCycle; \
      cosimExpTx_``oid``_``fname(cosim_``oid``_``fname``_r,cosim_``oid``_``fname``_o); \
      cosimOflag0_``oid = ~cosimOflag0_``oid; \
    end \
  end

  assign isImportDPIFunc = ``isUserDeclaredImportDPIFunc? 1'b1 : 1'b0;

`define cosimTFImpDeclare(iid,oid,fname,iw,ow,resource) \
  reg cosimIflag_``iid, cosimIflag0_``iid, cosimOflag0_``oid, cosimOflag1_``oid; \
  wire cosimOflag_``oid = cosimOact ? cosimOflag1_``oid : cosimOflag0_``oid; \
  initial begin \
    cosimIflag_``iid = 0; cosimIflag0_``iid = 0; cosimOflag0_``oid = 0; cosimOflag1_``oid = 0; \
  end \
  \
  reg [ow-1:0] cosim_``iid``_``fname``_o; \
  reg [iw-1:0] cosim_``oid``_``fname``_i; \
  \
  (* zemi3_serialize=resource *) \
  import "DPI-C" function void cosimImpTx_``oid``_``fname( input [iw-1:0] in ); \
  task cosim_``iid``_fname( input [iw-1:0] in, output [ow-1:0] out ); \
    begin \
      cosimOflag1_``oid = ~cosimOflag1_``oid; \
      while ( !cosimOact ) isImportDPIFunc? `cosimUclkCycle2 : `cosimUclkCycle; \
      cosimImpTx_``oid``_``fname(in); \
      cosimOflag0_``oid = ~cosimOflag0_``oid; \
      \
      while ( cosimIflag_``iid == cosimIflag0_``iid || cosimIsync == cosimIsync0 ) \
          isImportDPIFunc? `cosimUclkCycle2 : `cosimUclkCycle; \
      out = cosim_``iid``_``fname``_o; \
      cosimIflag0_``iid = ~cosimIflag0_``iid; \
    end \
  endtask \
  \
  export "DPI-C" function cosimImpRx_``iid``_``fname; \
  function void cosimImpRx_``iid``_``fname( input [ow-1:0] out ); \
    begin \
      cosimIflag__``iid = ~cosimIflag_``iid; \
      cosim_``iid``_``fname``_o = out; \
    end \
  endfunction


`endif // !`ifdef COSIM_SIM
