
/********************************************************
 * File:        cosimConf.v
 *              Cosimulation Configuration Module
 * Author:      Lucien Hsu
 * Date:        2019/06/11
 ********************************************************/

`ifdef COSIM_SIM
 `define cosimUclkCycle @( posedge uclock )
`else
 `define cosimUclkCycle (* zemi3_pure_event *)
`endif


(* zebu_model, name="cosimConf", configuration="ID", rename="cosimConf_ID_", hwcosim_internal *)
module cosimConfTemplate // require: substitute ID with actual instance number
  #( parameter DMASK_WIDTH = 1, // Bit width of decoupled mask, one bit for one T/F, given by VCS FE
     parameter REGSIZE  = 64,     // Word size of the register at each address (32n)
     parameter DWORD = (DMASK_WIDTH+REGSIZE-1)/REGSIZE, // Number of REGSIZE-bit words of register needed by dmask
     parameter CWORD = 3, // Number of REGSIZE-bit words of register needed by other configurations
     parameter ROWORD = 2, // Number of REGSIZE-bit words for read only
     parameter MAXADDR = ROWORD+CWORD+DWORD, // Maximum address can be accessed
     parameter STARTADDR_CONF = ROWORD,
     parameter STARTADDR_DMASK = ROWORD+CWORD,
     parameter STATUSWORD = 10,  // For cosimConf_Mon
     parameter STATUSMEMORYWORD = 10,  // For cosimConf_Mon
     parameter STATUSMEMORY = 2048,  // For cosimConf_Mon
     parameter STATUSMEMORYINDEX = $clog2(STATUSMEMORY),  // For cosimConf_Mon
     // For the self generated special PO
     parameter OWIDTH = 256,
     parameter OSIZE = 256,
     parameter OWORD  = (OWIDTH + OSIZE - 1) / OSIZE ) 
  ( // configurations
    output  [DMASK_WIDTH-1:0]   dmask,
    output                      gdecouple,
    output                      swreq,
    output  [31:0]              dtcount_max,
    output                      init_finished,
    output                      disable_ccc,
    input   [3:0]               cosimctrl_type,
    input   [STATUSWORD*32-1:0] status,
    // control
    output                      iready, // generate if ( IWIDTH > 0 )
    input                       isync,  // generate if ( IWIDTH > 0 )
    input                       oact,   // generate if ( OWIDTH > 0 )
    output                      oready, // generate if ( OWIDTH > 0 )
    output                      busy,
    output                      error,
    input                       uclock,
    input                       ureset );

    bit [CWORD-1:0][REGSIZE-1:0] confreg = 0;   // configuration register, 2-D packed array
    bit [DWORD-1:0][REGSIZE-1:0] dmaskreg = 0;  // dmask register, 2-D packed array
    wire [ROWORD-1:0] [REGSIZE-1:0] inro; // read only
    wire [MAXADDR-1:0] [REGSIZE-1:0]  in = {dmaskreg, confreg, inro}; // reg map
    // TBD
    assign iready = 0;
    //assign oready = 0;
    assign error  = 0;
    //assign busy = 0;
    reg [63:0] cur_time = 64'b0;

    /**********************************************
    *             Frontdoor output                *
    **********************************************/
    localparam CONF_SWREQ_32BIT = 32'hFFFFFFFF;
    localparam INIT = 0;

    // Internal PO generated for SW immediate request
    reg swreq_d = 0;
    reg swreq_r;

    always begin
        `cosimUclkCycle;
        (* BA2NBA *)swreq_d = swreq_r;
    end

    assign swreq = swreq_r ^ swreq_d;

    // Internal special PO
    integer go;
    bit [OWORD*OSIZE-1:0] out0, out;
    bit [OWORD-1:0]       omask = 0, oflag = 0, oflag0 = 0;
    bit                   oready0 = 0, oready1 = 0;
    initial begin
        out0 = 0;  oflag = 0;  oflag0 = 0;
        oready0 = 0;  oready1 = 0;
    end

    (* genVar="go", genLoop="OWORD" *)
    (* name="cosimPO_Tx", rename="cosimPO_Tx_ID_go_" *)
    import "DPI-C" function void cosimPO_Tx( input bit [OSIZE-1:0] value );

    (* genVar="go", genLoop="OWORD" *)
    always @(*) omask[go] = out0[go*OSIZE+OSIZE-1 -: OSIZE] != out[go*OSIZE+OSIZE-1 -: OSIZE];

    (* genVar="go", genLoop="OWORD" *)
    (* name="cosimPO_Tx", rename="cosimPO_Tx_ID_go_" *)
    always begin
        `cosimUclkCycle;
        if ( oact ) begin
            (* BA2NBA *)out0[go*OSIZE+OSIZE-1 -: OSIZE] = out[go*OSIZE+OSIZE-1 -: OSIZE];
            if ( omask[go] ) begin
                (* BA2NBA *)oflag[go] = ~oflag[go];
                cosimPO_Tx(out[go*OSIZE+OSIZE-1 -: OSIZE]);
                (* BA2NBA *)oflag0[go] = ~oflag0[go];
            end
        end
    end

    (* name="cosimPO_Mask", rename="cosimPO_Mask_ID_" *)
    import "DPI-C" function void cosimConf_PO_Mask( input bit [OWORD-1:0] mask );

    (* genLoop="OWORD" *)
    (* name="cosimConf_PO_Mask", rename="cosimPO_Mask_ID_" *)
    always begin
        `cosimUclkCycle;
        if ( oact ) begin
            if ( |omask ) begin
                (* BA2NBA *)oready1 = ~oready1;
                cosimConf_PO_Mask(omask);
                (* BA2NBA *)oready0 = ~oready0;
            end
        end
    end

    always begin
        `cosimUclkCycle;
        (* BA2NBA *) out = swreq ? {223'b0,swreq_r,CONF_SWREQ_32BIT} : out;
    end

    assign oready = oact && omask ? ~oready1 : oready1;
    assign busy = (OWORD > 0) ? (oready != oready0 || oflag != oflag0 ) : 0;      // variable undefined when OWORD==0

    /**********************************************
    *             Register access                 *
    **********************************************/
    initial begin
        // Default values of register map
        //
        // addr STARTADDR_CONF:
        // bit 0: SW req to send an internal PO, toggle
        // bit 1: global decouple
        // bit 2: init_finished
        // bit 3: disable_ccc
        // bit 63~32: Maxmimum dtcount
        // addr STARTADDR_CONF +1 :start_time in cosimConf to start record value changes into BRAM, currently no use, default start record as emulation start.
        // addr STARTADDR_CONF +2 :end_time in cosimConf to stop record value changes into BRAM.
        confreg[0][2]     = 1'b0;
        confreg[0][63:32] = 32'd512;
        confreg[1][63:0]  = 64'hffff_ffff_ffff_ffff;
        confreg[2][63:0]  = 64'hffff_ffff_ffff_ffff;
    end

    export "DPI-C" function cosimConf_Write;
    function void cosimConf_Write ( input bit [31:0] waddr, input bit [REGSIZE-1:0] data, input bit [REGSIZE-1:0] bm );
    begin
        if (STARTADDR_CONF <= waddr && waddr < STARTADDR_DMASK) begin
            case (waddr)
                STARTADDR_CONF:
                    (* BA2NBA *)confreg[waddr-STARTADDR_CONF] = (confreg[waddr-STARTADDR_CONF] & ~bm) | ({data[REGSIZE-1:1],~swreq_r} & bm);
                default:
                    (* BA2NBA *)confreg[waddr-STARTADDR_CONF] = (confreg[waddr-STARTADDR_CONF] & ~bm) | (data & bm);
            endcase
        end
        else if (STARTADDR_DMASK <= waddr && waddr < MAXADDR) begin
            (* BA2NBA *)dmaskreg[waddr-STARTADDR_DMASK] = (dmaskreg[waddr-STARTADDR_DMASK] & ~bm) | (data & bm);
        end
    end
    endfunction

    export "DPI-C" function cosimConf_Read;
    function cosimConf_Read (input bit [31:0] raddr, output bit [REGSIZE-1:0] data);
    begin
        (* BA2NBA *)data[REGSIZE-1:0] = in[raddr];
    end
    endfunction

    reg [STATUSWORD*32-1:0] statusR;
    reg [STATUSMEMORYWORD*32-1:0] mem_statusR [STATUSMEMORY-1:0];
    reg [STATUSMEMORYINDEX-1:0] counter = 0; 
    reg counter_flag = 0; 

    reg mem_dump_en = 1'b1;
    always begin
    `cosimUclkCycle;
        if(statusR ^ status && mem_dump_en) begin
            mem_statusR [counter]={status[287:0],status[290:288],cur_time[28:0]};
            counter = counter +1;
            if(counter == (STATUSMEMORY-1))begin
                counter_flag = 1'b1;
            end
        end
    end

    always begin
    `cosimUclkCycle;
        statusR=status;
    end

    always @(*) begin
        cur_time = $time;
    end

    wire [63:0] mem_starttime  = confreg[1][63:0];
    wire [63:0] mem_endtime  = confreg[2][63:0];
    wire  mem_starttime_edge = (cur_time == mem_starttime);
    wire  mem_endtime_edge = (cur_time == mem_endtime);

//    dump hardware status to memory from start time, need to correlate with cosimDbg.log recording scenario. 
//    always @(posedge mem_starttime_edge) begin
//         mem_dump_en = 1'b1;
//    end
    always @(negedge mem_endtime_edge) begin
         mem_dump_en = 1'b0;
    end

    export "DPI-C" function cosimConf_MonIndex;
    function cosimConf_MonIndex(output bit [STATUSMEMORYINDEX :0] counter_out);
    begin
        (* BA2NBA *)counter_out[STATUSMEMORYINDEX:0] = {counter_flag,counter};
    end
    endfunction // cosimConf_MonIndex

    export "DPI-C" function cosimConf_Mon;
    function cosimConf_Mon(input bit [STATUSMEMORYINDEX-1:0] index_cnt, output bit [STATUSMEMORYWORD*32 -1 :0] status_out);
    begin
        (* BA2NBA *)status_out[STATUSMEMORYWORD*32-1:0] = mem_statusR[index_cnt];
    end
    endfunction // cosimConf_Mon

    /**********************************************
    *          Configuration output              *
    **********************************************/
    // addr 0: Start addresses for dynamic registers. Read only.
    assign inro[0] = {STARTADDR_DMASK, STARTADDR_CONF};
    // addr 1: Start addresses for dynamic registers. Read only. read ss state from cosimCtrl.
    // status[9] = oact, status[2:0] = ss
    // cosimctrl_type =0 cosimCtrlTemplateAlt.sv
    //                =1 cosimCtrlTemplateHalt.sv
    //                =2 cosimCtrlTemplate.sv
    // MSB 32 bit record cur_time inro[1] be called by readHwHang as hang detected 
    assign inro[1] = {cur_time[31:0],24'b0,cosimctrl_type[3:0],status[9], status[2:0]};
    
    // addr STARTADDR_CONF(1): configuration of cosim xtor
    // bit 0: SW req to send a internal PO, toggle
    assign swreq_r  = confreg[0][0];
    // bit 1: global decouple
    assign gdecouple    = confreg[0][1];
    // bit 2: finish initial state of ss to enable cosimCtrl start state transition
    assign init_finished    = confreg[0][2];
    // bit 3: disable CCC fix
    assign disable_ccc    = confreg[0][3];
    // bit 63~32: Maximum dtcount
    assign dtcount_max  = confreg[0][REGSIZE-1 -: 32];

    // addr STARTADDR_DMASK(2) ~ MAXADDR: decouple mask
    assign dmask = dmaskreg;

endmodule // cosimConf_ID_
