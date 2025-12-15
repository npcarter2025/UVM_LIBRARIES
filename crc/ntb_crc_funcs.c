/****************************************************************************
 *
 * Copyright (C) 2004 Synopsys, Inc. All Rights Reserved.
 * All Rights Reserved. Used with Permission.
 *
 * Native Testbench support for the Open Vera "vera_crc" function
 *
 * This file contains the implementation of the C functions that are
 * imported through DPI in the Open Vera designs that use vera_crc
 *
 * The file will be compiled through DPI with all the NTB designs that use
 * the vera_crc function
 *
 ****************************************************************************/

#define malloc snpsMallocFunc
#define calloc snpsCallocFunc
#define free snpsFreeFunc


#include <stdlib.h>
#include <svdpi.h>

#include "ntb_crc_defines.h"

extern void *snpsMallocFunc(size_t x);
extern void *snpsCallocFunc(size_t x,
                            size_t      y);
extern void snpsFreeFunc(void *x);

extern void ntb_vera_crc (NTB_data **crc_stream, int order,
                          NTB_data *input_stream, int index1_hi, int index1_lo, int index2_hi,
                          int index2_lo, NTB_data *init_crc, NTB_data *poly, NTB_data *xor_out,
                          int reflect_out, int reflect_in, int *array_size, int swap_bytes);

extern void dealloc_NTB_data(NTB_data *vd);

static void convert_svLogicVec32_to_NTB_data(svLogicVec32 *stream,
                                             NTB_data *out, int order)
{
    out->sub_type = SUB_SINGLE;
    out->expr_vec_size = order;

    if (order <= 32) {
        out->expr_ngroups = 1;
        out->expr_value_p = (void *)malloc(sizeof(ntb_s_vecval));
        out->expr_value_p->aval = stream->d;
        out->expr_value_p->bval = stream->c;
    }
    else {
        out->expr_ngroups = 2;
        out->expr_value_p = (void *)malloc(sizeof(ntb_s_vecval) * 2);
        out->expr_value_p[0].aval = stream[0].d;
        out->expr_value_p[0].bval = stream[0].c;
        out->expr_value_p[1].aval = stream[1].d;
        out->expr_value_p[1].bval = stream[1].c;
    }
}

static void convert_NTB_data_to_svLogicVec32_64bit(svLogicVec32 *return_stream,
                                                   NTB_data *stream)
{
    int i;

    /* return_stream is 64 bits; */
    for(i = 0; i < stream->expr_ngroups; i++) {
        return_stream[i].c = stream->expr_value_p[i].bval;
        return_stream[i].d = stream->expr_value_p[i].aval;
    }

    for(i = stream->expr_ngroups;  i < 2; i++) {
        return_stream[i].c = 0;
        return_stream[i].d = 0;
    }
}

void vera_crc_dpi(svLogicVec32 *return_stream, int N, svLogicVec32 *stream,
                  int stream_size, svLogicVec32 *index1, svLogicVec32 *index2,
                  svLogicVec32 *init_stream, svLogicVec32 *poly_stream,
                  svLogicVec32 *xor_out_stream, int reflect_out, int reflect_in)
{
    NTB_data *crc_stream;

    extern void dealloc_NTB_data(NTB_data *vd);
    NTB_data *input_stream = (NTB_data *)calloc(1, sizeof(NTB_data));

    int index1_lo, index1_hi, index2_lo, index2_hi;
    int ngroups = NTB_NUM_GROUPS(stream_size);
    int i;

    NTB_data *init_crc = (NTB_data *)malloc(sizeof(NTB_data));
    NTB_data *poly = (NTB_data *)malloc(sizeof(NTB_data));
    NTB_data *xor_out = (NTB_data *)malloc(sizeof(NTB_data));

    convert_svLogicVec32_to_NTB_data(init_stream, init_crc, N);
    convert_svLogicVec32_to_NTB_data(poly_stream, poly, N);
    convert_svLogicVec32_to_NTB_data(xor_out_stream, xor_out, N);

    input_stream->expr_value_p= (void *) malloc(sizeof(ntb_s_vecval) * ngroups);
    for(i = 0; i < ngroups; i++) {
        input_stream->expr_value_p[i].aval = stream[i].d;
        input_stream->expr_value_p[i].bval = stream[i].c;
    }

    input_stream->expr_vec_size = stream_size;
    input_stream->expr_ngroups = ngroups;
    input_stream->sub_type = SUB_SINGLE;  /* bit vector */

    index1_lo = index1[0].d;
    index1_hi = index1[1].d;
    index2_lo = index2[0].d;
    index2_hi = index2[1].d;

    ntb_vera_crc(&crc_stream, N, input_stream, index1_hi, index1_lo, index2_hi,
                 index2_lo, init_crc, poly, xor_out, reflect_out, reflect_in,
                 NULL /* array_size */, 0);

    convert_NTB_data_to_svLogicVec32_64bit(return_stream, crc_stream);

    dealloc_NTB_data(init_crc);
    dealloc_NTB_data(poly);
    dealloc_NTB_data(xor_out);
    dealloc_NTB_data(input_stream);
    dealloc_NTB_data(crc_stream);
}

void vera_crc_dpi_array(svLogicVec32 *return_stream, int N,
                        svLogicVec32 *stream, int stream_size, int array_size,
                        svLogicVec32 *index1, svLogicVec32 *index2, svLogicVec32 *init_stream,
                        svLogicVec32 *poly_stream, svLogicVec32 *xor_out_stream,
                        int reflect_out, int reflect_in, int *size_array)
{
    NTB_data *crc_stream;
    NTB_data *input_stream = (NTB_data *)calloc(array_size, sizeof(NTB_data));

    int index1_lo, index1_hi, index2_lo, index2_hi;

    NTB_data *init_crc = (NTB_data *)malloc(sizeof(NTB_data));
    NTB_data *poly = (NTB_data *)malloc(sizeof(NTB_data));
    NTB_data *xor_out = (NTB_data *)malloc(sizeof(NTB_data));

    int ngroups = NTB_NUM_GROUPS(stream_size);
    int nlast_group = (stream_size & 31 ? stream_size & 31 : 32);

    int i, j;
    int c, d;

    int array_of_array_size[2];  /* for 1-dim array */
    array_of_array_size[0] = 1;
    array_of_array_size[1] = array_size;

    convert_svLogicVec32_to_NTB_data(init_stream, init_crc, N);
    convert_svLogicVec32_to_NTB_data(poly_stream, poly, N);
    convert_svLogicVec32_to_NTB_data(xor_out_stream, xor_out, N);

    for(i = 0; i < array_size; i++) {
        input_stream[i].expr_vec_size = stream_size;
        input_stream[i].expr_ngroups = ngroups;
        input_stream[i].sub_type = SUB_ARRAY;

        input_stream[i].expr_value_p =
            (void *) malloc(sizeof(ntb_s_vecval) * ngroups);

        /* get the most significant bits, apply masking */
        c = SV_GET_UNSIGNED_BITS(stream[i * ngroups + ngroups -1].c,
                                 nlast_group);
        d = SV_GET_UNSIGNED_BITS(stream[i * ngroups + ngroups -1].d,
                                 nlast_group);

        input_stream[i].expr_value_p[ngroups - 1].aval = d;
        input_stream[i].expr_value_p[ngroups - 1].bval = c;

        for (j = ngroups - 2; j >= 0; j--) {
            input_stream[i].expr_value_p[j].aval =
                stream[i * ngroups + j].d;
            input_stream[i].expr_value_p[j].bval =
                stream[i * ngroups + j].c;
        }
    }

    index1_lo = index1[0].d;
    index1_hi = index1[1].d;
    index2_lo = index2[0].d;
    index2_hi = index2[1].d;

    if (size_array == NULL) {
        ntb_vera_crc(&crc_stream, N, input_stream, index1_hi, index1_lo,
                     index2_hi, index2_lo, init_crc, poly, xor_out, reflect_out,
                     reflect_in, array_of_array_size, 0);
    }
    else {
        ntb_vera_crc(&crc_stream, N, input_stream, index1_hi, index1_lo,
                     index2_hi, index2_lo, init_crc, poly, xor_out, reflect_out,
                     reflect_in, size_array, 0);
    }

    convert_NTB_data_to_svLogicVec32_64bit(return_stream, crc_stream);

    dealloc_NTB_data(init_crc);
    dealloc_NTB_data(poly);
    dealloc_NTB_data(xor_out);

    for(i = 0; i < array_size; i++) {
        if (input_stream[i].expr_value_p) {
            free(input_stream[i].expr_value_p);
        }
    }
    free(input_stream);

    dealloc_NTB_data(crc_stream);
}

void vera_crc_dpi_dyn(svLogicVec32 *return_stream, int N,
                      const svOpenArrayHandle hstream, int stream_size, svLogicVec32 *index1,
                      svLogicVec32 *index2, svLogicVec32 *init_stream,
                      svLogicVec32 *poly_stream, svLogicVec32 *xor_out_stream,
                      int reflect_out, int reflect_in)
{
    NTB_data *crc_stream;
    int array_size = svLength(hstream, 1);
    NTB_data *input_stream = (NTB_data *)calloc(array_size, sizeof(NTB_data));

    int index1_lo, index1_hi, index2_lo, index2_hi;

    NTB_data *init_crc = (NTB_data *)malloc(sizeof(NTB_data));
    NTB_data *poly = (NTB_data *)malloc(sizeof(NTB_data));
    NTB_data *xor_out = (NTB_data *)malloc(sizeof(NTB_data));

    int ngroups = NTB_NUM_GROUPS(stream_size);

    int i, j;
    int c, d;
    svLogicVec32 *svinput_elem;

    int array_of_array_size[2];  /* for 1-dim array */
    array_of_array_size[0] = 1;
    array_of_array_size[1] = array_size;

    convert_svLogicVec32_to_NTB_data(init_stream, init_crc, N);
    convert_svLogicVec32_to_NTB_data(poly_stream, poly, N);
    convert_svLogicVec32_to_NTB_data(xor_out_stream, xor_out, N);

    for(i = 0; i < array_size; i++) {
        input_stream[i].expr_vec_size = stream_size;
        input_stream[i].expr_ngroups = ngroups;
        input_stream[i].sub_type = SUB_ARRAY;

        svinput_elem = (svLogicVec32 *)svGetArrElemPtr1(hstream, i);
        input_stream[i].expr_value_p =
            (void *) malloc(sizeof(ntb_s_vecval) * ngroups);

        for(j = 0; j < ngroups; j++) {
            input_stream[i].expr_value_p[j].aval = svinput_elem->d;
            input_stream[i].expr_value_p[j].bval = svinput_elem->c;
        }
    }

    index1_lo = index1[0].d;
    index1_hi = index1[1].d;
    index2_lo = index2[0].d;
    index2_hi = index2[1].d;

    ntb_vera_crc(&crc_stream, N, input_stream, index1_hi, index1_lo, index2_hi,
                 index2_lo, init_crc, poly, xor_out, reflect_out, reflect_in,
                 array_of_array_size, 0);

    convert_NTB_data_to_svLogicVec32_64bit(return_stream, crc_stream);

    dealloc_NTB_data(init_crc);
    dealloc_NTB_data(poly);
    dealloc_NTB_data(xor_out);

    for(i = 0; i < array_size; i++) {
        if (input_stream[i].expr_value_p) {
            free(input_stream[i].expr_value_p);
        }
    }
    free(input_stream);

    dealloc_NTB_data(crc_stream);
}

void vera_crc_dpi_mda(svLogicVec32 *return_stream, int N,
                      svLogicVec32 *stream, int stream_size, int array_size,
                      svLogicVec32 *index1, svLogicVec32 *index2, svLogicVec32 *init_stream,
                      svLogicVec32 *poly_stream, svLogicVec32 *xor_out_stream,
                      int reflect_out, int reflect_in, const svOpenArrayHandle h_size_stream)
{
    int i;
    svLogicVec32 *p1;

    int dim = svLength(h_size_stream, 1);
    int *array_of_array_size = (int *)calloc(dim + 1, sizeof(int));
    array_of_array_size[0] = dim;

    for (i = 0; i < dim; i ++) {
        p1 = (svLogicVec32 *) svGetArrElemPtr1(h_size_stream, i);
        array_of_array_size[i + 1] = p1->d;
    }

    vera_crc_dpi_array(return_stream, N, stream, stream_size, array_size,
                       index1, index2, init_stream, poly_stream, xor_out_stream,
                       reflect_out, reflect_in, array_of_array_size);
}

