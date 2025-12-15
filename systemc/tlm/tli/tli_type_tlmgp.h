/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/

#ifndef TLI_TYPE_TLMGP_H
#define TLI_TYPE_TLMGP_H

#include "tlm.h"


// -------------------------------------------------------------------------------
//
// tli_type_tlmgp: TLI debug support for tlmgp = TLM generic payload
//
// (1) Operator "<<" for tlm::tlm_generic_payload : print tlmgp object either in
//   short form (default) as a single line or in long form as a multi-line output.
//
//   Examples:
//   --------------
//   #include <tli_type_tlmgp.h>
//   ...
//   tlmg:generic_payload gp;
//   ...
//   cout << "Test1: " << gp << std::endl
//   
//   ==> produces 
//   Test1: WR  INCPL len=260 adr=0x72712704b7ccc7f4: 00 00 00 01 .. 80 00 81
//  
//   --------------
//   cout << "Test2: " 
//        << sc_snps::tlmgp_format(sc_snps::tlmgp_format::verbose)
//        << gp;
//  
//   ==> produces
//   command:                TLM_WRITE_COMMAND
//   response_status:        TLM_INCOMPLETE_RESPONSE
//   length:                 260 bytes
//   dmi:                    0
//   address:                0x72712704b7ccc7f4
//   data:
//     [  0] 0x72712704b7ccc7f4:  0000 0001 0002 0003 0004 0005 0006 0007
//     [ 16] 0x72712704b7ccc804:  0008 0009 000a 000b 000c 000d 000e 000f
//     [ 32] 0x72712704b7ccc814:  0010 0011 0012 0013 0014 0015 0016 0017
//     [ 48] 0x72712704b7ccc824:  0018 0019 001a 001b 001c 001d 001e 001f
//        ...       ...             ...
//     [192] 0x72712704b7ccc8b4:  0060 0061 0062 0063 0064 0065 0066 0067
//     [208] 0x72712704b7ccc8c4:  0068 0069 006a 006b 006c 006d 006e 006f
//     [224] 0x72712704b7ccc8d4:  0070 0071 0072 0073 0074 0075 0076 0077
//     [240] 0x72712704b7ccc8e4:  0078 0079 007a 007b 007c 007d 007e 007f
//     [256] 0x72712704b7ccc8f4:  0080 0081
//   byte_enable:            0 bytes
//   streaming_width:        260 bytes
//   reference count:        0
//   memory manager used:    no
//   
//   
// (2) API for gdb or other debuggers: vcs_tli_show_value_tlmgp( tlm::tlm_generic_payload* gp )
//
//   Return tlmgp as 1-line string, e.g. "WR  INCPL len=1032 adr=0xe8bc6cbd03dd9b1a: 00 00 00 01 .. 02 02 03"
//
//   The primary use of this function is to be called from the debugger.
//   Do not free this string. String remain valid only until next call of this function.
//
//
// (3) Pretty-print API for SV :
//
//   tlmgp::pprint()                  
//      Return string in short (1-line) format, identical to (1)
//
//   tlmgp::psdisplay(string prefix)  
//      Same as tlmgp::pprint() but with additional prefix and numbers for 
//      stream/scenario/data IDs.
//
//   tlmgp::tblog(string prefix)
//      Print transaction into $tblog / VPD  
//
//   Example: 
//      tlmgp gp = new;
//      gp.randomize();
//      $display( gp.pprint() );
//   ==> WR  INCPL len=1032 adr=0xe8bc6cbd03dd9b1a: 00 00 00 01 .. 02 02 03
//
//      $display( gp.psdisplay("Test SV: ") );
//   ==> Test SV: #0.1.1: WR  INCPL len=1032 adr=0xe8bc6cbd03dd9b1a: 00 00 00 01 .. 02 02 03
//
//      gp.tblog("Trans completed");
//   ==> transactions window of DVE:
//         Trans complated
//         WR  INCPL len=1032 adr=0xe8bc6cbd03dd9b1a: 00 00 00 01 .. 02 02 03
//         #0.1.1
//         <SV call stack>
//         <variables on tlmgp: m_command, m_response_status, ...>
// -------------------------------------------------------------------------------

//
// Operator "<<" for tlm::tlm_generic_payload
//
std::ostream& operator<< (std::ostream&, tlm::tlm_command );
std::ostream& operator<< (std::ostream&, tlm::tlm_response_status );
std::ostream& operator<< (std::ostream&, const tlm::tlm_generic_payload&);


namespace sc_snps {
    //
    // Formatting of pretty-print for tlmgp (TLM generic payload)
    //
    class tlmgp_format {
    public:
        tlmgp_format(int flags) : m_flags(flags) {}

    public:
        // Formatting flags:
        // verbose  0: print one line, >0: multiple lines
        static int verbose;   

        // Return default setting
        static int deflt();

        // Return current setting
        int get() const { return m_flags; }
    private:
        int m_flags;
    };
} // namespace sc_snps

std::ostream& operator<< (std::ostream&, sc_snps::tlmgp_format);


//
// gdb interface for tlm::tlm_generic_payload : 
//
// Function vcs_tli_show_value_tlmgp(gp) can be called by gdb
// and produces the some output as operator "<<".
//
// Life time of returned char* is valid only until next call 
// of this function. Do not free this string.
//

extern "C" const char* vcs_tli_show_value_tlmgp( const tlm::tlm_generic_payload* gp );

//
// internal hook to make sure that this object file is already linked into simv
//

#ifndef TLI_TYPE_TLMGP_LINK_HOOK
#define TLI_TYPE_TLMGP_LINK_HOOK
static bool tli_type_tlmgp_link_hook = (void*)vcs_tli_show_value_tlmgp < (void*)&tli_type_tlmgp_link_hook;
#endif






#endif
