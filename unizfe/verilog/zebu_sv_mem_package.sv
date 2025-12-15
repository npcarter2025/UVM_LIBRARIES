
/********************************************************
 * File:        zebu_sv_mem_package.v
 *              zebu memory access package
 * Author:      Fred Hsu
 * Date:        2018/05/31,
 ********************************************************/

`timescale 1ns/1ps
package zebu_sv_mem_package;


`ifndef ZEBU_MEM_MAX_ADDR_WIDTH
`define ZEBU_MEM_MAX_ADDR_WIDTH 64
`endif //ZEBU_MEM_MAX_ADDR_WIDTH
`ifndef ZEBU_MEM_MAX_DATA_WIDTH
`define ZEBU_MEM_MAX_DATA_WIDTH 128
`endif //ZEBU_MEM_MAX_DATA_WIDTH
`ifndef ZEBU_MEM_MAX_BLOCK_DEPTH
`define ZEBU_MEM_MAX_BLOCK_DEPTH 1024
`endif // ZEBU_MEM_MAX_BLOCK_DEPTH

`define ZEBU_MEM_MAX_BLOCK_WIDTH 32

   typedef struct {
                   int    status;
                   string msg;
                   string reason;
                   } SimXLSignalAccessStatusMsg;

   typedef enum           {SIMXL_MEM_TYPE, SIMXL_REG_TYPE} nodeType_T;
   typedef int            unsigned mem_t;
   
   
   //---------------------
   // ZEBU memory APIs
   //---------------------
   import "DPI-C" context function chandle simxl_get_node_handle(input string memory, inout node_type,
                                                                 inout SimXLSignalAccessStatusMsg status, input int dummy);

   import "DPI-C" context function chandle simxl_memory_get_handle(input string memory,
                                                                   inout SimXLSignalAccessStatusMsg status, input int dummy);

   import "DPI-C" context function void    simxl_memory_readWord2(input  chandle mHandle,
                                                                  input  int     addr,
                                                                  output bit[`ZEBU_MEM_MAX_DATA_WIDTH-1:0]   buffer,
                                                                  inout SimXLSignalAccessStatusMsg stauts);
       
   import "DPI-C" context function void    simxl_memory_writeWord(input chandle mHandle,
                                                                  input int     addr,
                                                                  input bit[`ZEBU_MEM_MAX_DATA_WIDTH-1:0] data,
                                                                  inout SimXLSignalAccessStatusMsg status);

   import "DPI-C" context function void    simxl_memory_writeWord_part_select(input chandle mHandle,
                                                                              input int     addr,
                                                                              input int msb = -1,
                                                                              input int lsb = -1,
                                                                              input bit[`ZEBU_MEM_MAX_DATA_WIDTH-1:0] data,
                                                                              inout SimXLSignalAccessStatusMsg status);

   import "DPI-C" context function chandle simxl_memory_storeToBuffer(input chandle memory,
                                                                       input int        startAddr,
                                                                       input int        endAddr,
                                                                       output bit[`ZEBU_MEM_MAX_DATA_WIDTH-1:0]        buffer,
                                                                       inout SimXLSignalAccessStatusMsg status);
    import "DPI-C" context function void    simxl_memory_loadFromBuffer(input chandle mHandle,
                                                                        input int     startAddr,
                                                                        input int     endAddr,
                                                                        input bit[`ZEBU_MEM_MAX_DATA_WIDTH-1:0] buffer,
                                                                        inout SimXLSignalAccessStatusMsg status);

    import "DPI-C" context function void    simxl_memory_storeToHexFile(input chandle mHandle,
                                                                        input string  filename,
                                                                        input int     startAddr,
                                                                        input int     endAddr,
                                                                        inout SimXLSignalAccessStatusMsg status);
    import "DPI-C" context function void    simxl_memory_storeToBinFile(input chandle mHandle,
                                                                        input string  filename,
                                                                        input int     startAddr,
                                                                        input int     endAddr,
                                                                        inout SimXLSignalAccessStatusMsg status);

    import "DPI-C" context function void    simxl_memory_loadFromHexFile(input chandle mHandle, 
                                                                         input string  filename,
                                                                         input int     startAddr,
                                                                         input int     endAddr,
                                                                         inout SimXLSignalAccessStatusMsg status);
    import "DPI-C" context function void    simxl_memory_loadFromBinFile(input chandle mHandle, 
                                                                         input string  filename,
                                                                         input int     startAddr,
                                                                         input int     endAddr,
                                                                         inout SimXLSignalAccessStatusMsg status);


class zebu_sv_mem;
   // class memebers 
   local chandle m_handle;   // memory pointer
   local string  m_path;     // memory path
   local int     m_width;
   local int     m_depth;
   local nodeType_T m_nodeType = SIMXL_MEM_TYPE;
   local SimXLSignalAccessStatusMsg m_status;
   
   mem_t mem[]; 

   extern function        new(string path, int width=64, int depth=128);

   extern function int    get_mem_depth();
   extern function int    get_mem_width();

   extern function string get_mem_path();
   extern function void   set_mem_path(string path);
   extern function void   write_mem_word(bit [`ZEBU_MEM_MAX_ADDR_WIDTH-1:0] addr,
                                         bit [`ZEBU_MEM_MAX_DATA_WIDTH-1:0] data,
                                         int msb = -1,
                                         int lsb = -1);

   extern function void   read_mem_word(bit [`ZEBU_MEM_MAX_ADDR_WIDTH-1:0] addr, 
                                        output bit [`ZEBU_MEM_MAX_DATA_WIDTH-1:0] data);

   extern function void   read_mem_word_block(bit [`ZEBU_MEM_MAX_ADDR_WIDTH-1:0] start_addr,
                                              int num_words, 
                                              output bit [`ZEBU_MEM_MAX_DATA_WIDTH-1:0] data_block);
   extern function void   write_mem_word_block(bit [`ZEBU_MEM_MAX_ADDR_WIDTH-1:0] start_addr,
                                               int num_words,
                                               bit [`ZEBU_MEM_MAX_DATA_WIDTH-1:0] data_block);
   extern function void   save_mem_to_file(string filename, 
                                           longint unsigned start_addr=0, 
                                           int num_words=0, 
                                           string format = "'h", 
                                           int flags=0);
   extern function void   load_mem_from_file(string filename, 
                                             longint unsigned start_addr=0, 
                                             int num_words=0, 
                                             string format = "'h", 
                                             int flags=0); 

endclass

//------------------------------------------------------------------
//     function implementation outside class body
//------------------------------------------------------------------
function        zebu_sv_mem::new(string path, int width=64, int depth=128);
   m_handle = simxl_memory_get_handle(path, m_status, 1);
   //m_handle = simxl_get_node_handle(path, m_nodeType, m_status);
   m_width = width;
   m_depth = depth;
   m_path = path;
   
endfunction

function int    zebu_sv_mem::get_mem_width();
    return (m_width);
endfunction

function int    zebu_sv_mem::get_mem_depth();
    return (m_depth);
endfunction

function void   zebu_sv_mem::set_mem_path(string path);
    m_path = path;
endfunction

function string zebu_sv_mem::get_mem_path();
    return (m_path);
endfunction

function void   zebu_sv_mem::read_mem_word(input bit [`ZEBU_MEM_MAX_ADDR_WIDTH-1:0] addr, 
                                           output bit [`ZEBU_MEM_MAX_DATA_WIDTH-1:0] data);

   simxl_memory_readWord2(m_handle, addr, data, m_status);
   
endfunction

function void   zebu_sv_mem::write_mem_word(bit [`ZEBU_MEM_MAX_ADDR_WIDTH-1:0] addr,
                                            bit [`ZEBU_MEM_MAX_DATA_WIDTH-1:0] data,
                                            int  msb,
                                            int  lsb);
   if (msb != -1) begin
      int len = 0;
      
      if (msb > lsb)
        len = msb - lsb + 1;
      else
        len = lsb - msb + 1;
      
     simxl_memory_writeWord_part_select(m_handle, addr, msb, len, data, m_status);
   end
   else
     simxl_memory_writeWord(m_handle, addr, data, m_status);
endfunction

function void   zebu_sv_mem::write_mem_word_block(bit [`ZEBU_MEM_MAX_ADDR_WIDTH-1:0] start_addr,
                                                  int num_words,
                                                  bit [`ZEBU_MEM_MAX_DATA_WIDTH-1:0] data_block);
    int end_addr = start_addr + num_words - 1;
    int buffer[`ZEBU_MEM_MAX_DATA_WIDTH-1:0];
    int i = 0;
    int j = 0;
    int len = $size(data_block);

   simxl_memory_loadFromBuffer(m_handle, start_addr, end_addr, data_block, m_status);
endfunction

function void   zebu_sv_mem::read_mem_word_block(bit [`ZEBU_MEM_MAX_ADDR_WIDTH-1:0] start_addr,
                                                 int num_words, 
                                                 output bit [`ZEBU_MEM_MAX_DATA_WIDTH-1:0] data_block);
    int i;
    int j =  0;
    int k = 31;
    int end_addr = start_addr + num_words - 1;

   simxl_memory_storeToBuffer(m_handle, start_addr, end_addr, data_block, m_status);
endfunction

function void   zebu_sv_mem::save_mem_to_file(string filename, 
                                              longint unsigned start_addr=0, 
                                              int num_words=0, 
                                              string format = "'h", 
                                              int flags=0);
    int end_addr = start_addr + num_words - 1;
    if (format == "'h")  // hexadecimal
        simxl_memory_storeToHexFile(m_handle, filename, start_addr, end_addr, m_status);
    else 
        simxl_memory_storeToBinFile(m_handle, filename, start_addr, end_addr, m_status);

endfunction

function void   zebu_sv_mem::load_mem_from_file(string           filename, 
                                                longint unsigned start_addr=0, 
                                                int              num_words=0, 
                                                string           format = "'h", 
                                                int              flags=0);
    int end_addr = start_addr + num_words - 1;
    if (format == "'h")  // hexadecimal
        simxl_memory_loadFromHexFile(m_handle, filename, start_addr, end_addr, m_status);
    else 
        simxl_memory_loadFromBinFile(m_handle, filename, start_addr, end_addr, m_status);
endfunction

endpackage


