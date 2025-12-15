
(* zebu_zcei_xtor, hwcosim_2proc_model=1 *)
module PrdBox(pclk_free,
              pclk,
              pclk_rdy,
              stimIn,
              stimOut,
              injectionMode);

  parameter CS = 32;
  parameter DS = 32;
  parameter SS = DS + 64;

  input            pclk_free;
  input            pclk;
  output           pclk_rdy;
  output [DS-1:0]  stimOut;
  input  [DS-1:0]  stimIn;
  output           injectionMode;

  bit [SS-1:0]     stimuliBus;
  bit [CS-1:0]     controlBus;
  bit              stimuliTxRdy;
  bit              stimuliRxRdy;
  bit              pclk_rdy_crv;
  bit              pclk_rdy_cb;
  bit              pclk_rdy_ib;

  assign pclk_rdy = pclk_rdy_crv & pclk_rdy_cb & pclk_rdy_ib;

  controlRcvBox #(DS, CS) controlRcvBox (
    .controlBus(controlBus),
    .stimuliBus(stimuliBus),
    .stimuliTx(stimuliTxRdy),
    .stimuliRx(stimuliRxRdy),
    .pclk_free(pclk_free), 
    .pclk(pclk), 
    .pclk_rdy(pclk_rdy_crv),
    .injectionMode(injectionMode)
  );

  captureBox #(DS, CS) captureBox(
    .designStatusBus(stimIn), 
    .controlBus(controlBus),
    .pclk_free(pclk_free), 
    .pclk_rdy(pclk_rdy_cb),
    .pclk(pclk)
  );

  InjectionBox #(CS, DS) InjectionBox( 
    .controlBus(controlBus),
    .stimuliBus(stimuliBus),
    .stimuliTxRdy(stimuliTxRdy),
    .stimuliRxRdy(stimuliRxRdy),
    .designStatusBus(stimIn),
    .stim(stimOut),
    .pclk_free(pclk_free), 
    .pclk(pclk), 
    .pclk_rdy(pclk_rdy_ib)
  );




endmodule


//module zceiMessageOutPort (
//  transmitReady,
//  receiveReady,
//  message
//);
//
//  parameter Pwidth = 32;
//
//  input                 transmitReady;
//  output           reg  receiveReady;
//  input  [Pwidth - 1:0] message;
//
//endmodule
//
//module zceiMessageInPort (
//  transmitReady,
//  receiveReady,
//  message
//);
//
//  parameter Pwidth = 32;
//
//  output          bit transmitReady;
//  input               receiveReady;
//  output  bit [Pwidth - 1:0] message;
//
//endmodule
