(* sem_model, zebu_model *)
module SMART_ZICE_ZSE #(parameter vcc = "1V5",
                        parameter connector = "default"    ) (
                                        //clock port
                                        sampling_clock , 
                                        clock_in_port0_49  ,
                                        clock_out_port0_49 ,
                                        clock_in_port1_49  ,
                                        clock_out_port1_49 ,
                                        clock_in_port2_49  ,
                                        clock_out_port2_49 ,
                                        clock_in_port3_49  ,
                                        clock_out_port3_49 ,
                                        clock_in_port4_49  ,
                                        clock_out_port4_49 ,
                                        // For HE10 Adapter
                                        clock_in_port0_33  ,
                                        clock_out_port0_33 ,
                                        clock_in_port1_33  ,
                                        clock_out_port1_33 ,
                                        clock_in_port2_33  ,
                                        clock_out_port2_33 ,
                                        clock_in_port3_33  ,
                                        clock_out_port3_33 ,
                                        clock_in_port4_33  ,
                                        clock_out_port4_33 ,

					// For Orion HE10 6th connector only
					// clock pin
                                        clock_in_port5_33,
                                        clock_out_port5_33,

                                        // Orion HE10 6th connector data pin
                                        input_port5_31,
                                        input_port5_29,
                                        input_port5_27,
                                        input_port5_25,
                                        input_port5_23,
                                        input_port5_21,
                                        input_port5_19,
                                        input_port5_17,
                                        input_port5_15,
                                        input_port5_13,
                                        input_port5_11,
                                        input_port5_9,
                                        input_port5_7,
                                        input_port5_5,
                                        input_port5_3,
                                        input_port5_1,

                                        output_port5_31,
                                        output_port5_29,
                                        output_port5_27,
                                        output_port5_25,
                                        output_port5_23,
                                        output_port5_21,
                                        output_port5_19,
                                        output_port5_17,
                                        output_port5_15,
                                        output_port5_13,
                                        output_port5_11,
                                        output_port5_9,
                                        output_port5_7,
                                        output_port5_5,
                                        output_port5_3,
                                        output_port5_1,

                                        inout_port5_31,
                                        inout_port5_29,
                                        inout_port5_27,
                                        inout_port5_25,
                                        inout_port5_23,
                                        inout_port5_21,
                                        inout_port5_19,
                                        inout_port5_17,
                                        inout_port5_15,
                                        inout_port5_13,
                                        inout_port5_11,
                                        inout_port5_9,
                                        inout_port5_7,
                                        inout_port5_5,
                                        inout_port5_3,
                                        inout_port5_1,


					// For regular ZS interface

                                        input_port0_42,
                                        input_port0_41,
                                        input_port0_40,
                                        input_port0_39,
                                        input_port0_38,
                                        input_port0_37,
                                        input_port0_36,
                                        input_port0_35,
                                        input_port0_34,
                                        input_port0_33,
                                        input_port0_32,
                                        input_port0_31,
                                        input_port0_30,
                                        input_port0_29,
                                        input_port0_28,
                                        input_port0_27,
                                        // For HE10 Adapter
                                        input_port0_25,
                                        input_port0_23,
                                        input_port0_21,
                                        input_port0_19,
                                        input_port0_17,
                                        input_port0_15,
                                        input_port0_13,
                                        input_port0_11,
                                        input_port0_9,
                                        input_port0_7,
                                        input_port0_5,
                                        input_port0_3,
                                        input_port0_1,

                                        input_port1_42,
                                        input_port1_41,
                                        input_port1_40,
                                        input_port1_39,
                                        input_port1_38,
                                        input_port1_37,
                                        input_port1_36,
                                        input_port1_35,
                                        input_port1_34,
                                        input_port1_33,
                                        input_port1_32,
                                        input_port1_31,
                                        input_port1_30,
                                        input_port1_29,
                                        input_port1_28,
                                        input_port1_27,
                                        // For HE10 Adapter
                                        input_port1_25,
                                        input_port1_23,
                                        input_port1_21,
                                        input_port1_19,
                                        input_port1_17,
                                        input_port1_15,
                                        input_port1_13,
                                        input_port1_11,
                                        input_port1_9,
                                        input_port1_7,
                                        input_port1_5,
                                        input_port1_3,
                                        input_port1_1,

                                        input_port2_42,
                                        input_port2_41,
                                        input_port2_40,
                                        input_port2_39,
                                        input_port2_38,
                                        input_port2_37,
                                        input_port2_36,
                                        input_port2_35,
                                        input_port2_34,
                                        input_port2_33,
                                        input_port2_32,
                                        input_port2_31,
                                        input_port2_30,
                                        input_port2_29,
                                        input_port2_28,
                                        input_port2_27,
                                        // For HE10 Adapter
                                        input_port2_25,
                                        input_port2_23,
                                        input_port2_21,
                                        input_port2_19,
                                        input_port2_17,
                                        input_port2_15,
                                        input_port2_13,
                                        input_port2_11,
                                        input_port2_9,
                                        input_port2_7,
                                        input_port2_5,
                                        input_port2_3,
                                        input_port2_1,

                                        input_port3_42,
                                        input_port3_41,
                                        input_port3_40,
                                        input_port3_39,
                                        input_port3_38,
                                        input_port3_37,
                                        input_port3_36,
                                        input_port3_35,
                                        input_port3_34,
                                        input_port3_33,
                                        input_port3_32,
                                        input_port3_31,
                                        input_port3_30,
                                        input_port3_29,
                                        input_port3_28,
                                        input_port3_27,
                                        // For HE10 Adapter
                                        input_port3_25,
                                        input_port3_23,
                                        input_port3_21,
                                        input_port3_19,
                                        input_port3_17,
                                        input_port3_15,
                                        input_port3_13,
                                        input_port3_11,
                                        input_port3_9,
                                        input_port3_7,
                                        input_port3_5,
                                        input_port3_3,
                                        input_port3_1,

                                        input_port4_42,
                                        input_port4_41,
                                        input_port4_40,
                                        input_port4_39,
                                        input_port4_38,
                                        input_port4_37,
                                        input_port4_36,
                                        input_port4_35,
                                        input_port4_34,
                                        input_port4_33,
                                        input_port4_32,
                                        input_port4_31,
                                        input_port4_30,
                                        input_port4_29,
                                        input_port4_28,
                                        input_port4_27,
                                        // For HE10 Adapter
                                        input_port4_25,
                                        input_port4_23,
                                        input_port4_21,
                                        input_port4_19,
                                        input_port4_17,
                                        input_port4_15,
                                        input_port4_13,
                                        input_port4_11,
                                        input_port4_9,
                                        input_port4_7,
                                        input_port4_5,
                                        input_port4_3,
                                        input_port4_1,

                                        output_port0_42,
                                        output_port0_41,
                                        output_port0_40,
                                        output_port0_39,
                                        output_port0_38,
                                        output_port0_37,
                                        output_port0_36,
                                        output_port0_35,
                                        output_port0_34,
                                        output_port0_33,
                                        output_port0_32,
                                        output_port0_31,
                                        output_port0_30,
                                        output_port0_29,
                                        output_port0_28,
                                        output_port0_27,
                                        // For HE10 Adapter
                                        output_port0_25,
                                        output_port0_23,
                                        output_port0_21,
                                        output_port0_19,
                                        output_port0_17,
                                        output_port0_15,
                                        output_port0_13,
                                        output_port0_11,
                                        output_port0_9,
                                        output_port0_7,
                                        output_port0_5,
                                        output_port0_3,
                                        output_port0_1,

                                        output_port1_42,
                                        output_port1_41,
                                        output_port1_40,
                                        output_port1_39,
                                        output_port1_38,
                                        output_port1_37,
                                        output_port1_36,
                                        output_port1_35,
                                        output_port1_34,
                                        output_port1_33,
                                        output_port1_32,
                                        output_port1_31,
                                        output_port1_30,
                                        output_port1_29,
                                        output_port1_28,
                                        output_port1_27,
                                        // For HE10 Adapter
                                        output_port1_25,
                                        output_port1_23,
                                        output_port1_21,
                                        output_port1_19,
                                        output_port1_17,
                                        output_port1_15,
                                        output_port1_13,
                                        output_port1_11,
                                        output_port1_9,
                                        output_port1_7,
                                        output_port1_5,
                                        output_port1_3,
                                        output_port1_1,

                                        output_port2_42,
                                        output_port2_41,
                                        output_port2_40,
                                        output_port2_39,
                                        output_port2_38,
                                        output_port2_37,
                                        output_port2_36,
                                        output_port2_35,
                                        output_port2_34,
                                        output_port2_33,
                                        output_port2_32,
                                        output_port2_31,
                                        output_port2_30,
                                        output_port2_29,
                                        output_port2_28,
                                        output_port2_27,
                                        // For HE10 Adapter
                                        output_port2_25,
                                        output_port2_23,
                                        output_port2_21,
                                        output_port2_19,
                                        output_port2_17,
                                        output_port2_15,
                                        output_port2_13,
                                        output_port2_11,
                                        output_port2_9,
                                        output_port2_7,
                                        output_port2_5,
                                        output_port2_3,
                                        output_port2_1,

                                        output_port3_42,
                                        output_port3_41,
                                        output_port3_40,
                                        output_port3_39,
                                        output_port3_38,
                                        output_port3_37,
                                        output_port3_36,
                                        output_port3_35,
                                        output_port3_34,
                                        output_port3_33,
                                        output_port3_32,
                                        output_port3_31,
                                        output_port3_30,
                                        output_port3_29,
                                        output_port3_28,
                                        output_port3_27,
                                        // For HE10 Adapter
                                        output_port3_25,
                                        output_port3_23,
                                        output_port3_21,
                                        output_port3_19,
                                        output_port3_17,
                                        output_port3_15,
                                        output_port3_13,
                                        output_port3_11,
                                        output_port3_9,
                                        output_port3_7,
                                        output_port3_5,
                                        output_port3_3,
                                        output_port3_1,

                                        output_port4_42,
                                        output_port4_41,
                                        output_port4_40,
                                        output_port4_39,
                                        output_port4_38,
                                        output_port4_37,
                                        output_port4_36,
                                        output_port4_35,
                                        output_port4_34,
                                        output_port4_33,
                                        output_port4_32,
                                        output_port4_31,
                                        output_port4_30,
                                        output_port4_29,
                                        output_port4_28,
                                        output_port4_27,
                                        // For HE10 Adapter
                                        output_port4_25,
                                        output_port4_23,
                                        output_port4_21,
                                        output_port4_19,
                                        output_port4_17,
                                        output_port4_15,
                                        output_port4_13,
                                        output_port4_11,
                                        output_port4_9,
                                        output_port4_7,
                                        output_port4_5,
                                        output_port4_3,
                                        output_port4_1,

                                        //  inout ports
                                        inout_port0_42,
                                        inout_port0_41,
                                        inout_port0_40,
                                        inout_port0_39,
                                        inout_port0_38,
                                        inout_port0_37,
                                        inout_port0_36,
                                        inout_port0_35,
                                        inout_port0_34,
                                        inout_port0_33,
                                        inout_port0_32,
                                        inout_port0_31,
                                        inout_port0_30,
                                        inout_port0_29,
                                        inout_port0_28,
                                        inout_port0_27,
                                        // For HE10 Adapter
                                        inout_port0_25,
                                        inout_port0_23,
                                        inout_port0_21,
                                        inout_port0_19,
                                        inout_port0_17,
                                        inout_port0_15,
                                        inout_port0_13,
                                        inout_port0_11,
                                        inout_port0_9,
                                        inout_port0_7,
                                        inout_port0_5,
                                        inout_port0_3,
                                        inout_port0_1,

                                        inout_port1_42,
                                        inout_port1_41,
                                        inout_port1_40,
                                        inout_port1_39,
                                        inout_port1_38,
                                        inout_port1_37,
                                        inout_port1_36,
                                        inout_port1_35,
                                        inout_port1_34,
                                        inout_port1_33,
                                        inout_port1_32,
                                        inout_port1_31,
                                        inout_port1_30,
                                        inout_port1_29,
                                        inout_port1_28,
                                        inout_port1_27,
                                        // For HE10 Adapter
                                        inout_port1_25,
                                        inout_port1_23,
                                        inout_port1_21,
                                        inout_port1_19,
                                        inout_port1_17,
                                        inout_port1_15,
                                        inout_port1_13,
                                        inout_port1_11,
                                        inout_port1_9,
                                        inout_port1_7,
                                        inout_port1_5,
                                        inout_port1_3,
                                        inout_port1_1,

                                        inout_port2_42,
                                        inout_port2_41,
                                        inout_port2_40,
                                        inout_port2_39,
                                        inout_port2_38,
                                        inout_port2_37,
                                        inout_port2_36,
                                        inout_port2_35,
                                        inout_port2_34,
                                        inout_port2_33,
                                        inout_port2_32,
                                        inout_port2_31,
                                        inout_port2_30,
                                        inout_port2_29,
                                        inout_port2_28,
                                        inout_port2_27,
                                        // For HE10 Adapter
                                        inout_port2_25,
                                        inout_port2_23,
                                        inout_port2_21,
                                        inout_port2_19,
                                        inout_port2_17,
                                        inout_port2_15,
                                        inout_port2_13,
                                        inout_port2_11,
                                        inout_port2_9,
                                        inout_port2_7,
                                        inout_port2_5,
                                        inout_port2_3,
                                        inout_port2_1,

                                        inout_port3_42,
                                        inout_port3_41,
                                        inout_port3_40,
                                        inout_port3_39,
                                        inout_port3_38,
                                        inout_port3_37,
                                        inout_port3_36,
                                        inout_port3_35,
                                        inout_port3_34,
                                        inout_port3_33,
                                        inout_port3_32,
                                        inout_port3_31,
                                        inout_port3_30,
                                        inout_port3_29,
                                        inout_port3_28,
                                        inout_port3_27,
                                        // For HE10 Adapter
                                        inout_port3_25,
                                        inout_port3_23,
                                        inout_port3_21,
                                        inout_port3_19,
                                        inout_port3_17,
                                        inout_port3_15,
                                        inout_port3_13,
                                        inout_port3_11,
                                        inout_port3_9,
                                        inout_port3_7,
                                        inout_port3_5,
                                        inout_port3_3,
                                        inout_port3_1,

                                        inout_port4_42,
                                        inout_port4_41,
                                        inout_port4_40,
                                        inout_port4_39,
                                        inout_port4_38,
                                        inout_port4_37,
                                        inout_port4_36,
                                        inout_port4_35,
                                        inout_port4_34,
                                        inout_port4_33,
                                        inout_port4_32,
                                        inout_port4_31,
                                        inout_port4_30,
                                        inout_port4_29,
                                        inout_port4_28,
                                        inout_port4_27,
                                        // For HE10 Adapter
                                        inout_port4_25,
                                        inout_port4_23,
                                        inout_port4_21,
                                        inout_port4_19,
                                        inout_port4_17,
                                        inout_port4_15,
                                        inout_port4_13,
                                        inout_port4_11,
                                        inout_port4_9,
                                        inout_port4_7,
                                        inout_port4_5,
                                        inout_port4_3,
                                        inout_port4_1 );

    // Orion only, HE10 6th connector 
    // clock pin
    output clock_in_port5_33;
    input clock_out_port5_33;

    // Orion HE10 6th connector data pin
    output input_port5_31;
    output input_port5_29;
    output input_port5_27;
    output input_port5_25;
    output input_port5_23;
    output input_port5_21;
    output input_port5_19;
    output input_port5_17;
    output input_port5_15;
    output input_port5_13;
    output input_port5_11;
    output input_port5_9;
    output input_port5_7;
    output input_port5_5;
    output input_port5_3;
    output input_port5_1;
	
    input output_port5_31;
    input output_port5_29;
    input output_port5_27;
    input output_port5_25;
    input output_port5_23;
    input output_port5_21;
    input output_port5_19;
    input output_port5_17;
    input output_port5_15;
    input output_port5_13;
    input output_port5_11;
    input output_port5_9;
    input output_port5_7;
    input output_port5_5;
    input output_port5_3;
    input output_port5_1;
	
    inout inout_port5_31;
    inout inout_port5_29;
    inout inout_port5_27;
    inout inout_port5_25;
    inout inout_port5_23;
    inout inout_port5_21;
    inout inout_port5_19;
    inout inout_port5_17;
    inout inout_port5_15;
    inout inout_port5_13;
    inout inout_port5_11;
    inout inout_port5_9;
    inout inout_port5_7;
    inout inout_port5_5;
    inout inout_port5_3;
    inout inout_port5_1;

    //clock port
    input wire sampling_clock     ;
    output wire clock_in_port0_49  ;
    input wire clock_out_port0_49 ;
    output wire clock_in_port1_49  ;
    input wire clock_out_port1_49 ;
    output wire clock_in_port2_49  ;
    input wire clock_out_port2_49 ;
    output wire clock_in_port3_49  ;
    input wire clock_out_port3_49 ;
    output wire clock_in_port4_49  ;
    input wire clock_out_port4_49 ;
    // For HE10 Adapter
    output wire clock_in_port0_33  ;
    input wire clock_out_port0_33 ;
    output wire clock_in_port1_33  ;
    input wire clock_out_port1_33 ;
    output wire clock_in_port2_33  ;
    input wire clock_out_port2_33 ;
    output wire clock_in_port3_33  ;
    input wire clock_out_port3_33 ;
    output wire clock_in_port4_33  ;
    input wire clock_out_port4_33 ;

    //  input ports
    output wire input_port0_42;
    output wire input_port0_41;
    output wire input_port0_40;
    output wire input_port0_39;
    output wire input_port0_38;
    output wire input_port0_37;
    output wire input_port0_36;
    output wire input_port0_35;
    output wire input_port0_34;
    output wire input_port0_33;
    output wire input_port0_32;
    output wire input_port0_31;
    output wire input_port0_30;
    output wire input_port0_29;
    output wire input_port0_28;
    output wire input_port0_27;
    // For HE10 Adapter
    output wire input_port0_25;
    output wire input_port0_23;
    output wire input_port0_21;
    output wire input_port0_19;
    output wire input_port0_17;
    output wire input_port0_15;
    output wire input_port0_13;
    output wire input_port0_11;
    output wire input_port0_9;
    output wire input_port0_7;
    output wire input_port0_5;
    output wire input_port0_3;
    output wire input_port0_1;

    output wire input_port1_42;
    output wire input_port1_41;
    output wire input_port1_40;
    output wire input_port1_39;
    output wire input_port1_38;
    output wire input_port1_37;
    output wire input_port1_36;
    output wire input_port1_35;
    output wire input_port1_34;
    output wire input_port1_33;
    output wire input_port1_32;
    output wire input_port1_31;
    output wire input_port1_30;
    output wire input_port1_29;
    output wire input_port1_28;
    output wire input_port1_27;
    // For HE10 Adapter
    output wire input_port1_25;
    output wire input_port1_23;
    output wire input_port1_21;
    output wire input_port1_19;
    output wire input_port1_17;
    output wire input_port1_15;
    output wire input_port1_13;
    output wire input_port1_11;
    output wire input_port1_9;
    output wire input_port1_7;
    output wire input_port1_5;
    output wire input_port1_3;
    output wire input_port1_1;

    output wire input_port2_42;
    output wire input_port2_41;
    output wire input_port2_40;
    output wire input_port2_39;
    output wire input_port2_38;
    output wire input_port2_37;
    output wire input_port2_36;
    output wire input_port2_35;
    output wire input_port2_34;
    output wire input_port2_33;
    output wire input_port2_32;
    output wire input_port2_31;
    output wire input_port2_30;
    output wire input_port2_29;
    output wire input_port2_28;
    output wire input_port2_27;
    // For HE10 Adapter
    output wire input_port2_25;
    output wire input_port2_23;
    output wire input_port2_21;
    output wire input_port2_19;
    output wire input_port2_17;
    output wire input_port2_15;
    output wire input_port2_13;
    output wire input_port2_11;
    output wire input_port2_9;
    output wire input_port2_7;
    output wire input_port2_5;
    output wire input_port2_3;
    output wire input_port2_1;

    output wire input_port3_42;
    output wire input_port3_41;
    output wire input_port3_40;
    output wire input_port3_39;
    output wire input_port3_38;
    output wire input_port3_37;
    output wire input_port3_36;
    output wire input_port3_35;
    output wire input_port3_34;
    output wire input_port3_33;
    output wire input_port3_32;
    output wire input_port3_31;
    output wire input_port3_30;
    output wire input_port3_29;
    output wire input_port3_28;
    output wire input_port3_27;
    // For HE10 Adapter
    output wire input_port3_25;
    output wire input_port3_23;
    output wire input_port3_21;
    output wire input_port3_19;
    output wire input_port3_17;
    output wire input_port3_15;
    output wire input_port3_13;
    output wire input_port3_11;
    output wire input_port3_9;
    output wire input_port3_7;
    output wire input_port3_5;
    output wire input_port3_3;
    output wire input_port3_1;

    output wire input_port4_42;
    output wire input_port4_41;
    output wire input_port4_40;
    output wire input_port4_39;
    output wire input_port4_38;
    output wire input_port4_37;
    output wire input_port4_36;
    output wire input_port4_35;
    output wire input_port4_34;
    output wire input_port4_33;
    output wire input_port4_32;
    output wire input_port4_31;
    output wire input_port4_30;
    output wire input_port4_29;
    output wire input_port4_28;
    output wire input_port4_27;
    // For HE10 Adapter
    output wire input_port4_25;
    output wire input_port4_23;
    output wire input_port4_21;
    output wire input_port4_19;
    output wire input_port4_17;
    output wire input_port4_15;
    output wire input_port4_13;
    output wire input_port4_11;
    output wire input_port4_9;
    output wire input_port4_7;
    output wire input_port4_5;
    output wire input_port4_3;
    output wire input_port4_1;

    //  output ports
    input wire output_port0_42;
    input wire output_port0_41;
    input wire output_port0_40;
    input wire output_port0_39;
    input wire output_port0_38;
    input wire output_port0_37;
    input wire output_port0_36;
    input wire output_port0_35;
    input wire output_port0_34;
    input wire output_port0_33;
    input wire output_port0_32;
    input wire output_port0_31;
    input wire output_port0_30;
    input wire output_port0_29;
    input wire output_port0_28;
    input wire output_port0_27;
    //For HE10 Adapter
    input wire output_port0_25;
    input wire output_port0_23;
    input wire output_port0_21;
    input wire output_port0_19;
    input wire output_port0_17;
    input wire output_port0_15;
    input wire output_port0_13;
    input wire output_port0_11;
    input wire output_port0_9;
    input wire output_port0_7;
    input wire output_port0_5;
    input wire output_port0_3;
    input wire output_port0_1;

    input wire output_port1_42;
    input wire output_port1_41;
    input wire output_port1_40;
    input wire output_port1_39;
    input wire output_port1_38;
    input wire output_port1_37;
    input wire output_port1_36;
    input wire output_port1_35;
    input wire output_port1_34;
    input wire output_port1_33;
    input wire output_port1_32;
    input wire output_port1_31;
    input wire output_port1_30;
    input wire output_port1_29;
    input wire output_port1_28;
    input wire output_port1_27;
    //For HE10 Adapter
    input wire output_port1_25;
    input wire output_port1_23;
    input wire output_port1_21;
    input wire output_port1_19;
    input wire output_port1_17;
    input wire output_port1_15;
    input wire output_port1_13;
    input wire output_port1_11;
    input wire output_port1_9;
    input wire output_port1_7;
    input wire output_port1_5;
    input wire output_port1_3;
    input wire output_port1_1;

    input wire output_port2_42;
    input wire output_port2_41;
    input wire output_port2_40;
    input wire output_port2_39;
    input wire output_port2_38;
    input wire output_port2_37;
    input wire output_port2_36;
    input wire output_port2_35;
    input wire output_port2_34;
    input wire output_port2_33;
    input wire output_port2_32;
    input wire output_port2_31;
    input wire output_port2_30;
    input wire output_port2_29;
    input wire output_port2_28;
    input wire output_port2_27;
    //For HE10 Adapter
    input wire output_port2_25;
    input wire output_port2_23;
    input wire output_port2_21;
    input wire output_port2_19;
    input wire output_port2_17;
    input wire output_port2_15;
    input wire output_port2_13;
    input wire output_port2_11;
    input wire output_port2_9;
    input wire output_port2_7;
    input wire output_port2_5;
    input wire output_port2_3;
    input wire output_port2_1;

    input wire output_port3_42;
    input wire output_port3_41;
    input wire output_port3_40;
    input wire output_port3_39;
    input wire output_port3_38;
    input wire output_port3_37;
    input wire output_port3_36;
    input wire output_port3_35;
    input wire output_port3_34;
    input wire output_port3_33;
    input wire output_port3_32;
    input wire output_port3_31;
    input wire output_port3_30;
    input wire output_port3_29;
    input wire output_port3_28;
    input wire output_port3_27;
    //For HE10 Adapter
    input wire output_port3_25;
    input wire output_port3_23;
    input wire output_port3_21;
    input wire output_port3_19;
    input wire output_port3_17;
    input wire output_port3_15;
    input wire output_port3_13;
    input wire output_port3_11;
    input wire output_port3_9;
    input wire output_port3_7;
    input wire output_port3_5;
    input wire output_port3_3;
    input wire output_port3_1;

    input wire output_port4_42;
    input wire output_port4_41;
    input wire output_port4_40;
    input wire output_port4_39;
    input wire output_port4_38;
    input wire output_port4_37;
    input wire output_port4_36;
    input wire output_port4_35;
    input wire output_port4_34;
    input wire output_port4_33;
    input wire output_port4_32;
    input wire output_port4_31;
    input wire output_port4_30;
    input wire output_port4_29;
    input wire output_port4_28;
    input wire output_port4_27;
    //For HE10 Adapter
    input wire output_port4_25;
    input wire output_port4_23;
    input wire output_port4_21;
    input wire output_port4_19;
    input wire output_port4_17;
    input wire output_port4_15;
    input wire output_port4_13;
    input wire output_port4_11;
    input wire output_port4_9;
    input wire output_port4_7;
    input wire output_port4_5;
    input wire output_port4_3;
    input wire output_port4_1;

    //  inout ports
    inout wire inout_port0_42;
    inout wire inout_port0_41;
    inout wire inout_port0_40;
    inout wire inout_port0_39;
    inout wire inout_port0_38;
    inout wire inout_port0_37;
    inout wire inout_port0_36;
    inout wire inout_port0_35;
    inout wire inout_port0_34;
    inout wire inout_port0_33;
    inout wire inout_port0_32;
    inout wire inout_port0_31;
    inout wire inout_port0_30;
    inout wire inout_port0_29;
    inout wire inout_port0_28;
    inout wire inout_port0_27;
    // For HE10 Adapter
    inout wire inout_port0_25;
    inout wire inout_port0_23;
    inout wire inout_port0_21;
    inout wire inout_port0_19;
    inout wire inout_port0_17;
    inout wire inout_port0_15;
    inout wire inout_port0_13;
    inout wire inout_port0_11;
    inout wire inout_port0_9;
    inout wire inout_port0_7;
    inout wire inout_port0_5;
    inout wire inout_port0_3;
    inout wire inout_port0_1;

    inout wire inout_port1_42;
    inout wire inout_port1_41;
    inout wire inout_port1_40;
    inout wire inout_port1_39;
    inout wire inout_port1_38;
    inout wire inout_port1_37;
    inout wire inout_port1_36;
    inout wire inout_port1_35;
    inout wire inout_port1_34;
    inout wire inout_port1_33;
    inout wire inout_port1_32;
    inout wire inout_port1_31;
    inout wire inout_port1_30;
    inout wire inout_port1_29;
    inout wire inout_port1_28;
    inout wire inout_port1_27;
    // For HE10 Adapter
    inout wire inout_port1_25;
    inout wire inout_port1_23;
    inout wire inout_port1_21;
    inout wire inout_port1_19;
    inout wire inout_port1_17;
    inout wire inout_port1_15;
    inout wire inout_port1_13;
    inout wire inout_port1_11;
    inout wire inout_port1_9;
    inout wire inout_port1_7;
    inout wire inout_port1_5;
    inout wire inout_port1_3;
    inout wire inout_port1_1;

    inout wire inout_port2_42;
    inout wire inout_port2_41;
    inout wire inout_port2_40;
    inout wire inout_port2_39;
    inout wire inout_port2_38;
    inout wire inout_port2_37;
    inout wire inout_port2_36;
    inout wire inout_port2_35;
    inout wire inout_port2_34;
    inout wire inout_port2_33;
    inout wire inout_port2_32;
    inout wire inout_port2_31;
    inout wire inout_port2_30;
    inout wire inout_port2_29;
    inout wire inout_port2_28;
    inout wire inout_port2_27;
    // For HE10 Adapter
    inout wire inout_port2_25;
    inout wire inout_port2_23;
    inout wire inout_port2_21;
    inout wire inout_port2_19;
    inout wire inout_port2_17;
    inout wire inout_port2_15;
    inout wire inout_port2_13;
    inout wire inout_port2_11;
    inout wire inout_port2_9;
    inout wire inout_port2_7;
    inout wire inout_port2_5;
    inout wire inout_port2_3;
    inout wire inout_port2_1;

    inout wire inout_port3_42;
    inout wire inout_port3_41;
    inout wire inout_port3_40;
    inout wire inout_port3_39;
    inout wire inout_port3_38;
    inout wire inout_port3_37;
    inout wire inout_port3_36;
    inout wire inout_port3_35;
    inout wire inout_port3_34;
    inout wire inout_port3_33;
    inout wire inout_port3_32;
    inout wire inout_port3_31;
    inout wire inout_port3_30;
    inout wire inout_port3_29;
    inout wire inout_port3_28;
    inout wire inout_port3_27;
    // For HE10 Adapter
    inout wire inout_port3_25;
    inout wire inout_port3_23;
    inout wire inout_port3_21;
    inout wire inout_port3_19;
    inout wire inout_port3_17;
    inout wire inout_port3_15;
    inout wire inout_port3_13;
    inout wire inout_port3_11;
    inout wire inout_port3_9;
    inout wire inout_port3_7;
    inout wire inout_port3_5;
    inout wire inout_port3_3;
    inout wire inout_port3_1;

    inout wire inout_port4_42;
    inout wire inout_port4_41;
    inout wire inout_port4_40;
    inout wire inout_port4_39;
    inout wire inout_port4_38;
    inout wire inout_port4_37;
    inout wire inout_port4_36;
    inout wire inout_port4_35;
    inout wire inout_port4_34;
    inout wire inout_port4_33;
    inout wire inout_port4_32;
    inout wire inout_port4_31;
    inout wire inout_port4_30;
    inout wire inout_port4_29;
    inout wire inout_port4_28;
    inout wire inout_port4_27;
    // For HE10 Adapter
    inout wire inout_port4_25;
    inout wire inout_port4_23;
    inout wire inout_port4_21;
    inout wire inout_port4_19;
    inout wire inout_port4_17;
    inout wire inout_port4_15;
    inout wire inout_port4_13;
    inout wire inout_port4_11;
    inout wire inout_port4_9;
    inout wire inout_port4_7;
    inout wire inout_port4_5;
    inout wire inout_port4_3;
    inout wire inout_port4_1;

endmodule // SMART_ZICE_ZSE
