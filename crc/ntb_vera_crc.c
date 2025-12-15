/****************************************************************************
 *
 * Copyright (C) 2004 Synopsys, Inc. All Rights Reserved.
 * All Rights Reserved. Used with Permission.
 *
 * Native Testbench support for the Open Vera "vera_crc" function
 *
 * This file contains the the implementation of the CRC algorithm
 *
 * The file will be compiled through DPI with all the NTB designs that use
 * the vera_crc function
 *
 * Standard CRC Polynomials
 *
 *  CRC-8:        1_0000_0111
 *
 *  CRC-10:       110_0011_0011
 *
 *  CRC-12:       1_1000_0000_1111
 *
 *  CRC-16/CCITT: 0001_0000_0010_0001
 *
 *  CRC-16/ARC:   1000_0000_0000_0101
 *
 *  CRC-X.25:     0001_0000_0010_0001 (CRC-CCITT) (XMODEM)
 *
 *  CRC-32:       0000_0100_1100_0001_0001_1101_1011_0111 (Ethernet or Standard)
 *
 *  CRC-64:       1110_0101_0100_0011_0010_0111_1001_0111
 *                0110_0101_1001_0010_0111_1000_1000_0001
 *
 ****************************************************************************/

#define malloc snpsMallocFunc
#define calloc snpsCallocFunc
#define free snpsFreeFunc

#include <string.h>
#include <stdio.h>
#include <stdlib.h>

#include "vgcommon/generic/errorinf/include/vcs_assert.h"
#include "lib/ntb_crc_defines.h"

extern void *snpsMallocFunc(size_t x);
extern void *snpsCallocFunc(size_t x,
                            size_t      y);
extern void snpsFreeFunc(void *x);

static NTB_data *NTB_alloc_bit_zero(int size);
static NTB_data *NTB_alloc_bit_x(int size);
static NTB_data *NTB_alloc_bit_ni(int size);  /* no initialization */
static NTB_data *NTB_alloc_bit_int_value(int size, int value);
static NTB_data *ntb_bit_reverse(NTB_data *op, unsigned int size);
static NTB_data *ntb_rshift_bits(unsigned int n, NTB_data *op);
static NTB_data *ntb_extract_bit (unsigned int n, NTB_data *op);
static NTB_data *ntb_extract_bits(int a, int b, NTB_data *op);
static NTB_data *ntb_bit_xor_bit(NTB_data *op1, NTB_data *op2);

unsigned int ntb_gen_bit_mask[33] =
{
    0xffffffff,
    0x00000001,
    0x00000003,
    0x00000007,
    0x0000000f,
    0x0000001f,
    0x0000003f,
    0x0000007f,
    0x000000ff,
    0x000001ff,
    0x000003ff,
    0x000007ff,
    0x00000fff,
    0x00001fff,
    0x00003fff,
    0x00007fff,
    0x0000ffff,
    0x0001ffff,
    0x0003ffff,
    0x0007ffff,
    0x000fffff,
    0x001fffff,
    0x003fffff,
    0x007fffff,
    0x00ffffff,
    0x01ffffff,
    0x03ffffff,
    0x07ffffff,
    0x0fffffff,
    0x1fffffff,
    0x3fffffff,
    0x7fffffff,
    0xffffffff
};


static NTB_data *NTB_alloc_bit_zero(int size)
{
    NTB_data *vd;
    unsigned int *vec, *veclim;

    int group = NTB_NUM_GROUPS(size);
    vd = (NTB_data *)calloc(1,sizeof(NTB_data));
    vd->expr_vec_size = size;
    vd->expr_ngroups = group;
    vd->expr_value_p = (void *)malloc(sizeof(ntb_s_vecval) * group);

    vec = (unsigned int*)vd->expr_value_p;
    veclim = vec + 2 * vd->expr_ngroups;
    /* set initial value to be all zero */
    while (vec < veclim) {
        *vec++ = 0;
        *vec++ = 0;
    }

    return( vd ) ;
}

static NTB_data *NTB_alloc_bit_x(int size)
{
    NTB_data *vd;
    int groups;
    unsigned int *vec, *vmax;

    int group = NTB_NUM_GROUPS(size);
    vd = (NTB_data *)calloc(1,sizeof(NTB_data));
    vd->expr_vec_size = size;
    vd->expr_ngroups = group;
    vd->expr_value_p = (void *)malloc(sizeof(ntb_s_vecval) * group);

    /* set initial value to be all x = 11 on a, b */
    vec = (unsigned int*)vd->expr_value_p;

    groups = vd->expr_ngroups;
    vmax = vec + 2 * groups;

    while (vec < vmax) {
        *vec++ = NTB_ALL_SET;
        *vec++ = NTB_ALL_SET;
    }

    if (groups) {
        unsigned int mask = NTB_GENMASK(size);
        *--vec &= mask;
        *--vec &= mask;
    }

    return( vd ) ;
}

static NTB_data *NTB_alloc_bit_ni( int size )  /* no initialization */
{
    NTB_data *vd ;

    vd = (NTB_data *)calloc(1,sizeof(NTB_data));

    vd->expr_vec_size = size ;
    vd->expr_ngroups = NTB_NUM_GROUPS(size);

    vd->expr_value_p = (void *)malloc(sizeof(ntb_s_vecval) * vd->expr_ngroups);

    return( vd ) ;
}

static NTB_data *NTB_alloc_bit_int_value(int size, int value)
{
    NTB_data *vd;
    int groups;
    unsigned int *vec, *vmax;

    int group = NTB_NUM_GROUPS(size);
    vd = (NTB_data *)calloc(1,sizeof(NTB_data));
    vd->expr_vec_size = size;
    vd->expr_ngroups = group;
    vd->expr_value_p = (void *)malloc(sizeof(ntb_s_vecval) * group);

    /* set initial value to be all x = 11 on a, b */
    vec = (unsigned int*)vd->expr_value_p;

    groups = vd->expr_ngroups;
    vmax = vec + 2 * groups;

    *vec++ = value;
    *vec++ = 0;

    while (vec < vmax) {
        *vec++ = 0;
        *vec++ = 0;
    }

    if (groups) {
        unsigned int mask = NTB_GENMASK(size);
        *--vec &= mask;
        *--vec &= mask;
    }

    return( vd ) ;
}

void dealloc_NTB_data(NTB_data *vd)
{
    if (vd) {
        if (vd->expr_value_p) {
            free(vd->expr_value_p);
        }
        free(vd);
    }
}

static NTB_data *ntb_bit_reverse(NTB_data *op, unsigned int size)
{
    NTB_data *dst;
    unsigned int n, ngroups;
    unsigned int *vec_dst, *vec_src;
    unsigned int bit_src, bit_dst;
    unsigned int n_src, n_dst;

    n = size & 0x0000001F;  /* remainder of size/32 */
    ngroups = NTB_NUM_GROUPS(size);

    dst = NTB_alloc_bit_zero(size);

    vec_dst = (unsigned int*)dst->expr_value_p + 2 * (ngroups - 1);
    vec_src = (unsigned int*)op->expr_value_p;

    if (n > 0) {
        bit_dst = 1 << (n - 1);
        n_dst = n;
    }
    else {
        bit_dst = 0x80000000;
        n_dst = 32;
    }

    bit_src = 1;
    n_src = 1;

    for (n = 0; n < size; n++) {
        if (n_src++ > 32) {
            n_src = 2;
            bit_src = 1;
            vec_src += 2;
        }

        if (n_dst-- == 0) {
            n_dst = 31;
            bit_dst = 0x80000000;
            vec_dst -= 2;
        }

        if (bit_src & vec_src[0])
            vec_dst[0] |= bit_dst;

        if (bit_src & vec_src[1])
            vec_dst[1] |= bit_dst;

        bit_src <<= 1;
        bit_dst >>= 1;
    }

    return(dst);
}

static NTB_data *ntb_rshift_bits(unsigned int n, NTB_data *op)
{
    NTB_data      *new;
    unsigned int  k, n1, ngroups;
    unsigned int *vnew, *vop, *vnew_max, *vop_max;

    /* allocate BIT with the same size */
    new = NTB_alloc_bit_x(op->expr_vec_size);

    ngroups  = op->expr_ngroups;
    vnew     = (unsigned int*)new->expr_value_p;
    vnew_max = vnew + 2 * ngroups;
    vop      = (unsigned int*)op->expr_value_p;
    vop_max  = vop + 2 * ngroups;

    k = n >> 5;       /* number of groups to shift */
    n1 = n & 31;      /* number of bits to shift */

    if (k > 0) {
        for (vop += 2*k; vop < vop_max; ) {
            *vnew++ = *vop++;
            *vnew++ = *vop++;
        }

        while (vnew < vnew_max) {
            *vnew++ = 0;
            *vnew++ = 0;
        }
    }
    else {
        while (vnew < vnew_max) {
            *vnew++ = *vop++;
            *vnew++ = *vop++;
        }
    }

    if (n1 > 0) {
        vnew_max -= 2;
        vnew      = (unsigned int*)new->expr_value_p;

        while (vnew < vnew_max) {
            *vnew >>= n1;
            *vnew  |= vnew[2] << (32 - n1);
            vnew++;

            *vnew >>= n1;
            *vnew  |= vnew[2] << (32 - n1);
            vnew++;
        }

        *vnew++ >>= n1;
        *vnew   >>= n1;
    }

    return new;
}

static NTB_data *ntb_extract_bit (unsigned int n, NTB_data *op)
{
    unsigned int aval, bval, g, b;
    NTB_data *vp = NTB_alloc_bit_ni(1);

    g = n >> 5;      /* index of the group */
    b = n & 31;      /* index of the bit */

    aval = op->expr_value_p[g].aval >> b;
    bval = op->expr_value_p[g].bval >> b;

    vp->expr_value_p[0].aval = aval & 1;
    vp->expr_value_p[0].bval = bval & 1;

    return(vp);
}

static NTB_data *ntb_extract_bits(int a, int b, NTB_data *op)
{
    NTB_data * new, *ret;
    int size, mask, left, right, group;
    unsigned int *svec, *dvec, *dmax;

    /* left = max( a, b ); */
    /* right = min( a, b ); */
    left = a > b ? a : b;
    right = a < b ? a : b;
    size = left - right + 1 ;
    mask = NTB_GENMASK( size );

    group = NTB_NUM_GROUPS(size);
    ret = (NTB_data *)calloc(1,sizeof(NTB_data));
    ret->expr_vec_size = size;
    ret->expr_ngroups = group;
    ret->expr_value_p = (void *)malloc(sizeof(ntb_s_vecval) * group);

    if ((left & 0xffffffe0)==(right&0xffffffe0)) {
        svec = (unsigned int *)op->expr_value_p + (left/32)*2;
        dvec = (unsigned int *)ret->expr_value_p;
        *dvec++ = ((*svec++ >> (right & 0x1f))&mask);
        *dvec++ = ((*svec++ >> (right & 0x1f))&mask);
        return ret;
    }

    new = ntb_rshift_bits( right, op );

    /* dvec size is <= svec size */
    svec = ( unsigned int* ) new->expr_value_p;
    dvec = ( unsigned int* ) ret->expr_value_p;
    dmax = dvec + 2 * ret->expr_ngroups;

    while ( dvec < dmax ) {
        *dvec++ = *svec++;
        *dvec++ = *svec++;
    }

    *--dvec &= mask;
    *--dvec &= mask;

    dealloc_NTB_data( new );

    return ret;
}

static NTB_data *ntb_bit_xor_bit(NTB_data *op1, NTB_data *op2)
{
    NTB_data *vp;
    unsigned int a1, b1, a2, b2, i, bit, mask;
    unsigned int *v1, *v2, *v3;
    unsigned int ngroups, ngroups1, ngroups2, size;

    size = (op1->expr_vec_size > op2->expr_vec_size) ? op1->expr_vec_size
           : op2->expr_vec_size;
    vp = NTB_alloc_bit_x(size);

    v1 = (unsigned int*)op1->expr_value_p;
    v2 = (unsigned int*)op2->expr_value_p;
    v3 = (unsigned int*)vp->expr_value_p;

    ngroups  = vp->expr_ngroups;
    ngroups1 = op1->expr_ngroups;
    ngroups2 = op2->expr_ngroups;
    bit      = 0x00000001;
    mask     = NTB_GENMASK(size);

    for (i = 0; i < ngroups; i++)
    {
        if (i < ngroups1)
        {
            a1 = *v1++;
            b1 = *v1++;
        }
        else
        {
            a1 = 0;
            b1 = 0;
        }

        if (i < ngroups2)
        {
            a2 = *v2++;
            b2 = *v2++;
        }
        else
        {
            a2 = 0;
            b2 = 0;
        }

        *v3++ = (a1|b1|a2|b2) & ( (~a1)|b1|(~a2)|b2);
        *v3++ = b1|b2;
    }

    if (ngroups)
    {
        *--v3 &= mask;
        *--v3 &= mask;
    }

    return vp;
}

typedef struct NTB_CRC32
{
    unsigned int *crcTable;
    unsigned int poly;
    unsigned int order;
    struct NTB_CRC32 *next;
} ntb_crc32;

typedef struct NTB_CRC64
{
    NTB_uint64    *crcTable;
    NTB_uint64    poly;
    unsigned int order;
    struct NTB_CRC64 *next;
} ntb_crc64;

static ntb_crc32 *Crc32List = NULL; /* list of <=32-bit CRCs with varying polys */
static ntb_crc64 *Crc64List = NULL; /* list of >32-bit and <64-bit CRCs with varying polys */

/* Used to extract the number of bytes needed. */
unsigned int ntb_get_nbytes[33] =
{
    4,1,1,1,1,1,1,1,1,
    2,2,2,2,2,2,2,2,
    3,3,3,3,3,3,3,3,
    4,4,4,4,4,4,4,4
};

static unsigned int ntb_byte_reverse (unsigned int byte_in)
{
    unsigned int i;
    unsigned int byte_out = 0;
    unsigned int umask = 0x80;
    unsigned int lmask = 0x1;

    for (i = 0; i < 4; i++) {
        if (umask & byte_in)
            byte_out |= lmask;
        if (lmask & byte_in)
            byte_out |= umask;
        umask >>= 1;
        lmask <<= 1;
    }

    return(byte_out);
}

/******************************************************************************
 *
 *  CRC-8
 *
 *****************************************************************************/

static unsigned int *ntbInitCrc8Table (unsigned int poly)
{
    unsigned int i, j, crc;

    unsigned int *CrcTable = malloc(256 * sizeof(unsigned int));

    for (i = 0; i < 256; i++) {
        crc = i;
        for (j = 0; j < 8; j++) {
            if (crc & 0x80)
                crc = (crc << 1) ^ poly;
            else
                crc <<= 1;
        }

        CrcTable[i] = crc;
    }

    return(CrcTable);
}

static unsigned int ntbComputeCrc8 (NTB_data *stream, unsigned int crc,
                                    unsigned int *CrcTable, int reflect_in)
{
    unsigned int aval, i, n, tval;
    unsigned int nbytes  = 4;
    unsigned int ngroups = stream->expr_ngroups;
    unsigned int size    = stream->expr_vec_size;
    unsigned int mask    = NTB_GENMASK(size);

    for (i = 0; i < ngroups; i++) {
        aval = stream->expr_value_p[i].aval;
        if (i == ngroups-1) {
            aval &= mask;
            nbytes = ntb_get_nbytes[size & 31];
        }

        for (n = 0; n < nbytes; n++) {
            tval = reflect_in ? ntb_byte_reverse(aval) : aval;
            crc = CrcTable[(crc ^ tval) & 0xff];
            aval >>= 8;
        }
    }

    return(crc & 0x000000FF);
}

/*****************************************************************************
 *
 *  CRC-16
 *
 *****************************************************************************/

static unsigned int *ntbInitCrc16Table (unsigned int poly)
{
    unsigned int i, j, crc;

    unsigned int *CrcTable = malloc(256 * sizeof(unsigned int));

    for (i = 0; i < 256; i++) {
        crc = i << 8;
        for (j = 0; j < 8; j++) {
            if (crc & 0x8000)
                crc = (crc << 1) ^ poly;
            else
                crc <<= 1;
        }

        CrcTable[i] = crc;
    }

    return(CrcTable);
}

static unsigned int ntbComputeCrc16 (NTB_data *stream, unsigned int crc,
                                     unsigned int *CrcTable, int reflect_in)
{
    unsigned int aval, i, n, tval;
    unsigned int nbytes  = 4;
    unsigned int ngroups = stream->expr_ngroups;
    unsigned int size    = stream->expr_vec_size;
    unsigned int mask    = NTB_GENMASK(size);

    for (i = 0; i < ngroups; i++) {
        aval = stream->expr_value_p[i].aval;
        if (i == ngroups-1) {
            aval &= mask;
            nbytes = ntb_get_nbytes[size & 31];
        }

        for (n = 0; n < nbytes; n++) {
            tval = reflect_in ? ntb_byte_reverse(aval) : aval;
            crc = CrcTable[((crc >> 8) ^ tval) & 0xff] ^ (crc << 8);
            aval >>= 8;
        }
    }

    return(crc & 0x0000FFFF);
}

/*****************************************************************************
 *
 *  CRC-32
 *
 *****************************************************************************/

static unsigned int *ntbInitCrc32Table (unsigned int poly)
{
    unsigned int i, j, crc;

    unsigned int *CrcTable = malloc(256 * sizeof(unsigned int));

    for (i = 0; i < 256; i++) {
        crc = i << 24;
        for (j = 0; j < 8; j++) {
            if (crc & 0x80000000)
                crc = (crc << 1) ^ poly;
            else
                crc <<= 1;
        }

        CrcTable[i] = crc;
    }

    return(CrcTable);
}

static unsigned int ntbComputeCrc32 (NTB_data *stream, unsigned int crc,
                                     unsigned int *CrcTable, int reflect_in)
{
    unsigned int aval, i, k, n, tval;
    unsigned int nbytes  = 4;
    unsigned int ngroups = stream->expr_ngroups;
    unsigned int size    = stream->expr_vec_size;
    unsigned int mask    = NTB_GENMASK(size);

    for (i = 0; i < ngroups; i++) {
        aval = stream->expr_value_p[i].aval;
        if (i == ngroups-1) {
            aval &= mask;
            nbytes = ntb_get_nbytes[size & 31];
        }

        for (n = 0; n < nbytes; n++) {
            tval = reflect_in ? ntb_byte_reverse(aval) : aval;
            k = ((crc >> 24) ^ tval) & 0xff;
            crc = CrcTable[k] ^ (crc << 8);
            aval >>= 8;
        }
    }

    return(crc);
}

/*****************************************************************************
 *
 *  CRC-64
 *
 *****************************************************************************/

static NTB_uint64 *ntbInitCrc64Table (NTB_uint64 poly)
{
    NTB_uint64 i, crc;
    unsigned int j;

    NTB_uint64 *CrcTable = malloc(256 * sizeof(NTB_uint64));

    for (i = 0; i < 256; i++) {
        crc = i << 56;
        for (j = 0; j < 8; j++) {
#ifdef WIN32
            if (crc & 0x8000000000000000)
#else
            if (crc & 0x8000000000000000ULL)
#endif
                crc = (crc << 1) ^ poly;
            else
                crc <<= 1;
        }

        CrcTable[i] = crc;
    }

    return(CrcTable);
}

static NTB_uint64 ntbComputeCrc64 (NTB_data *stream, NTB_uint64 crc,
                                   NTB_uint64 *CrcTable, int reflect_in)
{
    unsigned int aval, i, k, n, tval;
    unsigned int nbytes  = 4;
    unsigned int ngroups = stream->expr_ngroups;
    unsigned int size    = stream->expr_vec_size;
    unsigned int mask    = NTB_GENMASK(size);

    for (i = 0; i < ngroups; i++) {
        aval = stream->expr_value_p[i].aval;
        if (i == ngroups-1) {
            aval &= mask;
            nbytes = ntb_get_nbytes[size & 31];
        }

        for (n = 0; n < nbytes; n++) {
            tval = reflect_in ? ntb_byte_reverse(aval) : aval;
            k = ((unsigned int)(crc >> 56) ^ tval) & 0xff;
            crc = CrcTable[k] ^ (crc << 8);
            aval >>= 8;
        }
    }

    return(crc);
}

/******************************************************************************/
static unsigned int *ntbGetCrcTable (unsigned int order, unsigned int poly)
{
    ntb_crc32 *p32;
    unsigned int *table;

    for (p32 = Crc32List; p32; p32 = p32->next) {
        if ((p32->order == order) && (p32->poly == poly)) {
            return(p32->crcTable);
        }
    }

    p32 = (ntb_crc32*)malloc(sizeof(ntb_crc32));
    p32->order = order;
    p32->poly = poly;
    p32->next = Crc32List;

    if (order == 8)
        table = ntbInitCrc8Table(poly);
    else if (order == 16)
        table = ntbInitCrc16Table(poly);
    else
        table = ntbInitCrc32Table(poly);

    p32->crcTable = table;
    Crc32List = p32;
    return(table);
}

/******************************************************************************/
static NTB_uint64 *ntbGetCrc64 (unsigned int order, NTB_uint64 poly)
{
    ntb_crc64 *p64;
    NTB_uint64 *table;

    for (p64 = Crc64List; p64; p64 = p64->next) {
        if ((p64->order == order) && (p64->poly == poly)) {
            return(p64->crcTable);
        }
    }

    p64 = (ntb_crc64*)malloc(sizeof(ntb_crc64));
    p64->order = order;
    p64->poly = poly;
    p64->next = Crc64List;

    table = p64->crcTable = ntbInitCrc64Table(poly);
    Crc64List = p64;
    return(table);
}

/******************************************************************************/
static NTB_data *ntbExtractStream (NTB_data *vp, int index1, int index2,
                                   unsigned int *must_free)
{
    NTB_data *vp1;
    int max_index = vp->expr_vec_size - 1;

    index1 = (index1 > 0) ? index1 : 0;
    index2 = (index2 > 0) ? index2 : 0;

    index1 = (index1 > max_index) ? max_index : index1;
    index2 = (index2 > max_index) ? max_index : index2;

    if (index1 > index2) {
        if ((index1 == max_index) && (index2 == 0))
            return(vp);

        *must_free = 1;
        return(ntb_extract_bits(index1,index2,vp));
    }

    if (index2 > index1) {
        NTB_data *vp2 = ntb_bit_reverse(vp,vp->expr_vec_size);
        *must_free = 1;

        if ((index2 == max_index) && (index1 == 0))
            return(vp2);

        vp1 = ntb_extract_bits(index2,index1,vp2);
        dealloc_NTB_data(vp2);
        return(vp1);
    }

    *must_free = 1;
    vp1 = ntb_extract_bit(index1,vp);
    return(vp1);
}

/******************************************************************************/
void ntb_vera_crc (NTB_data **crc_stream, int order, NTB_data *input_stream,
                   int index1_hi, int index1_lo, int index2_hi, int index2_lo,
                   NTB_data *init_crc, NTB_data *poly, NTB_data *xor_out, int reflect_out,
                   int reflect_in, int *array_size, int swap_bytes)
{


    /* Note: Compiler checks for # of parameters and parameter type */

    switch (order) {
    case 8:
    case 16:
    case 32:
    case 64:
        break;

    default: {
        FATAL(cmsg("Error:  only a CRC order of 8, 16, 32 or 64 is "
                   "allowed ; order = %d\n", order));
        break;
    }
    }

    if (! init_crc) {
        FATAL(cmsg("Error:  init_crc not initialized"));
    }

    if (! poly) {
        FATAL(cmsg("Error:  poly not initialized"));
    }

    if (! xor_out) {
        FATAL(cmsg("Error:  xor_out not initialized"));
    }

    /* reflect_out = 0 by default */
    /* reflect_in = 0 by default */

    if (order <= 32) {
        unsigned int  poly32  = poly->expr_value_p->aval;
        unsigned int  init32  = init_crc->expr_value_p->aval;
        unsigned int *table32 = ntbGetCrcTable(order,poly32);
        unsigned int (*Func32) (NTB_data*, unsigned int, unsigned int*, int);

        Func32 = (order == 8) ? ntbComputeCrc8 :
                 ((order == 16) ? ntbComputeCrc16
                  : ntbComputeCrc32);

        if (input_stream->sub_type == SUB_SINGLE) {
            unsigned int must_free = 0;
            NTB_data *vp;


            vp = ntbExtractStream(input_stream, index1_lo, index2_lo, &must_free);

            init32 = (*Func32)(vp, init32, table32, reflect_in);

            if (must_free)
                dealloc_NTB_data(vp);
        }
        else if (input_stream->sub_type == SUB_ARRAY) {
            int i, max_index = array_size[1] - 1;

            index1_lo = (index1_lo > 0) ? index1_lo : 0;
            index2_lo = (index2_lo > 0) ? index2_lo : 0;

            index1_lo = (index1_lo > max_index) ? max_index : index1_lo;
            index2_lo = (index2_lo > max_index) ? max_index : index2_lo;

            if (index1_lo >= index2_lo) {
                /* Normal */
                if (array_size[0] > 1) {
                    int chunk = 1;
                    for (i = 2; i <= array_size[0]; i++)
                        chunk *= array_size[i];

                    index1_lo  = (array_size[1] - (max_index - index1_lo)) *
                                 chunk - 1;
                    index2_lo *= chunk;
                }

                for (i = index2_lo; i <= index1_lo; i++) {
                    NTB_data *vp = &input_stream[i];

                    init32 = (*Func32)(vp, init32, table32, reflect_in);
                }
            }
            else {
                /* Reverse */
                if (array_size[0] > 1) {
                    int chunk = 1;
                    for (i = 2; i <= array_size[0]; i++)
                        chunk *= array_size[i];

                    index1_lo *= chunk;
                    index2_lo  = (array_size[1] - (max_index - index2_lo)) *
                                 chunk - 1;
                }

                for (i = index2_lo; i >= index1_lo; i--) {
                    NTB_data *vp = &input_stream[i];

                    init32 = (*Func32)(vp, init32, table32, reflect_in);
                }
            }
        }
        if (swap_bytes) {
            init32 = (((~init32 << 24) & 0xFF000000) |
                      ((~init32 <<  8) & 0x00FF0000) |
                      ((~init32 >>  8) & 0x0000FF00) |
                      ((~init32 >> 24) & 0x000000FF));
        }
        *crc_stream = NTB_alloc_bit_int_value(64,init32);
    }
    else {
        NTB_uint64 *table64, poly64, init64;

        poly64 = ((NTB_uint64)poly->expr_value_p[1].aval << 32) +
                 poly->expr_value_p[0].aval;
        init64 = ((NTB_uint64)init_crc->expr_value_p[1].aval << 32) +
                 init_crc->expr_value_p[0].aval;
        table64 = ntbGetCrc64(order,poly64);

        if (input_stream->sub_type == SUB_SINGLE) {
            unsigned int must_free = 0;
            NTB_data *vp;

            vp = ntbExtractStream(input_stream, index1_lo, index2_lo, &must_free);

            init64 = ntbComputeCrc64(vp, init64, table64, reflect_in);

            if (must_free)
                dealloc_NTB_data(vp);
        }
        else if (input_stream->sub_type == SUB_ARRAY) {
            int i, max_index = array_size[1] - 1;

            index1_lo = (index1_lo > 0) ? index1_lo : 0;
            index2_lo = (index2_lo > 0) ? index2_lo : 0;

            index1_lo = (index1_lo > max_index) ? max_index : index1_lo;
            index2_lo = (index2_lo > max_index) ? max_index : index2_lo;

            if (index1_lo >= index2_lo) {
                /* Normal */
                if (array_size[0] > 1) {
                    int chunk = 1;
                    for (i = 2; i <= array_size[0]; i++) {
                        chunk *= array_size[i];
                    }

                    index1_lo  = (array_size[1] - (max_index - index1_lo)) *
                                 chunk - 1;
                    index2_lo *= chunk;
                }

                for (i = index2_lo; i <= index1_lo; i++) {
                    NTB_data *vp = &input_stream[i];
                    init64 = ntbComputeCrc64(vp, init64, table64, reflect_in);
                }
            }
            else {
                /* Reverse */
                if (array_size[0] > 1) {
                    int chunk = 1;

                    for (i = 2; i <= array_size[0]; i++) {
                        chunk *= array_size[i];
                    }

                    index1_lo *= chunk;
                    index2_lo  = (array_size[1] - (max_index - index2_lo)) *
                                 chunk - 1;
                }

                for (i = index2_lo; i >= index1_lo; i--) {
                    NTB_data *vp = &input_stream[i];
                    init64 = ntbComputeCrc64(vp, init64, table64, reflect_in);
                }
            }
        }

        *crc_stream = NTB_alloc_bit_ni(64);
        (*crc_stream)->expr_value_p[0].aval = (int)(init64 & 0xffffffff);
        (*crc_stream)->expr_value_p[0].bval = 0;
        (*crc_stream)->expr_value_p[1].aval = (int)((init64 >> 32) &
                                                    0xffffffff);
        (*crc_stream)->expr_value_p[1].bval = 0;
    }

    if (reflect_out) {
        NTB_data *vp2 = ntb_bit_reverse(*crc_stream, order);
        dealloc_NTB_data(*crc_stream);
        *crc_stream = vp2;
    }

    NTB_data *vp2 = ntb_bit_xor_bit(*crc_stream, xor_out);
    dealloc_NTB_data(*crc_stream);
    *crc_stream = vp2;
}

