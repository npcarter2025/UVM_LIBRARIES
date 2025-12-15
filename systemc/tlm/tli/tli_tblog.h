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

#ifndef TLI_TBLOG_H
#define TLI_TBLOG_H


// tblog class

#include "systemc_user.h" // namespace macros
#ifdef VCS_SYSTEMC
#include "vcs_cbug_streaming.h" // vcs_cbug_show_value_slice
#endif
#include "tli_type_tlmgp.h"  // implies: #include "tlm.h"

#if (__GNUC__ > 4) || ((__GNUC__ == 4) && (__GNUC_MINOR__ > 0))
// /fs/src/interfaces/vg_gnu_package/TD/linux/gcc-4.2.2_32-static/include/c++/4.2.2/tr1/type_traits
# include <tr1/type_traits>
#endif

#include <string>
#include <sstream>
#include <iostream>

void FileLineMgrTest();


namespace sc_snps {

extern class TBlog& tblog;

// log stream control
bool tblogon(bool flag = true);  // return previous state
inline bool tblogoff() { return tblogon(false); }


// Use this macro to encapsulate variables and values for logging
// (the global_mkVar(...) with file and line info is defined close to the
// end of this file.)
#define TBLOG_VAR(a) global_mkVar(#a, a, __FILE__, __LINE__)

struct EndToken {
    EndToken() : m_filename(0) , m_line(0) { }
    EndToken(const char* file, int line) : m_filename(file) , m_line(line) { }

    const char* const m_filename;
    const int         m_line;
};
extern EndToken end;
#define TBLOG_END sc_snps::EndToken(__FILE__, __LINE__)

// public interface to TBlog functionality:
class TBlog {
public:
    struct VarBase {
        VarBase() : m_filename(0), m_line(0) { }
        std::string     m_name;
        const char*     m_typeid;
        std::string     m_value;

        mutable int     m_eHfType;
        mutable int     m_nEncodingType;
        mutable int     m_NumBits;
        mutable bool    m_IsSigned;

        const char*     m_filename;  // no need to copy __FILE__ into a string object
        int             m_line;
    };

    //
    // operators for values
    //
    virtual TBlog& operator << (const char* v) = 0;
    virtual TBlog& operator << (std::string v) = 0;
    virtual TBlog& operator << (const TBlog::VarBase& v) = 0;

    //
    // token operator
    //
    virtual TBlog& operator << (const EndToken& end) = 0;
};


}; // namespace sc_snps


extern "C" int bf_max_array_size;

template <class T>
sc_snps::TBlog::VarBase global_mkVar(const std::string& name, const T& value)
{
#ifndef VCS_SYSTEMC
#if (__GNUC__ > 4) || ((__GNUC__ == 4) && (__GNUC_MINOR__ > 0))
    if (std::tr1::is_base_of<sc_interface, T>::value) {
        sc_snps::TBlog::VarBase v;
        v.m_name = name;
        v.m_typeid = "string";
        v.m_value = "unsupported";
        return v;
    }
#endif
#endif

    sc_snps::TBlog::VarBase v;
    v.m_name = name;
#ifdef VCS_SYSTEMC
    v.m_typeid = typeid(T).name();
    if (typeid(T) == typeid(double)
            || typeid(T) == typeid(float)
            || typeid(T) == typeid(long double)
       )
        v.m_value = sc_snps::vcs_cbug_show_value_slice(value, 'd', -1, 0, bf_max_array_size);
    else
        v.m_value = sc_snps::vcs_cbug_show_value_slice(value, 'b', -1, 0, bf_max_array_size);
#else
    v.m_typeid = "string";
    std::ostringstream oss;
    oss << value;
    v.m_value = oss.str();
#endif

    return v;
}

//
// Pointers
//
inline
sc_snps::TBlog::VarBase global_mkVar(const std::string& name, const char* value)
{
    if (!value)
        value = "<null>";
    return global_mkVar(name, std::string(value));
}

inline
sc_snps::TBlog::VarBase global_mkVar(const std::string& name, const signed char* value)
{
    return global_mkVar(name, (const char*)value);
}

inline
sc_snps::TBlog::VarBase global_mkVar(const std::string& name, const unsigned char* value)
{
    return global_mkVar(name, (const char*)value);
}

template <class T>
sc_snps::TBlog::VarBase global_mkVar(const std::string& name, const T* value)
{
    return global_mkVar(name, (long)value);
}

template <class T>
sc_snps::TBlog::VarBase global_mkVar(const std::string& name, T* value)
{
    return global_mkVar(name, (const T*)value);
}

//
// Ports, Signals
//
template <class T>
sc_snps::TBlog::VarBase global_mkVar(const std::string& name, const sc_core::sc_in<T>& value)
{
    return global_mkVar(name, value.read());
}

template <int W>
sc_snps::TBlog::VarBase global_mkVar(const std::string& name, const sc_core::sc_in_rv<W>& value)
{
    return global_mkVar(name, value.read());
}

inline
sc_snps::TBlog::VarBase global_mkVar(const std::string& name, const sc_core::sc_in_resolved& value)
{
    return global_mkVar(name, value.read());
}


template <class T>
sc_snps::TBlog::VarBase global_mkVar(const std::string& name, const sc_core::sc_inout<T>& value)
{
    return global_mkVar(name, value.read());
}

template <int W>
sc_snps::TBlog::VarBase global_mkVar(const std::string& name, const sc_core::sc_inout_rv<W>& value)
{
    return global_mkVar(name, value.read());
}

inline
sc_snps::TBlog::VarBase global_mkVar(const std::string& name, const sc_core::sc_inout_resolved& value)
{
    return global_mkVar(name, value.read());
}


template <class T>
sc_snps::TBlog::VarBase global_mkVar(const std::string& name, const sc_core::sc_out<T>& value)
{
    return global_mkVar(name, value.read());
}

template <int W>
sc_snps::TBlog::VarBase global_mkVar(const std::string& name, const sc_core::sc_out_rv<W>& value)
{
    return global_mkVar(name, value.read());
}

inline
sc_snps::TBlog::VarBase global_mkVar(const std::string& name, const sc_core::sc_out_resolved& value)
{
    return global_mkVar(name, value.read());
}


inline
sc_snps::TBlog::VarBase global_mkVar(const std::string& name, const sc_core::sc_in_clk& value)
{
    return global_mkVar(name, value.read());
}


template <class T>
sc_snps::TBlog::VarBase global_mkVar(const std::string& name, const sc_core::sc_signal<T>& value)
{
    return global_mkVar(name, value.read());
}

template <int W>
sc_snps::TBlog::VarBase global_mkVar(const std::string& name, const sc_core::sc_signal_rv<W>& value)
{
    return global_mkVar(name, value.read());
}

inline
sc_snps::TBlog::VarBase global_mkVar(const std::string& name, const sc_core::sc_signal_resolved& value)
{
    return global_mkVar(name, value.read());
}


inline
sc_snps::TBlog::VarBase global_mkVar(const std::string& name, const sc_core::sc_clock& value)
{
    return global_mkVar(name, value.read());
}


template <class T>
sc_snps::TBlog::VarBase global_mkVar(const std::string& name, const sc_core::sc_buffer<T>& value)
{
    return global_mkVar(name, value.read());
}


#ifdef RVM_SC_EVENT_H
//
// rvm_sc_event
// NOTE:  This definition is used if rvm_sc_event.h was #included
//        before this file.
//
//        Any change here MUST be duplicated to rvm_sc_event.h !
//
inline
sc_snps::TBlog::VarBase global_mkVar(const std::string& name, const sc_snps::rvm_sc_event& value)
{
    return global_mkVar(name, value.read());
}
#endif


#ifdef RVM_SC_SIG_H
//
// rvm_sc_sig
// NOTE:  This definition is used if rvm_sc_sig.h was #included
//        before this file.
//
//        Any change here MUST be duplicated to rvm_sc_sig.h !
//
template<class T>
inline
sc_snps::TBlog::VarBase global_mkVar(const std::string& name, const sc_snps::rvm_sc_sig<T>& value)
{
    return global_mkVar(name, value.read());
}
#endif


#ifdef RVM_SC_VAR_H
//
// rvm_sc_var
// NOTE:  This definition is used if rvm_sc_var.h was #included
//        before this file.
//
//        Any change here MUST be duplicated to rvm_sc_var.h !
//
template<class T>
inline
sc_snps::TBlog::VarBase global_mkVar(const std::string& name, const sc_snps::rvm_sc_var<T>& value)
{
    return global_mkVar(name, value.read());
}
#endif

//
// tlm::tlm_generic_payload
//
// Note:  You may use this as an inspiration on how to support your own data structures.
//
template <>
inline
sc_snps::TBlog::VarBase global_mkVar(const std::string& name, const tlm::tlm_generic_payload& value)
{
    const char* commands[3] = { "RD", "WR", "IGN" };

    sc_snps::tblog << global_mkVar(name + ".m_address", value.get_address());
    sc_snps::tblog << global_mkVar(name + ".m_command", commands[value.get_command() % 3]);
    // sc_snps::tblog << global_mkVar(name + ".m_data", value.get_data());
    sc_snps::tblog << global_mkVar(name + ".m_length", value.get_data_length());
    sc_snps::tblog << global_mkVar(name + ".m_response_status", value.get_response_string());
    sc_snps::tblog << global_mkVar(name + ".m_dmi", value.is_dmi_allowed());
    // sc_snps::tblog << global_mkVar(name + ".m_byte_enable", value.get_byte_enable_ptr());
    sc_snps::tblog << global_mkVar(name + ".m_byte_enable_length", value.get_byte_enable_length());
    sc_snps::tblog << global_mkVar(name + ".m_streaming_width", value.get_streaming_width());

    sc_snps::TBlog::VarBase v;  // return uninitialized place holder; empty m_name is the flag
    return v;
}


// insert file, line, without changing the signature of
// global_mkVar(name, type)
template <class T>
sc_snps::TBlog::VarBase global_mkVar(const std::string& name, const T& value,
                                     const char* file, int line)
{
    sc_snps::TBlog::VarBase v = global_mkVar(name, value);
    v.m_filename = file;
    v.m_line = line;
    return v;
}


template <class T>
inline
sc_snps::TBlog& operator << (sc_snps::TBlog& tbl, const T& value)
{
    std::ostringstream oss;
    oss << value;
    tbl.operator << (oss.str());
    return tbl;
}


template <>
inline
sc_snps::TBlog& operator << (sc_snps::TBlog& tbl, const sc_snps::TBlog::VarBase& value)
{
    tbl.operator << (value);
    return tbl;
}


template <>
inline
sc_snps::TBlog& operator << (sc_snps::TBlog& tbl, const sc_snps::EndToken& value)
{
    tbl.operator << (value);
    return tbl;
}


#endif  //ifndef TLI_TBLOG_H
#endif  //ifndef NON_VCS

