/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/

#ifndef TLI_DIRECTACCESSCODE_H
#define TLI_DIRECTACCESSCODE_H
#include "cosim/bf/hdl_connect_v.h"
#include "svdpi.h"
#include <string>
#include <vector>
#include <map>

static sc_dt::sc_int<64>  tli_global_sc_int_64;
static sc_dt::sc_uint<64> tli_global_sc_uint_64;

extern "C" {
void vcsMsgReportNoSource1(const char *code,
                           const char *arg0);
void vcsMsgReportNoSource2(const char *code,
                 const char *arg0, const char *arg1);
void vcsMsgReportNoSource3(const char *code,
                 const char *arg0, const char *arg1, const char *arg2);
void vcsMsgReportNoSource5(const char *code, 
                 const char *arg0, const char *arg1, const char *arg2,
                 const char* arg3, const char* arg4);
}  // end extern "C"

void tli_global_copy_sv_to_accvec(svBitVec32* sv, t_acc_vecval* acc, int bitlen);
void tli_global_copy_accvec_to_sv(t_acc_vecval* acc, svBitVec32* sv,int bitlen);
void tli_global_copy_sv_to_accvec(svLogicVec32* sv, t_acc_vecval* acc, int bitlen);
void tli_global_copy_accvec_to_sv(t_acc_vecval* acc, svLogicVec32* sv,int bitlen);

svLogic tli_global_sc2sv_cast(sc_logic ll);
sc_logic tli_global_sv2sc_cast(svLogic ll);

struct tli_table {
    const char* mMember;
    const char* mType;
    size_t mOffset;

    unsigned long long (*getUInt64Function)(void*, unsigned long, size_t);
    void (*setUInt64Function)(unsigned long long, unsigned long, size_t);
    long long (*getInt64Function)(void*, unsigned long, size_t);
    void (*setInt64Function)(long long, unsigned long, size_t);

    unsigned long long (*getUbv64_lv64Function)(void*, unsigned long, size_t);
    void (*setUbv64_lv64Function)(void*, unsigned long long, unsigned long, size_t);
    long long (*getbv64_lv64Function)(void*,  unsigned long, size_t);
    void (*setbv64_lv64Function)(void*, long long, unsigned long, size_t);

    const char* (*getStringFunction)(unsigned long, size_t);
    void (*setStringFunction)(const char*, bool, unsigned long, size_t);
};


typedef struct class_member_type_offset
{
    std::string mName;
    std::string mType;
    size_t offset;

    unsigned long long (*getUInt64Function)(void*, unsigned long, size_t);
    void (*setUInt64Function)(unsigned long long, unsigned long, size_t);
    long long (*getInt64Function)(void*, unsigned long, size_t);
    void (*setInt64Function)(long long, unsigned long, size_t);

    unsigned long long (*getUbv64_lv64Function)(void*, unsigned long, size_t);
    void (*setUbv64_lv64Function)(void*, unsigned long long, unsigned long, size_t);
    long long (*getbv64_lv64Function)(void*, unsigned long, size_t);
    void (*setbv64_lv64Function)(void*, long long, unsigned long, size_t);

    const char* (*getStringFunction)(unsigned long, size_t);
    void (*setStringFunction)(const char*, bool, unsigned long, size_t);
} class_member_type_offset;

typedef  std::vector<class_member_type_offset*> class_infoList;
typedef  std::map<std::string, class_infoList*> global_class_info_table ;
typedef  std::map<std::string, void* (*) (sc_object*)> global_fct_ptr_hash_table;

void tli_global_da_register(const char*, void* (*) (sc_object*) );
void tli_global_da_register(const char* cName, tli_table tab[], int nElems);

// input:  id, instance path to the member
// output: startA, startAdress of member 
// return value is the classInfo struct for requested class and member specified with the instance path in id.       
class_member_type_offset*  tli_global_da_get_memberInfo(const char* id, unsigned long *startA);

//  declaration of provided get-functions
//  sc_lv and sc_bv (sc_int/sc_uint, sc_bigint/sc_biguint) are generated
long long  tli_global_da_get_schar(void*, unsigned long startA,  size_t offset);
long long  tli_global_da_get_short(void*, unsigned long startA,  size_t offset);
long long  tli_global_da_get_int(void*, unsigned long startA,  size_t offset);
long long  tli_global_da_get_long(void*, unsigned long startA, size_t offset);
long long  tli_global_da_get_long_long(void*, unsigned long startA, size_t offset);

unsigned long long  tli_global_da_get_char(void*, unsigned long startA, size_t offset);
unsigned long long  tli_global_da_get_uchar(void*, unsigned long startA, size_t offset);
unsigned long long  tli_global_da_get_ushort(void*, unsigned long startA, size_t offset);
unsigned long long  tli_global_da_get_uint(void*, unsigned long startA, size_t offset);
unsigned long long  tli_global_da_get_ulong(void*, unsigned long startA, size_t offset);
unsigned long long  tli_global_da_get_ulong_long(void*, unsigned long startA, size_t offset);

const char* tli_global_da_get_string_from_string(unsigned long startA, size_t offset);
const char* tli_global_da_get_string_from_char_ptr(unsigned long startA, size_t offset);

//  declaration of provided set-functions
//  sc_lv and sc_bv (sc_int/sc_uint, sc_bigint/sc_biguint) are generated
void tli_global_da_set_schar(long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_short(long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_int(long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_long(long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_long_long(long long newVal, unsigned long startA, size_t offset);

void tli_global_da_set_char(unsigned long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_uchar(unsigned long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_ushort(unsigned long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_uint(unsigned long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_ulong(unsigned long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_ulong_long(unsigned long long newVal, unsigned long startA, size_t offset);

void tli_global_da_set_string_to_string(const char* newVal, bool freemem, unsigned long startA, size_t offset);
void tli_global_da_set_string_to_char_ptr(const char* newVal, bool free_mem, unsigned long startA, size_t offset);

// declaration of provided set-function for sc_signal
void tli_global_da_set_sc_sig_schar(long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_sc_sig_short(long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_sc_sig_int(long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_sc_sig_long(long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_sc_sig_long_long(long long newVal, unsigned long startA, size_t offset);

void tli_global_da_set_sc_sig_char(unsigned long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_sc_sig_uchar(unsigned long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_sc_sig_ushort(unsigned long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_sc_sig_uint(unsigned long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_sc_sig_ulong(unsigned long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_sc_sig_ulong_long(unsigned long long newVal, unsigned long startA, size_t offset);

// declaration of provided get-function for sc_signal
long long  tli_global_da_get_sc_sig_schar(void*, unsigned long startA,  size_t offset);
long long  tli_global_da_get_sc_sig_short(void*, unsigned long startA,  size_t offset);
long long  tli_global_da_get_sc_sig_int(void*, unsigned long startA,  size_t offset);
long long  tli_global_da_get_sc_sig_long(void*, unsigned long startA, size_t offset);
long long  tli_global_da_get_sc_sig_long_long(void*, unsigned long startA, size_t offset);

unsigned long long  tli_global_da_get_sc_sig_char(void*, unsigned long startA, size_t offset);
unsigned long long  tli_global_da_get_sc_sig_uchar(void*, unsigned long startA, size_t offset);
unsigned long long  tli_global_da_get_sc_sig_ushort(void*, unsigned long startA, size_t offset);
unsigned long long  tli_global_da_get_sc_sig_uint(void*, unsigned long startA, size_t offset);
unsigned long long  tli_global_da_get_sc_sig_ulong(void*, unsigned long startA, size_t offset);
unsigned long long  tli_global_da_get_sc_sig_ulong_long(void*, unsigned long startA, size_t offset);
// declaration of provided set-function for sc_in
void tli_global_da_set_sc_in_schar(long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_sc_in_short(long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_sc_in_int(long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_sc_in_long(long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_sc_in_long_long(long long newVal, unsigned long startA, size_t offset);

void tli_global_da_set_sc_in_char(unsigned long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_sc_in_uchar(unsigned long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_sc_in_ushort(unsigned long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_sc_in_uint(unsigned long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_sc_in_ulong(unsigned long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_sc_in_ulong_long(unsigned long long newVal, unsigned long startA, size_t offset);

// declaration of provided get-function for sc_in
long long  tli_global_da_get_sc_in_schar(void*, unsigned long startA,  size_t offset);
long long  tli_global_da_get_sc_in_short(void*, unsigned long startA,  size_t offset);
long long  tli_global_da_get_sc_in_int(void*, unsigned long startA,  size_t offset);
long long  tli_global_da_get_sc_in_long(void*, unsigned long startA, size_t offset);
long long  tli_global_da_get_sc_in_long_long(void*, unsigned long startA, size_t offset);

unsigned long long  tli_global_da_get_sc_in_char(void*, unsigned long startA, size_t offset);
unsigned long long  tli_global_da_get_sc_in_uchar(void*, unsigned long startA, size_t offset);
unsigned long long  tli_global_da_get_sc_in_ushort(void*, unsigned long startA, size_t offset);
unsigned long long  tli_global_da_get_sc_in_uint(void*, unsigned long startA, size_t offset);
unsigned long long  tli_global_da_get_sc_in_ulong(void*, unsigned long startA, size_t offset);
unsigned long long  tli_global_da_get_sc_in_ulong_long(void*, unsigned long startA, size_t offset);
// declaration of provided set-function for sc_out
void tli_global_da_set_sc_out_schar(long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_sc_out_short(long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_sc_out_int(long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_sc_out_long(long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_sc_out_long_long(long long newVal, unsigned long startA, size_t offset);

void tli_global_da_set_sc_out_char(unsigned long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_sc_out_uchar(unsigned long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_sc_out_ushort(unsigned long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_sc_out_uint(unsigned long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_sc_out_ulong(unsigned long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_sc_out_ulong_long(unsigned long long newVal, unsigned long startA, size_t offset);

// declaration of provided get-function for sc_out
long long  tli_global_da_get_sc_out_schar(void*, unsigned long startA,  size_t offset);
long long  tli_global_da_get_sc_out_short(void*, unsigned long startA,  size_t offset);
long long  tli_global_da_get_sc_out_int(void*, unsigned long startA,  size_t offset);
long long  tli_global_da_get_sc_out_long(void*, unsigned long startA, size_t offset);
long long  tli_global_da_get_sc_out_long_long(void*, unsigned long startA, size_t offset);

unsigned long long  tli_global_da_get_sc_out_char(void*, unsigned long startA, size_t offset);
unsigned long long  tli_global_da_get_sc_out_uchar(void*, unsigned long startA, size_t offset);
unsigned long long  tli_global_da_get_sc_out_ushort(void*, unsigned long startA, size_t offset);
unsigned long long  tli_global_da_get_sc_out_uint(void*, unsigned long startA, size_t offset);
unsigned long long  tli_global_da_get_sc_out_ulong(void*, unsigned long startA, size_t offset);
unsigned long long  tli_global_da_get_sc_out_ulong_long(void*, unsigned long startA, size_t offset);
// declaration of provided set-function for sc_inout
void tli_global_da_set_sc_inout_schar(long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_sc_inout_short(long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_sc_inout_int(long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_sc_inout_long(long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_sc_inout_long_long(long long newVal, unsigned long startA, size_t offset);

void tli_global_da_set_sc_inout_char(unsigned long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_sc_inout_uchar(unsigned long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_sc_inout_ushort(unsigned long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_sc_inout_uint(unsigned long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_sc_inout_ulong(unsigned long long newVal, unsigned long startA, size_t offset);
void tli_global_da_set_sc_inout_ulong_long(unsigned long long newVal, unsigned long startA, size_t offset);

// declaration of provided get-function for sc_inout
long long  tli_global_da_get_sc_inout_schar(void*, unsigned long startA,  size_t offset);
long long  tli_global_da_get_sc_inout_short(void*, unsigned long startA,  size_t offset);
long long  tli_global_da_get_sc_inout_int(void*, unsigned long startA,  size_t offset);
long long  tli_global_da_get_sc_inout_long(void*, unsigned long startA, size_t offset);
long long  tli_global_da_get_sc_inout_long_long(void*, unsigned long startA, size_t offset);

unsigned long long  tli_global_da_sc_get_inout_char(void*, unsigned long startA, size_t offset);
unsigned long long  tli_global_da_sc_get_inout_uchar(void*, unsigned long startA, size_t offset);
unsigned long long  tli_global_da_sc_get_inout_ushort(void*, unsigned long startA, size_t offset);
unsigned long long  tli_global_da_sc_get_inout_uint(void*, unsigned long startA, size_t offset);
unsigned long long  tli_global_da_sc_get_inout_ulong(void*, unsigned long startA, size_t offset);
unsigned long long  tli_global_da_sc_get_inout_ulong_long(void*, unsigned long startA, size_t offset);
#endif
