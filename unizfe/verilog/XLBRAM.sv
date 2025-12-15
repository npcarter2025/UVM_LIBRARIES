//-------- Use model --------
// 1. Memory write from SW to Xtor:
//   a. SW calls MemAccess to provide start address, length, command and data
//   to wirte at once.
//   b. SW calls MemAccess again with data to write remaining data to HW.
//   c. SW waits for DPI call MemData2SW for completion.
// 2. Memory read from Xtor to SW:
//   a. SW calls MemAccess to provide start address, length and command.
//   b. SW retrieves the data from import DPI call MemData2SW.
//---------------------------
(* SIMXL_XLBRAM, SIMXL_XLBRAM_PHASE_1 *)
module XLBRAM (DO, RDCLK, RDADDR, RDEN, 
				DI, WRCLK, WRADDR, WREN);
    // SNPS_SIMXL_XLBRAM_WIDTH*SNPS_SIMXL_XLBRAM_DEPTH should be multiple of 256
    parameter SNPS_SIMXL_XLBRAM_WIDTH = 32;   // Should be power of 2
    parameter SNPS_SIMXL_XLBRAM_DEPTH = 4096;
    parameter BLOCKS = 256/SNPS_SIMXL_XLBRAM_WIDTH;   // Number of blocks that 256 bits can be divided by SNPS_SIMXL_XLBRAM_WIDTH
    parameter ADDRBITS = 32;
    parameter SNPS_SIMXL_XLBRAM_ID = 0;
	
	reg [SNPS_SIMXL_XLBRAM_WIDTH-1:0] mem [SNPS_SIMXL_XLBRAM_DEPTH];
	
	input RDCLK;
    input WRCLK;
	
	output [SNPS_SIMXL_XLBRAM_WIDTH-1:0] DO;
	input [ADDRBITS-1:0] RDADDR;
	input RDEN;
	reg [SNPS_SIMXL_XLBRAM_WIDTH-1:0] DO_r1;
	
	input                 WREN;
	input [ADDRBITS-1:0] WRADDR;
	input [SNPS_SIMXL_XLBRAM_WIDTH-1:0]     DI;

    // Interfaces/circuits to user's design
	always @(posedge RDCLK) begin
		if(RDEN) begin
			DO_r1 <= mem[RDADDR];
		end
	end
	
	assign DO = DO_r1;
	
	always @(posedge WRCLK) begin
		if(WREN) begin
			mem[WRADDR] <= DI;
		end
	end

    // Interfaces to SW
	localparam PKTBITS = 256;
    localparam LENBITS = 32;
    localparam CMDBITS = 32;
    localparam HEADERBITS = CMDBITS+LENBITS+ADDRBITS;
    localparam BD_READ = 0;
    localparam BD_WRITE = 1;
	
    bit [LENBITS-1:0] length = 0;
    bit [ADDRBITS-1:0] wp = 0, wp_end = 0, rp = 0, rp_end = 0;
    bit rd_en = 0, wr_en = 0, wr_done = 0;
    bit [PKTBITS-1:0] data_out = 0;

	(* zemi3_stream=1,simxl_ignore_instr=1 *)
    import "DPI-C" context function void SNPS_SIMXL_XLBRAM_MemData2SW (input bit [PKTBITS-1:0] rd_data, input int memID);

    function automatic void ReadMemInBatch;
        int bi = 0;
        while (bi != BLOCKS && rp != rp_end) begin
            data_out[(bi+1)*SNPS_SIMXL_XLBRAM_WIDTH-1 -: SNPS_SIMXL_XLBRAM_WIDTH] = mem[rp];
            bi = bi + 1;
            rp = rp + 1;
        end
    endfunction

    always begin
        wait (rd_en == 1);
        ReadMemInBatch();
        // Triggers the transmission to SW when all blocks in data_out are
        // filled
        SNPS_SIMXL_XLBRAM_MemData2SW (data_out, SNPS_SIMXL_XLBRAM_ID);
        // Finish the read operation after all data has been read
        if (rp == rp_end) begin
            rd_en = 0;
        end
    end

    //always @(negedge wr_en) begin
    always begin
        // Acknowledge to SW that mem write is done
        wait (wr_done);
        SNPS_SIMXL_XLBRAM_MemData2SW(0, SNPS_SIMXL_XLBRAM_ID);
        wr_done = 0;
    end

    // Internal funciton to fill the memory
    function automatic void FillMem (input bit [PKTBITS-1:0] data, input bit [31:0] numblks);
        int i = 0;
        while (wp != wp_end && i != numblks) begin
            mem[wp] = data[(i+1)*SNPS_SIMXL_XLBRAM_WIDTH-1 -: SNPS_SIMXL_XLBRAM_WIDTH];
            wp = wp + 1;
            i = i + 1;
        end
        if (wp == wp_end) begin
            wr_en = 0;
            wr_done = 1;
        end
    endfunction

    (* simxl_ignore_instr=1 *)
    export "DPI-C" function SNPS_SIMXL_XLBRAM_MemAccess;
    function void SNPS_SIMXL_XLBRAM_MemAccess (input bit [PKTBITS-1:0] pkt, input int memID);
        if (memID != SNPS_SIMXL_XLBRAM_ID) begin 
            return;
        end
        if (wr_en) begin
            // If backdoor write has been activated, keep writing the packet
            // into the memory
            FillMem(pkt, BLOCKS);
        end
        else if (!rd_en) begin
            // Packet format
            // Start address: pkt[95:64]
            // Data length: pkt[63:32]
            // command: pkt[31:0]
            length = pkt[(HEADERBITS-ADDRBITS-1)-:LENBITS];
            case (pkt[(HEADERBITS-ADDRBITS-LENBITS-1)-:CMDBITS])
                BD_READ: begin
                    rp = pkt[(HEADERBITS-1)-:ADDRBITS];
                    rp_end = rp + length;
                    rd_en = 1;
                end
                default: begin
                    wp = pkt[(HEADERBITS-1)-:ADDRBITS];
                    wp_end = wp + length;
                    wr_en = 1;
                    FillMem({{HEADERBITS{1'b0}},pkt[(PKTBITS-1):HEADERBITS]}, ((PKTBITS-HEADERBITS)/SNPS_SIMXL_XLBRAM_WIDTH) );
                end
            endcase
        end
    endfunction

endmodule
