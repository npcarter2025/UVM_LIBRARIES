/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/


`ifndef TLI_PACKUNPACK
`define TLI_PACKUNPACK

(* vcs_systemc_1 *)
package tli_packunpack;
    typedef logic[7:0] pB[];

      // DPI declaration for C++SC pack/unpack calls
    import "DPI" context task tli_updownload_get_data_buffer_size(output int size, input chandle ID);

      // DPI-C declaration for C++/SC methods for "data-transfer"
    import "DPI-C" context function  void tli_updownload_get_lv_buffer(inout logic[7:0] lv_buffer[], input int size, input chandle ID);
    import "DPI-C" context function  void tli_updownload_set_lv_buffer(input logic[7:0] lv_buffer[], input int size, input chandle ID);

    import "DPI-C" context function  void tli_packunpack_copy_v2c( input logic[7:0] lv_buffer[],input int size,input chandle target_c );

      // DPI-C declaration to free the buffers used by upload fcts for SC-SV data exchange  
    import "DPI-C" context function  void tli_updownload_reset_buffer(input chandle ID);
    import "DPI-C" context function  void tli_updownload_reset_all_buffers();

    task tli_upload(input pB p_BF, input chandle ID);
        int tmp;
        int size;
        size = p_BF.size();
        tli_updownload_set_lv_buffer(p_BF,size,ID);
    endtask
    task tli_download(inout pB allV, input chandle ID);
        int size;
        tli_updownload_get_data_buffer_size(size,ID);
        allV = new [size](allV);
        tli_updownload_get_lv_buffer(allV, size, ID);
    endtask

    task tli_copy_v2c (input pB src_v, input chandle target_c );
        int tmp;
        int size;
        size = src_v.size();
        tli_packunpack_copy_v2c( src_v,size,target_c );
    endtask
    task tli_reset_updownload_buffer(input chandle ID);
        tli_updownload_reset_buffer(ID);
    endtask
    task tli_reset_all_updownload_buffers();
        tli_updownload_reset_all_buffers();
    endtask
endpackage

// Package for pack/unpack used by UVM
(* vcs_systemc_1 *)
package tli_uvm_packunpack;
    typedef byte unsigned pB[];

      // DPI declaration for C++SC pack/unpack calls
    import "DPI" context task tli_updownload_get_data_bit_buffer_size(output int size, input chandle ID);

      // DPI-C declaration for C++/SC methods for "data-transfer"
    import "DPI-C" context function  void tli_updownload_get_bv_buffer(inout byte unsigned bv_buffer[], input int size, input chandle ID);
    import "DPI-C" context function  void tli_updownload_set_bv_buffer(input byte unsigned bv_buffer[], input int size, input chandle ID);

    import "DPI-C" context function  void tli_packunpack_copy_v2c_bv(input byte unsigned bv_buffer[],input int size,input chandle target_c );

    task tli_upload(input pB p_BF, input chandle ID);
        int tmp;
        int size;
        size = p_BF.size();
        tli_updownload_set_bv_buffer(p_BF,size,ID);
    endtask
    task tli_download(inout pB allV, input chandle ID);
        int size;
        tli_updownload_get_data_bit_buffer_size(size,ID);
        allV = new [size](allV);
        tli_updownload_get_bv_buffer(allV, size, ID);
    endtask

    task tli_copy_v2c (input pB src_v, input chandle target_c );
        int tmp;
        int size;
        size = src_v.size();
        tli_packunpack_copy_v2c_bv( src_v,size,target_c );
    endtask
    task tli_reset_updownload_buffer(input chandle ID);
        tli_packunpack::tli_reset_updownload_buffer(ID);
    endtask
    task tli_reset_all_updownload_buffers();
        tli_packunpack::tli_reset_all_updownload_buffers();
    endtask
endpackage

// Package for pack/unpack used by VMM.
// For consistency reasons package tli_vmm_* is introduced
(* vcs_systemc_1 *)
package tli_vmm_packunpack;
    typedef logic[7:0] pB[];
    task tli_upload(input pB p_BF, input chandle ID);
       tli_packunpack::tli_upload(p_BF, ID);
    endtask
    task tli_download(inout pB allV, input chandle ID);
        tli_packunpack::tli_download(allV, ID);
    endtask
    task tli_copy_v2c (input pB src_v, input chandle target_c );
        tli_packunpack::tli_copy_v2c(src_v, target_c);
    endtask
    task tli_reset_updownload_buffer(input chandle ID);
        tli_packunpack::tli_reset_updownload_buffer(ID);
    endtask
    task tli_reset_all_updownload_buffers();
        tli_packunpack::tli_reset_all_updownload_buffers();
    endtask
endpackage

// Package for pack/unpack used by OVM
// Underlying routines are the same for OVM and UVM
(* vcs_systemc_1 *)
package tli_ovm_packunpack;
    typedef byte unsigned pB[];
    task tli_upload(input pB p_BF, input chandle ID);
        tli_uvm_packunpack::tli_upload(p_BF, ID);
    endtask
    task tli_download(inout pB allV, input chandle ID);
        tli_uvm_packunpack::tli_download(allV, ID);
    endtask
    task tli_copy_v2c (input pB src_v, input chandle target_c );
        tli_uvm_packunpack::tli_copy_v2c(src_v, target_c);
    endtask
    task tli_reset_updownload_buffer(input chandle ID);
        tli_uvm_packunpack::tli_reset_updownload_buffer(ID);
    endtask
    task tli_reset_all_updownload_buffers();
        tli_uvm_packunpack::tli_reset_all_updownload_buffers();
    endtask

endpackage

`endif
