/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/

`ifndef TLI_DIRECT_ACCESS_PACKAGE
`define TLI_DIRECT_ACCESS_PACKAGE

(* vcs_systemc_1 *)
package tli_direct_access_package;
    // DPI declaration for SystemC var access
    import "DPI" context function  logic tli_direct_access_get_logic_from_SC(input string id, input string m_name);
    import "DPI" context function  void tli_direct_access_set_logic_to_SC(input logic val, input string id, input string m_name);

    import "DPI" context function  longint unsigned  tli_direct_access_get_uint64_from_SC(input string id, input string m_name);
    import "DPI" context function  void tli_direct_access_set_uint64_to_SC(input longint unsigned val, input string id, input string m_name);

    import "DPI" context function  longint  tli_direct_access_get_int64_from_SC(input string id, input string m_name);
    import "DPI" context function  void tli_direct_access_set_int64_to_SC(input longint val, input string id, input string m_name);

    import "DPI-C" context function  void  tli_direct_access_get_lv64_from_SC(input string id, input string m_name, output logic[63:0] val);
    import "DPI-C" context function  void tli_direct_access_set_lv64_to_SC(input logic[63:0] val, input string id, input string m_name);

    import "DPI" context function  string  tli_direct_access_get_string_from_SC(input string id, input string m_name);
    import "DPI" context function  void tli_direct_access_set_string_to_SC(input string val, input string id, input string m_name, input bit free_mem);


    // Provided get and set SV functions 
    function logic tli_get_logic(input string id, input string m_name = "");
        return tli_direct_access_get_logic_from_SC(id, m_name);
    endfunction
    function void tli_set_logic(input logic val, input string id, input string m_name = "");
         tli_direct_access_set_logic_to_SC(val, id, m_name);
    endfunction

    function longint unsigned tli_get_uint64(input string id, input string m_name = "");
        return tli_direct_access_get_uint64_from_SC(id, m_name);
    endfunction
    function void tli_set_uint64(input longint unsigned val, input string id, input string m_name = "");
         tli_direct_access_set_uint64_to_SC(val, id, m_name);
    endfunction

    function longint tli_get_int64(input string id, input string m_name = "");
        return tli_direct_access_get_int64_from_SC(id, m_name);
    endfunction
    function void tli_set_int64(input longint val, input string id, input string m_name = "");
         tli_direct_access_set_int64_to_SC(val, id, m_name);
    endfunction

    function logic[63:0] tli_get_logic64(input string id, input string m_name = "");
        logic[63:0] sc_lv64;
        tli_direct_access_get_lv64_from_SC(id, m_name, sc_lv64);
        return sc_lv64;
    endfunction
    function void tli_set_logic64(input logic[63:0] val, input string id, input string m_name = "");
         tli_direct_access_set_lv64_to_SC(val, id, m_name);
    endfunction

    function string tli_get_string(input string id, input string m_name = "");
        return tli_direct_access_get_string_from_SC(id, m_name);
    endfunction
    function void tli_set_string(input string val, input string id, input string m_name="", input bit free_mem=0);
         tli_direct_access_set_string_to_SC(val, id, m_name, free_mem);
    endfunction

endpackage

`endif
