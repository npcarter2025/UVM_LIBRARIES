module zebu_reqsig_clock_driverclock ( 
  o
  );
output o ;
reg o;

initial  begin
    o = 1'b0;
end

always
    #1 o = ~o;

endmodule

module zebu_reqsig_clock_zcompositeclock ( 
  o
  );
output o ;
reg o;

initial begin
    o = 1'b0;
end

always
    #1 o = ~o;

endmodule

module zebu_bb_wb_reg ( 
  Q
  );
output Q ;
reg Q;

assign Q = 1'b1;

endmodule

module zebu_random_ft ( 
  S , O
  );
input S ;
output O ;
reg O;

assign O = 1'bx;

endmodule

`ifdef ZEBU_LP_SIMULATION_BLACKBOX

module ZPAE_ISO_STATUS_TRIGGER_FLAG ( 
  I
  );
input I ;

endmodule

module ZPAE_ISO_SUPPLY_TRIGGER_FLAG ( 
  I
  );
input I ;

endmodule

module zfwc_hs_1 ( 
  DIN , C , EN
  );
input C ;
input EN ;
input [0:0] DIN ;

endmodule

module zebu_power_dummy_selector_driver ( 
  S , O
  );
input S ;
output O ;

endmodule

module zebu_iso_supply_driver ( 
  S , O
  );
input S ;
output O ;

endmodule

module zebu_iso_ctrl_driver ( 
  S , O
  );
input S ;
output O ;

endmodule

module ZPAE_PD_TRIGGER_FLAG ( 
  I
  );
input I ;

endmodule

module ZPAE_RET_TRIGGER_FLAG ( 
  I
  );
input I ;

endmodule

`endif
