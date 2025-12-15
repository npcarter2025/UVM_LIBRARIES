//-------- Use model --------
// Used for VCS FE instrumentation:
// 1. VCS FE fills the suitable value for SNPS_SIMXL_XLBRAM_WIDTH. The
// supported values are 64, 128, 256. VCS to choose one to cover user's value.
// 2. VCS FE specifies SNPS_SIMXL_XLBRAM_WIDTH to user's value.
// 2. VCS FE replaces the symbol "SNPS_SIMXL_XLBRAM_mem" with user's name in
// this RTL code and attaches the attribute (* SIMXL_XLBRAM *) to it.
// 3. VCS FE inserts this RTL code into user's design to make XLBRAM.
//---------------------------
(* SIMXL_XLBRAM, SIMXL_XLBRAM_PHASE_2 *)
module XLBRAMTemplate;
    // WIDTH*DEPTH should be multiple of 256
    parameter SNPS_SIMXL_XLBRAM_WIDTH = 32;   // Should be 64, 128 or 256. VCS FE to fill
    parameter SNPS_SIMXL_XLBRAM_DEPTH = 4096; // VCS FE to fill
    parameter SNPS_SIMXL_XLBRAM_BLOCKS = 256/SNPS_SIMXL_XLBRAM_WIDTH;   // Number of blocks that 256 bits can be divided by WIDTH
    parameter SNPS_SIMXL_XLBRAM_ADDRBITS = 32;
    parameter SNPS_SIMXL_XLBRAM_ID = 0;
	
    // VCS to replace the internal name with user's name
	reg [SNPS_SIMXL_XLBRAM_WIDTH-1:0] SNPS_SIMXL_XLBRAM_mem [SNPS_SIMXL_XLBRAM_DEPTH];
	
    // Interfaces to SW
	localparam SNPS_SIMXL_XLBRAM_PKTBITS = 256;
    localparam SNPS_SIMXL_XLBRAM_LENBITS = 32;
    localparam SNPS_SIMXL_XLBRAM_CMDBITS = 32;
    localparam SNPS_SIMXL_XLBRAM_HEADERBITS = SNPS_SIMXL_XLBRAM_CMDBITS+SNPS_SIMXL_XLBRAM_LENBITS+SNPS_SIMXL_XLBRAM_ADDRBITS;
    localparam SNPS_SIMXL_XLBRAM_BD_READ = 0;
    localparam SNPS_SIMXL_XLBRAM_BD_WRITE = 1;
	
    bit [SNPS_SIMXL_XLBRAM_LENBITS-1:0] SNPS_SIMXL_XLBRAM_length = 0;
    bit [SNPS_SIMXL_XLBRAM_ADDRBITS-1:0] SNPS_SIMXL_XLBRAM_wp = 0, SNPS_SIMXL_XLBRAM_wp_end = 0, SNPS_SIMXL_XLBRAM_rp = 0, SNPS_SIMXL_XLBRAM_rp_end = 0;
    bit SNPS_SIMXL_XLBRAM_rd_en = 0, SNPS_SIMXL_XLBRAM_wr_en = 0, SNPS_SIMXL_XLBRAM_wr_done = 0;
    bit [SNPS_SIMXL_XLBRAM_PKTBITS-1:0] SNPS_SIMXL_XLBRAM_data_out = 0;

	(* zemi3_stream=1,simxl_ignore_instr=1 *)
    import "DPI-C" context function void SNPS_SIMXL_XLBRAM_MemData2SW (input bit [SNPS_SIMXL_XLBRAM_PKTBITS-1:0] rd_data, input int memID);

    function automatic void SNPS_SIMXL_XLBRAM_ReadMemInBatch;
        int bi = 0;
        while (bi != SNPS_SIMXL_XLBRAM_BLOCKS && SNPS_SIMXL_XLBRAM_rp != SNPS_SIMXL_XLBRAM_rp_end) begin
            SNPS_SIMXL_XLBRAM_data_out[(bi+1)*SNPS_SIMXL_XLBRAM_WIDTH-1 -: SNPS_SIMXL_XLBRAM_WIDTH] = SNPS_SIMXL_XLBRAM_mem[SNPS_SIMXL_XLBRAM_rp];
            bi = bi + 1;
            SNPS_SIMXL_XLBRAM_rp = SNPS_SIMXL_XLBRAM_rp + 1;
        end
    endfunction

    always begin
        wait (SNPS_SIMXL_XLBRAM_rd_en == 1);
        SNPS_SIMXL_XLBRAM_ReadMemInBatch();
        // Triggers the transmission to SW when all blocks in SNPS_SIMXL_XLBRAM_data_out are
        // filled
        SNPS_SIMXL_XLBRAM_MemData2SW (SNPS_SIMXL_XLBRAM_data_out, SNPS_SIMXL_XLBRAM_ID);
        // Finish the read operation after all data has been read
        if (SNPS_SIMXL_XLBRAM_rp == SNPS_SIMXL_XLBRAM_rp_end) begin
            SNPS_SIMXL_XLBRAM_rd_en = 0;
        end
    end

    //always @(negedge SNPS_SIMXL_XLBRAM_wr_en) begin
    always begin
        // Acknowledge to SW that mem write is done
        wait (SNPS_SIMXL_XLBRAM_wr_done);
        SNPS_SIMXL_XLBRAM_MemData2SW(0, SNPS_SIMXL_XLBRAM_ID);
        SNPS_SIMXL_XLBRAM_wr_done = 0;
    end

    // Internal funciton to fill the memory
    function automatic void SNPS_SIMXL_XLBRAM_FillMem (input bit [SNPS_SIMXL_XLBRAM_PKTBITS-1:0] data, input bit [31:0] numblks);
        int i = 0;
        while (SNPS_SIMXL_XLBRAM_wp != SNPS_SIMXL_XLBRAM_wp_end && i != numblks) begin
            SNPS_SIMXL_XLBRAM_mem[SNPS_SIMXL_XLBRAM_wp] = data[(i+1)*SNPS_SIMXL_XLBRAM_WIDTH-1 -: SNPS_SIMXL_XLBRAM_WIDTH];
            SNPS_SIMXL_XLBRAM_wp = SNPS_SIMXL_XLBRAM_wp + 1;
            i = i + 1;
        end
        if (SNPS_SIMXL_XLBRAM_wp == SNPS_SIMXL_XLBRAM_wp_end) begin
            SNPS_SIMXL_XLBRAM_wr_en = 0;
            SNPS_SIMXL_XLBRAM_wr_done = 1;
        end
    endfunction

    (* simxl_ignore_instr=1 *)
    export "DPI-C" function SNPS_SIMXL_XLBRAM_MemAccess;
    function void SNPS_SIMXL_XLBRAM_MemAccess (input bit [SNPS_SIMXL_XLBRAM_PKTBITS-1:0] pkt, input int memID);
    begin
        // VCS add SNPS_SIMXL_XLBRAM_UnpackPkt() here
        // ex: SNPS_SIMXL_XLBRAM_UnpackPkt(pkt, memID);
        //     SNPS_SIMXL_XLBRAM_UnpackPkt_0(pkt, memID);
    end 
    endfunction

    function void SNPS_SIMXL_XLBRAM_UnpackPkt(input bit [SNPS_SIMXL_XLBRAM_PKTBITS-1:0] pkt, input int id);
        if (id != SNPS_SIMXL_XLBRAM_ID) begin 
            return;
        end
        if (SNPS_SIMXL_XLBRAM_wr_en) begin
            // If backdoor write has been activated, keep writing the packet
            // into the memory
            SNPS_SIMXL_XLBRAM_FillMem(pkt, SNPS_SIMXL_XLBRAM_BLOCKS);
        end
        else if (!SNPS_SIMXL_XLBRAM_rd_en) begin
            // Packet format
            // Start address: pkt[95:64]
            // Data SNPS_SIMXL_XLBRAM_length: pkt[63:32]
            // command: pkt[31:0]
            SNPS_SIMXL_XLBRAM_length = pkt[(SNPS_SIMXL_XLBRAM_HEADERBITS-SNPS_SIMXL_XLBRAM_ADDRBITS-1)-:SNPS_SIMXL_XLBRAM_LENBITS];
            case (pkt[(SNPS_SIMXL_XLBRAM_HEADERBITS-SNPS_SIMXL_XLBRAM_ADDRBITS-SNPS_SIMXL_XLBRAM_LENBITS-1)-:SNPS_SIMXL_XLBRAM_CMDBITS])
                SNPS_SIMXL_XLBRAM_BD_READ: begin
                    SNPS_SIMXL_XLBRAM_rp = pkt[(SNPS_SIMXL_XLBRAM_HEADERBITS-1)-:SNPS_SIMXL_XLBRAM_ADDRBITS];
                    SNPS_SIMXL_XLBRAM_rp_end = SNPS_SIMXL_XLBRAM_rp + SNPS_SIMXL_XLBRAM_length;
                    SNPS_SIMXL_XLBRAM_rd_en = 1;
                end
                default: begin
                    SNPS_SIMXL_XLBRAM_wp = pkt[(SNPS_SIMXL_XLBRAM_HEADERBITS-1)-:SNPS_SIMXL_XLBRAM_ADDRBITS];
                    SNPS_SIMXL_XLBRAM_wp_end = SNPS_SIMXL_XLBRAM_wp + SNPS_SIMXL_XLBRAM_length;
                    SNPS_SIMXL_XLBRAM_wr_en = 1;
                    SNPS_SIMXL_XLBRAM_FillMem({{SNPS_SIMXL_XLBRAM_HEADERBITS{1'b0}},pkt[(SNPS_SIMXL_XLBRAM_PKTBITS-1):SNPS_SIMXL_XLBRAM_HEADERBITS]}, ((SNPS_SIMXL_XLBRAM_PKTBITS-SNPS_SIMXL_XLBRAM_HEADERBITS)/SNPS_SIMXL_XLBRAM_WIDTH) );
                end
            endcase
        end
    endfunction

endmodule
