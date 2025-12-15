/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/

#include <sstream>
#include "tli_type_tlmgp.h"


// -------------------------------------------------------------------------------
//
// tli_type_tlmgp: TLI debug support for tlmgp = TLM generic payload
//
// See file tli_type_tlmgp.h for full comments.
//
// -------------------------------------------------------------------------------

namespace sc_snps {
    // 0: print one line, <>0: multiple lines
    int tlmgp_format::verbose = 1;   

    int tlmgp_format::deflt()
    {
        // default: all special flags off
        // - one line
        return 0;  
    }

    static int tli_type_tlmgp_format = tlmgp_format::deflt();

} // namespace sc_snps


std::ostream& operator<< (std::ostream& S, const sc_snps::tlmgp_format F)
{
    sc_snps::tli_type_tlmgp_format = F.get();
    return S;
}

static bool verbose()
{
    using namespace sc_snps;
    return (tli_type_tlmgp_format & tlmgp_format::verbose) != 0;
}

std::ostream&  operator<< (std::ostream& S, tlm::tlm_command cmd)
{
    switch(cmd) {
    case tlm::TLM_READ_COMMAND: 
        S << (verbose() ? "TLM_READ_COMMAND" : "RD "); break;
    case tlm::TLM_WRITE_COMMAND:
        S << (verbose() ? "TLM_WRITE_COMMAND" : "WR "); break;
    case tlm::TLM_IGNORE_COMMAND:
        S << (verbose() ? "TLM_IGNORE_COMMAND" : "IGN"); break;
    default:
        S << (int)cmd << "=UNKNOWN";
    }
    return S;
}

std::ostream& operator<< (std::ostream& S, tlm::tlm_response_status stat)
{
    switch(stat) {
    case tlm::TLM_OK_RESPONSE:            
        S << (verbose() ? "TLM_OK_RESPONSE"                : "OK   ");break;
    case tlm::TLM_INCOMPLETE_RESPONSE:    
        S << (verbose() ? "TLM_INCOMPLETE_RESPONSE"        : "INCPL");break;
    case tlm::TLM_GENERIC_ERROR_RESPONSE: 
        S << (verbose() ? "TLM_GENERIC_ERROR_RESPONSE"     : "E_GEN");break;
    case tlm::TLM_ADDRESS_ERROR_RESPONSE: 
        S << (verbose() ? "TLM_ADDRESS_ERROR_RESPONSE"     : "E_ADR");break;
    case tlm::TLM_COMMAND_ERROR_RESPONSE: 
        S << (verbose() ? "TLM_COMMAND_ERROR_RESPONSE"     : "E_CMD");break;
    case tlm::TLM_BURST_ERROR_RESPONSE:   
        S << (verbose() ? "TLM_BURST_ERROR_RESPONSE"       : "E_BUR");break;
    case tlm::TLM_BYTE_ENABLE_ERROR_RESPONSE: 
        S << (verbose() ? "TLM_BYTE_ENABLE_ERROR_RESPONSE" : "E_BYT");break;
    default:
        S << (int)stat << "=UNKNOWN"; break;
    }
    return S;
}

static void print_hex16(std::ostream& S, sc_dt::uint64 val)
{
    S << "0x";
    S.width(16);
    S.fill('0');
    S << std::hex << val;
    S.unsetf(std::ios::showbase);
}

// Example:
std::ostream& operator<< (std::ostream& S, const tlm::tlm_generic_payload &gp)
{
    using namespace std;

    bool verb = verbose();
    ios::fmtflags old_flags = S.flags();
    unsigned int len = gp.get_data_length();
    unsigned char* ptr = gp.get_data_ptr();
    
    if (verb)
        S << "command:\t\t" << gp.get_command() << "\n";
    else
        S << gp.get_command();

    if (verb)
        S << "response_status:\t" << gp.get_response_status() << "\n";
    else
        S << " " << gp.get_response_status();

    if (verb) {
        S << "length:\t\t\t" << gp.get_data_length() << " bytes\n";
    } else {
        S << " len=";
        S.width(2);
        S.fill(' ');
        S << dec << len;
    }

    if (verb) {
        S << "dmi:\t\t\t" << gp.is_dmi_allowed() << "\n";
    } else {
        if (gp.is_dmi_allowed())
            S << " dmi=1";
    }

    S << (verb ? "address:\t\t" : " adr=");
    print_hex16( S, gp.get_address() );
    S << (verb ? "\n" : ":");

    unsigned int max = verb ? 16*8 : 8; // FIXME L make limit configurable
    unsigned int limit = len<=max ? 1<<30/*never*/ : max/2;
    int column = 15;
    if (verb)
        S << "data:";
    for (unsigned int i=0; i<len; i++) {
        if (++column >= 16 && verb) {
            column=0;
            S << "\n";
            if ( (i+1) >= limit ) {
                S << "   ...       ...             ...\n";
                i += (len - 2*limit) & ~0xf;
                limit  = 1<<30; // reach limit just once
            }
            S << "  [" << dec;
            S.width(4);
            S.fill(' ');
            S << i << "] ";
            print_hex16( S, gp.get_address()+i );
            S << ": ";
        }
        if (verb) {
            // verbose: 1234 5678 ...
            if ((i & 0x1)==0)
                S << " ";
        } else {
            // single line: 12 34 56 78 ...
            S << " ";
        }
        S << hex;
        S.width(2);
        S.fill('0');
        S << (unsigned int)(ptr[i]);

        if (verb) {
            // insertion of "..." already done above
        } else {
            if ( (i+1)==limit ) {
                S << " ..";
                i = len-limit;
            }
        }
    }
    if (verb) {
        S << "\n";
    }

    if (verb) {
        tlm::tlm_generic_payload* gpx = const_cast<tlm::tlm_generic_payload*>(&gp);
        S << "byte_enable:\t\t"
          << dec << gp.get_byte_enable_length()
          << " bytes\n";
        S << "streaming_width:\t"
          << gp.get_streaming_width()
          << " bytes\n";
        S << "reference count:\t"
          << gpx->get_ref_count() << "\n";
        S << "memory manager used:\t"
          << (gpx->has_mm() ? "yes" : "no") << "\n";
    }

    S.flags( old_flags );
    sc_snps::tli_type_tlmgp_format = sc_snps::tlmgp_format::deflt();
    return S;
}

//
// Return tlmgp as 1-line string, e.g. "WR  INCPL len=1032 adr=0xe8bc6cbd03dd9b1a: 00 00 00 01 .. 02 02 03"
//
// The primary use of this function is to be called from the debugger.
// Do not free this string. String remain valid only until next call of this function.
//
extern "C"
const char* vcs_tli_show_value_tlmgp( const tlm::tlm_generic_payload* gp )
{
    static std::string str_val;
    std::stringstream sstr;
    sstr << *gp;
    str_val = sstr.str();
    return str_val.c_str();
}

