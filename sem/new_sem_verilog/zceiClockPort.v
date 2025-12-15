(* sem_model *)
module zceiClockPort (
    cclock,
    creset,
    cresetn);
    
    parameter clockNum = 0;
    parameter cclockName = "";
    
    output     cclock;
    output     creset;
    output     cresetn;
    

    assign creset = zebutop.zceiClockLogic.creset;
    assign cresetn = zebutop.zceiClockLogic.cresetn;

endmodule
