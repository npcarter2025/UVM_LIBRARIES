/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/

#ifndef NON_VCS

#ifndef TLI_MSGLOG_H
#define TLI_MSGLOG_H


#include "tli_tblog.h" // TBlog::VarBase


namespace sc_snps {

extern class MSGlog& msglog;

// log stream control
bool msglogon(bool flag = true);  // return previous state
inline bool msglogoff() { return msglogon(false); }

enum E_MSG_T {
    FAILURE = 0x0001,
    NOTE = 0x0002,
    DEBUG = 0x0004,
    REPORT = 0x0008,
    NOTIFY  = 0x0010,
    TIMING  = 0x0020,
    XHANDLING =0x0040,
    XACTION = 0x0080,
    PROTOCOL = 0x0100,
    COMMAND = 0x0200,
    CYCLE = 0x0400
} ; // Type (need prefix/suffix to avoid clash with user vars ...)

enum E_MSG_S {
    FATAL = 0x0001,
    ERROR = 0x0002,
    WARNING = 0x0004,
    NORMAL = 0x0008,
    TRACE = 0x0010,
    DEBUGS = 0x0020, // watch out, E_MSG_T has DEBUG
    VERBOSE = 0x0040,
    HIDDEN = 0x0080,
    IGNORE = 0x0100
}; // Severity (need prefix/suffix to avoid clash with user vars ...)

enum E_MSG_R {
    START = 0x0001,  // self-relation -- ignore the relation target arg
    FINISH = 0x0002, // self-relation -- ignore the relation target arg
    PRED = 0x0004,
    SUCC = 0x0008,
    SUB = 0x0010,    // sub-part of txn name
    PARENT = 0x0020,
    CHILD = 0x0040,
    XTEND = 0x0080,  // extends txn -- self-relation -- ignore the relation target arg
    USER = 0x0100    // USER RELATION
} ; // Relation (need prefix/suffix to avoid clash with user vars ...)


// Use this macro to encapsulate variables and values for logging
// (the global_mkMsgVar(...) with file and line info is defined close to the
// end of this file.)
#define MSGLOG_VAR(a) global_mkMsgVar(#a, a, __FILE__, __LINE__)

#define MSGLOG_END TBLOG_END

// public interface to MSGlog functionality:
class MSGlog {
public:
    //
    // operators for values
    //
    virtual MSGlog& operator << (const char* v) = 0;
    virtual MSGlog& operator << (std::string v) = 0;
    virtual MSGlog& operator << (const TBlog::VarBase& v) = 0;

    //
    // token operators
    //
    virtual MSGlog& operator << (const /* MSG_T:: */ E_MSG_T& msgtype) = 0;
    virtual MSGlog& operator << (const /* MSG_S:: */ E_MSG_S& severity) = 0;
    virtual MSGlog& operator << (const /* MSG_R:: */ E_MSG_R& relation) = 0;
    virtual MSGlog& operator << (const EndToken& end) = 0;
};


}; // namespace sc_snps


extern int bf_max_array_size;

template <class T>
sc_snps::TBlog::VarBase global_mkMsgVar(const std::string& name, const T& value)
{
    return global_mkVar(name, value);
}

inline
sc_snps::TBlog::VarBase global_mkMsgVar(const std::string& name, const char* value)
{
    if (!value)
        value = "<null>";
    return global_mkVar(name, std::string(value));
}

template <>
inline
sc_snps::TBlog::VarBase global_mkMsgVar(const std::string& name, const tlm::tlm_generic_payload& value)
{
    const char* commands[3] = { "RD", "WR", "IGN" };

    sc_snps::msglog << global_mkVar(name + ".m_address", value.get_address());
    sc_snps::msglog << global_mkVar(name + ".m_command", commands[value.get_command() % 3]);
    // sc_snps::msglog << global_mkVar(name + ".m_data", value.get_data());
    sc_snps::msglog << global_mkVar(name + ".m_length", value.get_data_length());
    sc_snps::msglog << global_mkVar(name + ".m_response_status", value.get_response_string());
    sc_snps::msglog << global_mkVar(name + ".m_dmi", value.is_dmi_allowed());
    // sc_snps::msglog << global_mkVar(name + ".m_byte_enable", value.get_byte_enable_ptr());
    sc_snps::msglog << global_mkVar(name + ".m_byte_enable_length", value.get_byte_enable_length());
    sc_snps::msglog << global_mkVar(name + ".m_streaming_width", value.get_streaming_width());

    sc_snps::TBlog::VarBase v;  // return uninitialized place holder; empty m_name is the flag
    return v;
}


// insert file, line, without changing the signature of
// global_mkMsgVar(name, type)
template <class T>
sc_snps::TBlog::VarBase global_mkMsgVar(const std::string& name, const T& value,
                                        const char* file, int line)
{
    sc_snps::TBlog::VarBase v = global_mkMsgVar(name, value);
    v.m_filename = file;
    v.m_line = line;
    return v;
}


template <class T>
inline
sc_snps::MSGlog& operator << (sc_snps::MSGlog& tbl, const T& value)
{
    std::ostringstream oss;
    oss << value;
    tbl.operator << (oss.str());
    return tbl;
}


template <>
inline
sc_snps::MSGlog& operator << (sc_snps::MSGlog& tbl, const sc_snps::TBlog::VarBase& value)
{
    tbl.operator << (value);
    return tbl;
}


template <>
inline
sc_snps::MSGlog& operator << (sc_snps::MSGlog& tbl, const sc_snps::EndToken& value)
{
    tbl.operator << (value);
    return tbl;
}


#endif  //ifndef TLI_MSGLOG_H
#endif  //ifndef NON_VCS

