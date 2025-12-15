(* zebu_zcei_xtor, hwcosim_internal *)                                                                
(* zebu_model *)
module cosimZcei(rtl_cclkrdy, rtl_uclk, rtl_urst, rtl_cclken);                  
    input  rtl_cclkrdy;                                                             
    output rtl_uclk, rtl_urst, rtl_cclken;                                          
                                                                                    
    rtlClockControl cosimClk(rtl_uclk, rtl_urst, rtl_cclkrdy, rtl_cclken);      
endmodule
