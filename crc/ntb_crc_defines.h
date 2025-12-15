/****************************************************************************
 *
 * Copyright (C) 2004 Synopsys, Inc. All Rights Reserved.
 * All Rights Reserved. Used with Permission.
 *
 * Native Testbench support for the Open Vera "vera_crc" function
 *
 * This file contains definitions of symbols used in the implementation of
 * the C functions that are imported through DPI in the Open Vera design
 * that use vera_crc
 *
 ****************************************************************************/

#ifndef LIB_NTB_CRC_DEFINES_H
#define LIB_NTB_CRC_DEFINES_H

#ifndef NULL
#define NULL 0
#endif

/* define a 64 bit integer type */
#ifdef LONG_PTR_64      /* ALPHA_64 and SOL_64 */
/*
 * On Alpha-64 "long" is 8 bytes and "long long" is 8 bytes.
 * On sparc-32 (Solaris), "long" is 4 bytes and "long long" is 8 bytes.
 * On sparc-64 (Solaris), "long" is 8 bytes and "long long" is 8 bytes.
 */

typedef long                    NTB_int64;
typedef unsigned long           NTB_uint64;

#elif WIN32
typedef __int64                 NTB_int64;
typedef unsigned __int64        NTB_uint64;
#else
typedef long long               NTB_int64;
typedef unsigned long long      NTB_uint64;
#endif


#define NTB_NUM_GROUPS(size)  (((size)+31)>>5)

typedef    struct   _NTB_data                NTB_data;

/*
* Define 32-bit integer (signed and unsigned)
 */
typedef int           NTB_VI_int;
typedef unsigned int  NTB_VI_uint;

/*
* Vector and bit format.  (Same encoding as Verilog PLI):
 *    ab:  00 => 0    10 => 1    01 => Z    11 => X
 */

typedef struct
{
    NTB_VI_uint     aval;
    NTB_VI_uint     bval;
} NTB_VI_VecVal;

typedef NTB_VI_VecVal  ntb_s_vecval;

typedef enum _NTB_sub_data_type
{
    SUB_SINGLE=0,           /* non-array */
    SUB_ARRAY,              /* array */
    SUB_ASSOC_ARRAY,        /* associative array */
} NTB_sub_data_type;


struct _NTB_data
{
    int sub_type : 8; /* whether scalar, array, or assoc. */
    int for_rent : 24; /* initialize explicitly to keep purify happy */
    int expr_ngroups : 15; /* no of groups in expression value */
    int expr_vec_size : 17; /* no of bits in expression value */
    ntb_s_vecval *expr_value_p;  /* pointer to expression value */
};

/* 32 bits all set to 1 */
#define NTB_ALL_SET ((NTB_VI_uint) 0xffffffff)

/* rightmost "size" bits are 1's */
extern unsigned int ntb_gen_bit_mask[];
extern void     ntb_vera_crc (NTB_data **crc_stream, int order,
                              NTB_data *input_stream, int index1_hi, int index1_lo, int index2_hi,
                              int index2_lo, NTB_data *init_crc, NTB_data *poly, NTB_data *xor_out,
                              int reflect_out, int reflect_in, int *array_size, int swap_bytes);
extern void     dealloc_NTB_data(NTB_data *vd);

#define NTB_GENMASK(size)   ntb_gen_bit_mask[(size)&31]

#endif  /* NTB_VERA_CRC_DEFINES_H */
