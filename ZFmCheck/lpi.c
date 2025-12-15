/*
 * Copyright (C) 2018 Synopsys, Inc. All Rights Reserved.
*/

#include "vpi_user.h"
#include "veriuser.h"
#include "acc_user.h"
#include "vpi_user.h"
#include "sv_vpi_user.h"
#include "mhpi_user.h"
#include "vhpi_user.h"
#include <stdio.h>
#include <stdlib.h>
#define __USE_GNU 1
#include <dlfcn.h>

//mhpi_snps.h
#define  mhpiX 1
#define  mhpi0 2
#define  mhpi1 3
#define  mhpiZ 4

/*
#define vpiBinStrVal 1
#define vpiOctStrVal 2
#define vpiDecStrVal 3
#define vpiHexStrVal 4
#define vpiScalarVal 5
#define vpiIntVal 6
#define vpiRealVal 7
#define vpiStringVal 8
#define vpiVectorVal 9
#define vpiStrengthVal 10
#define vpiTimeVal 11
#define vpiObjTypeVal 12
#define vpiSuppressVal 13
#define vpiShortIntVal 14
#define vpiLongIntVal 15
#define vpiShortRealVal 16
#define vpiRawTwoStateVal 17
#define vpiRawFourStateVal 18
 */
/* MHPI Callback Reasons */
typedef enum {
    mhpiCbInvalidReason,
    mhpiCbStartOfSimulation,
    /*vhpiCbStartOfSimulation*/
    /*vpi cbStartOfSimulation*/
    mhpiCbEndOfSimulation,
    /*vhpiCbEndOfSimulation*/
    /*vpi cbEndOfSimulation*/
    mhpiCbStartOfRestart,
    /*vhpiCbStartOfRestart*/
    /*vpi cbStartOfRestart*/
    mhpiCbEndOfRestart,
    /*vhpiCbEndOfRestart*/
    /*vpi cbEndOfReset*/
    mhpiCbStartOfSave,
    /*vhpiCbStartOfSave*/
    /*vpi cbStartOfSave*/
    mhpiCbEndOfSave,
    /*vhpiCbEndOfSave*/
    /*vpi cbEndOfSave*/
    mhpiCbReadWriteSynch,
    /*vhpiCbLastDeltaCycle*/
    /*vpi cbReadWriteSynch*/
    mhpiCbReadOnlySynch,
    /*vhpiCbEndOfTimeStep*/
    /*vpi cbReadOnlySynch*/
    mhpiCbAfterDelay,
    /*vhpiCbAfterDelay*/
    /*vpi cbAfterDelay*/
    mhpiCbValueChange,
    /*vhpiCbValueChange*/
    /*vpi cbValueChange*/
    mhpiCbStartOfReset,
    /*vhpiCbStartOfReset*/
    /*vpi cbStartOfReset*/
    mhpiCbEndOfReset,
    /*vhpiCbEndOfReset*/
    /*vpi cbEndOfReset*/
    mhpiCbStartOfSubpCall,
    /*vhpiCbStartOfSubpCall*/
    /*vpi cbStartOfFrame*/
    mhpiCbEndOfSubpCall,
    /*vhpiCbEndOfSubpCall*/
    /*vpi cbEndOfFrame*/
    mhpiCbPreEndOfSubpCall,
    /*vhpi ???????*/
    /*vpi cbPreEndOfFrame*/
    mhpiCbNextTimeStep,
    /*vhpiCbNextTimeStep*/
    /*vpi cbNextSimTime*/
    mhpiCbEnterThread,
    /*vhpi ???????*/
    /*vpi cbEnterThread*/
    mhpiCbInitialization,
    /*vhpiCbInitialization*/
    /*vpi ???????*/
    mhpiCbEnterInteractive,
    /*vhpiCbEnterInteractive */
    /* vpi cbEnterInteractive */
    mhpiCbSvaStart,
    /*cbAssertionStart*/
    mhpiCbSvaSuccess,
    /*cbAssertionSuccess*/
    mhpiCbSvaFailure,
    /*cbAssertionFailure*/
    mhpiCbEndOfThread
        /*vhpi ???????*/
        /*vpi cbEndOfThread*/
} mhpiCbReasonT;

typedef struct mhpiCbDataS mhpiCbDataSDef;
typedef int (*mhpiCbfT)(mhpiCbDataSDef*);

typedef struct mhpiCbDataS {
    mhpiCbReasonT reason;                         /* callback reason */
    mhpiCbfT      cbf;                            /* call routine */
    mhpiHandleT   obj;                            /* trigger object */
    mhpiTimeT     *time;                          /* callback time */
    mhpiValueT    *value;                         /* trigger object value */
    /*            index;             ??????          index of the memory word or
                  var select that changed */
    void          *user_data;
} mhpiCbDataT;

typedef int (*mhpiCbfnT)(void*);
extern mhpiHandleT mhpi_register_cb (mhpiCbReasonT reason, mhpiHandleT mhpiObjHdl,
        mhpiTimeT* time, void* cbUserData,
        mhpiCbfnT cbf);
void CBCallVhpi(vhpiCbDataT *cd);

typedef struct {
    mhpiHandleT src;
    mhpiHandleT dest;
}MhpiUserData;

typedef struct {
    vhpiHandleT src;
    vhpiHandleT dest;
}VhpiUserData;

mhpiTimeT mhpi_time = {0, 0, 0};

s_vpi_time vpi_time = {vpiSimTime, 0, 0, 0};

typedef enum {
    ucliActionNone = 0,
    ucliVpiIterate,
    ucliVpiHandle,
    ucliActionUnknown
} ucliActionT;

void SetVpiSkipEncryptCheck(int isEncrypted, vpiHandle h, ucliActionT aId, int pId, bool skipOff) {
    if (!h) return;
    if (isEncrypted == -1) { // unknown
        isEncrypted = vpi_get(vpiIsProtected, h);
    }
    if (!isEncrypted) return;
    // The info (int) made here is parsed in VPI UcliSkipEncryptCheck::setUcliSkipEncryptCheck()
    vcsUcliVpiCheck((handle)h, (int)((pId << 8) + (skipOff << 7) + aId));
}


int GetArgValue(vpiHandle it, s_vpi_value *val, int type)
{
    if (!it) return 0;
    vpiHandle arg = vpi_scan(it);
    if (!arg) return 0;
    if (type < 1 && type > 18) {
        printf("CheckAndAssign: wrong vpi value type is given %d\n", type);
        return 0;
    }

    (void)memset(val, 0x0, sizeof( s_vpi_value ) );
    val->format = type;
    vpi_get_value(arg, val);
    return 1;
}

void MhpiAssignValue(mhpiHandleT src, mhpiHandleT dest, int size, int type)
{
    mhpiValueT val;
    val.format = type;
    mhpiPliT plit = mhpi_get(mhpiPliP, src); 
    if (plit == mhpiVhpiPli) {
#ifdef DEBUG_ZFM_VPI_VHDL
        const char *srcName = mhpi_get_str(mhpiFullNameP, src);
        const char *destName = mhpi_get_str(mhpiFullNameP, dest);
        printf("MhpiAssignValue src is vhdl: srcName= %s, destName=%s \n", srcName, destName);
#endif
        switch (type) {
        case mhpi4LogicVecVal: 
        {
            int n = (size + 31) >> 5;
            val.value.logic4Vec = (mhpi4LogicVecValT*)malloc(n* sizeof(mhpi4LogicVecValT));
            break;
        }
        case mhpiStrVal:
        {
            val.value.str = (char*)malloc(sizeof(char) * 128);
            break;
        }
        case mhpi9LogicVecVal:
        {
            int n = (size + 31) >> 5;
            val.value.logic9Vec = (mhpiBitT*)malloc(n * sizeof(mhpiBitT));
            break;
        }
        default:
        {
        }
        }
    }
#ifdef DEBUG_ZFM_VPI
    else {
        const char *srcName = mhpi_get_str(mhpiFullNameP, src);
        const char *destName = mhpi_get_str(mhpiFullNameP, dest);
        printf("MhpiAssignValue src is verilog: srcName= %s, destName=%s \n", srcName, destName);
    }
#endif


    if (0 == mhpi_get_value(src, &val)) {
        int dt = mhpi_get(mhpiTypeKindP, dest);
        if (dt == mhpiTypeTimeK) {
            mhpiValueT nVal;
            nVal.format = mhpiTimeVal;
            mhpiTimeT t;
            if (type == mhpi4LogicVecVal) {
                t.low = val.value.logic4Vec[0].aVal;
                t.high = val.value.logic4Vec[1].aVal;
            }
            else {
                static char msgPrinted = 0;
                if (msgPrinted == 0) {
                    printf("TBContAssign internal error: assign non-4logic vector to a time type signal!\n");
                    msgPrinted++; 
                }
            }
            nVal.value.time = &t;
            mhpi_put_value(dest, &nVal, mhpiNoDelay, NULL);
        } else if(dt == mhpiTypeIntK){ // when vhdl source has integer range type inside a record.
            val.format = mhpiIntVal;
            if(type == mhpi4LogicVecVal)
                val.value.integer = val.value.logic4Vec[0].aVal;
            mhpi_put_value(dest, &val, mhpiNoDelay, NULL);
        } else{
            mhpi_put_value(dest, &val, mhpiNoDelay, NULL);
        }
    } else {
#ifdef DEBUG_ZFM_VPI
        printf("CBCallMhpi failed to get src value\n");
#endif
    }
    if (plit == mhpiVhpiPli) {
        switch (type) {
        case mhpi4LogicVecVal: 
        {
            free(val.value.logic4Vec);
            break;
        }
        case mhpiStrVal:
        {
            free(val.value.str);
            break;
        }
        case mhpi9LogicVecVal:
        {
            free(val.value.logic9Vec);
            break;
        }
        default:
        {
        }
        }
    }
}

int CBCallMhpi(void *ud)
{
    struct t_cb_data *mcd = (struct t_cb_data*)ud;
    MhpiUserData *mud = (MhpiUserData *)mcd->user_data;
    int type = mhpi_get(mhpiTypeKindP, mud->src);
    int size = mhpi_get(mhpiSizeP, mud->src);
#ifdef DEBUG_ZFM_VPI
    const char *name = mhpi_get_str(mhpiFullNameP, mud->src);
    const char *name2 = mhpi_get_str(mhpiFullNameP, mud->dest);
    printf("CBCallMhpi on src=%s, dest= %s\n", name, name2);
#endif
    switch (type) {
    case mhpiTypeLogicK:
    {
        if (size > 1) {
            MhpiAssignValue(mud->src, mud->dest, size, mhpi4LogicVecVal);
        } else {
            MhpiAssignValue(mud->src, mud->dest, size, mhpiLogicVal);
        }
        break;
    }
    case mhpiTypeEnumK:
    case mhpiTypeBitK:
    {
        if (size > 1) {
            MhpiAssignValue(mud->src, mud->dest, size, mhpiBitVecVal);
        } else {
            MhpiAssignValue(mud->src, mud->dest, size, mhpiBitVal);
        }
        break;
    }
    case mhpiTypeIntK:
    {
        MhpiAssignValue(mud->src, mud->dest, size, mhpiIntVal);
        break;
    }
    case mhpiTypeRealK:
    {
        MhpiAssignValue(mud->src, mud->dest, size, mhpiRealVal);
        break;
    }
    case mhpiTypeTimeK:
    {
        MhpiAssignValue(mud->src, mud->dest, size, mhpiTimeVal);
        break;
    }
    default:
    {
        break;
    }
    }
    return 0;
}

void MhpiRegisterCB(mhpiHandleT src, mhpiHandleT dest, mhpiPliT plit)
{
    const char *srcName = mhpi_get_str(mhpiFullNameP, src);
    if (plit == mhpiVhpiPli) {
        VhpiUserData *mud = (VhpiUserData*)malloc(sizeof(VhpiUserData));
        mud->src = src;
        mud->dest = dest;
        vhpiCbDataT cbData;
        cbData.reason = vhpiCbValueChange;
        cbData.cbf = CBCallVhpi;
        cbData.time = NULL;
        cbData.value = NULL;
        cbData.user_data = mud;
        vhpiHandleT vhSrc = mhpi_get_vhpi_handle(src);
        cbData.obj = vhSrc;
        vhpiHandleT ret = vhpi_register_cb(&cbData, vhpiReturnCb);
        if (ret != NULL) {
            printf("Register on vhdl name %s done!", srcName);
        } else {
            printf("Register on vhdl name %s fail!", srcName);
        }
    } else if (plit == mhpiVpiPli) {
        MhpiUserData *mud = (MhpiUserData*)malloc(sizeof(MhpiUserData));
        mud->src = src;
        mud->dest = dest;
        mhpiCbDataT cbData;
        cbData.reason = mhpiCbValueChange;
        cbData.obj = src;
        cbData.time = &mhpi_time;
        cbData.user_data = mud;

        cbData.cbf = CBCallMhpi;
        mhpi_register_cb(mhpiCbValueChange, src, NULL, (void*)mud, CBCallMhpi);
    } else {
        printf("TBContAssign internal error: register failed on signal %s, unsupported language type !\n", srcName);
    }
}

int need_split(vhpiHandleT arrayHandle)
{
    vhpiHandleT tmpH, tmpH1=(vhpiHandleT)0;
    vhpiHandleT subtype=(vhpiHandleT)0;
    vhpiHandleT type=(vhpiHandleT)0;
    int retval=0;
    char *name;
    tmpH = vhpi_handle(vhpiSubtype,arrayHandle);
    if(tmpH) {
        tmpH1 = vhpi_handle(vhpiBaseType, tmpH);
        if(tmpH1) {
            vhpi_release_handle(tmpH);
            tmpH = vhpi_handle(vhpiElemSubtype, tmpH1);
            if(tmpH) {
                vhpi_release_handle(tmpH1);
                tmpH1 = vhpi_handle(vhpiBaseType, tmpH);
                vhpi_release_handle(tmpH);
                tmpH = NULL;
            }
        }
    }

    if(tmpH1) {
        subtype = vhpi_handle(vhpiSubtype, arrayHandle);
        type = vhpi_handle(vhpiBaseType, subtype);

        if( vhpi_get(vhpiIsCompositeP,tmpH1)) {
            retval=1;
        } else if((vhpi_get(vhpiKindP, type) == vhpiArrayTypeDeclK) &&
                (vhpi_get(vhpiNumDimensionsP, vhpi_handle(vhpiBaseType, arrayHandle)) > 1)) {
            /* MDA */
            retval=1;
        } else { /* vector of eunm type, include Std_logic, Bit, Boolean */
            name = vhpi_get_str(vhpiNameP, tmpH1);
            if(!(strcmp(name, "STD_ULOGIC") && strcmp(name, "STD_LOGIC")
                        && strcmp(name, "STD_LOGIC_1164") && strcmp(name, "BIT"))) {
                retval = 0;
            } else {
                retval=1;
            }
        }
        vhpi_release_handle(tmpH1);
    } else
        retval=-1;

    //    vhpi_release_handle(tmpH1);
    //    vhpi_release_handle(subtype);
    //    vhpi_release_handle(type);
    return retval;
}

void CBCallVhpi(vhpiCbDataT *cd)
{
    VhpiUserData *mud = (VhpiUserData *)cd->user_data;
    int size = mhpi_get(mhpiSizeP, mud->src);
    int type = mhpi_get(mhpiTypeKindP, mud->src);
    switch (type) {
    case mhpiTypeArrayK:
    {
        MhpiAssignValue(mud->src, mud->dest, size, mhpi4LogicVecVal);
        break;
    }
    case mhpiTypeBitK:
    {
        if (size > 1) {
            MhpiAssignValue(mud->src, mud->dest, size, mhpiBitVecVal);
        } else {
            MhpiAssignValue(mud->src, mud->dest, size, mhpiBitVal);
        }
        break;
    }
    case mhpiTypeLogicK:
    {
        if (size > 1) {
            MhpiAssignValue(mud->src, mud->dest, size, mhpi4LogicVecVal);
        } else {
            MhpiAssignValue(mud->src, mud->dest, size, mhpiLogicVal);
        }
        break;
    }
    case mhpiTypeIntK:
    {
        MhpiAssignValue(mud->src, mud->dest, size, mhpiIntVal);
        break;
    }
    case mhpiTypeRealK:
    {
        MhpiAssignValue(mud->src, mud->dest, size, mhpiRealVal);
        break;
    }
    case mhpiTypeTimeK:
    {
        MhpiAssignValue(mud->src, mud->dest, size, mhpiTimeVal);
        break;
    }
    default:
    {
        break;
    }
    }
}

void RegisterCBOnSigMhpi(mhpiHandleT dest, mhpiHandleT src)
{
    if (src == NULL || dest == NULL) 
    {
        return;
    }
    int st = mhpi_get(mhpiTypeKindP, src);
    int dt = mhpi_get(mhpiTypeKindP, dest);
    const char *srcName = mhpi_get_str(mhpiFullNameP, src);
#ifdef DEBUG_ZFM_VPI_VHDL

    const char *destName = mhpi_get_str(mhpiFullNameP, dest);
    printf("RegisterCBOnSigMhpi: srcName= %s, st = %d, destName=%s dt = %d\n", srcName, st, destName, dt);
#endif

    mhpiPliT plit = mhpi_get(mhpiPliP, src); 
    if (plit == mhpiVhpiPli) {
        vhpiHandleT vhSrc = mhpi_get_vhpi_handle(src);
        if (!need_split(vhSrc)) {
            MhpiRegisterCB(src, dest, plit);
            return;
        }
    }

    bool isEncrypted = -1;
    switch(st) {
    case mhpiTypeArrayK:
    {
        vpiHandle srcVpi = mhpi_get_vpi_handle(src);
        SetVpiSkipEncryptCheck(isEncrypted, srcVpi, ucliVpiIterate, vpiVariables, false);
        mhpiHandleT srcIt = mhpi_iterator(mhpiIndexedNames, src);
        SetVpiSkipEncryptCheck(isEncrypted, srcVpi, ucliVpiIterate, vpiVariables, true);

        vpiHandle destVpi = mhpi_get_vpi_handle(dest);
        SetVpiSkipEncryptCheck(isEncrypted, destVpi, ucliVpiIterate, vpiVariables, false);
        mhpiHandleT destIt = mhpi_iterator(mhpiIndexedNames, dest);
        SetVpiSkipEncryptCheck(isEncrypted, destVpi, ucliVpiIterate, vpiVariables, false);
        mhpiHandleT srcItem, destItem;
        while (srcItem = mhpi_scan(srcIt)) {
            destItem = mhpi_scan(destIt);
            RegisterCBOnSigMhpi(destItem, srcItem);
        }
        break;
    }
    case mhpiTypeRecordK:
    {
        vpiHandle srcVpi = mhpi_get_vpi_handle(src);
        SetVpiSkipEncryptCheck(isEncrypted, srcVpi, ucliVpiIterate, vpiVariables, false);
        mhpiHandleT srcIt = mhpi_iterator(mhpiSelectedNames, src);
        SetVpiSkipEncryptCheck(isEncrypted, srcVpi, ucliVpiIterate, vpiVariables, true);

        vpiHandle destVpi = mhpi_get_vpi_handle(dest);
        SetVpiSkipEncryptCheck(isEncrypted, destVpi, ucliVpiIterate, vpiVariables, false);
        mhpiHandleT destIt = mhpi_iterator(mhpiSelectedNames, dest);
        SetVpiSkipEncryptCheck(isEncrypted, destVpi, ucliVpiIterate, vpiVariables, true);

        mhpiHandleT srcItem, destItem;
        while (srcItem = mhpi_scan(srcIt)) {
            destItem = mhpi_scan(destIt);
            RegisterCBOnSigMhpi(destItem, srcItem);
        }
        break;
    }
    default:
    {
        MhpiRegisterCB(src, dest, plit);
    }
    }
}

void InstantAssign(mhpiHandleT dest, mhpiHandleT src)
{
    if (src == NULL || dest == NULL) 
    {
        return;
    }

    int st = mhpi_get(mhpiTypeKindP, src);
    int size = mhpi_get(mhpiSizeP, src);
#ifdef DEBUG_ZFM_VPI
    const char *srcName = mhpi_get_str(mhpiFullNameP, src);
    const char *destName = mhpi_get_str(mhpiFullNameP, dest);

    printf("InstantAssign on src=%s,  dest=%s\n", srcName, destName);
#endif
    switch(st) {
    case mhpiTypeArrayK:
    {
        mhpiHandleT srcIt = mhpi_iterator(mhpiIndexedNames, src);
        mhpiHandleT destIt = mhpi_iterator(mhpiIndexedNames, dest);
        mhpiHandleT srcItem, destItem;
        while (srcItem = mhpi_scan(srcIt)) {
            destItem = mhpi_scan(destIt);
            InstantAssign(destItem, srcItem);
        }
        break;
    }
    case mhpiTypeRecordK:
    {
        mhpiHandleT srcIt = mhpi_iterator(mhpiSelectedNames, src);
        mhpiHandleT destIt = mhpi_iterator(mhpiSelectedNames, dest);
        mhpiHandleT srcItem, destItem;
        while (srcItem = mhpi_scan(srcIt)) {
            destItem = mhpi_scan(destIt);
            InstantAssign(destItem, srcItem);
        }
        break;
    }
    case mhpiTypeLogicK:
    {
        if (size > 1) {
            MhpiAssignValue(src, dest, size, mhpi4LogicVecVal);
        } else {
            MhpiAssignValue(src, dest, size, mhpiLogicVal);
        }
        break;
    }
    case mhpiTypeEnumK:
    case mhpiTypeBitK:
    {
        if (size > 1) {
            MhpiAssignValue(src, dest, size, mhpiBitVecVal);
        } else {
            MhpiAssignValue(src, dest, size, mhpiBitVal);
        }
        break;
    }
    case mhpiTypeIntK:
    {
        MhpiAssignValue(src, dest, size, mhpiIntVal);
        break;
    }
    case mhpiTypeRealK:
    {
        MhpiAssignValue(src, dest, size, mhpiRealVal);
        break;
    }
    case mhpiTypeTimeK:
    {
        MhpiAssignValue(src, dest, size, mhpiTimeVal);
        break;
    }
    default:
    {
        break;
    }
    }
}

//similar havior as procedure assignment
//use inside blocks
void TBProcAssign()
{
    vpiHandle call = vpi_handle(vpiSysTfCall, null);
    vpiHandle it_arg = vpi_iterate(vpiArgument, call);

    s_vpi_value strVal;
    if (1 != GetArgValue(it_arg, &strVal, vpiStringVal)) {
        return;
    }
    char *sig1 = strVal.value.str;
    if (sig1 == NULL) {
        printf("TBProcAssign warning: dest signal name is not given!\n");
        return;
    } else {
        sig1 = strdup(strVal.value.str);
    }
    mhpiHandleT destSig = mhpi_handle_by_name(sig1, NULL);


    if (1 != GetArgValue(it_arg, &strVal, vpiStringVal)) {
        free(sig1);
        return;
    }
    const char *sig2 = strVal.value.str;
    if (sig2 == NULL) {
        printf("TBProcAssign warning: source signal name is not given!\n");
        return;
    } else {
        sig2 = strdup(strVal.value.str);
    }

    mhpiHandleT  srcSig = mhpi_handle_by_name(sig2, NULL);
    if (NULL == srcSig) {
        printf("TBProcAssign warning: failed to get signal handle for name %s, assignment \"%s=%s\" will not happen!\n",
                sig2, sig1, sig2);
        free(sig1);
        free(sig2);
        return;
    } 
    if (NULL == destSig) {
        printf("TBProcAssign warning: failed to get signal handle for name %s, assignment \"%s=%s\" will not happen!\n",
                sig1, sig1, sig2);
        free(sig1);
        free(sig2);
        return;
    } 

    InstantAssign(destSig, srcSig);
    free(sig1);
    free(sig2);
}

//Similar behavior as continuous assignment
void TBContAssign()
{
    vpiHandle call = vpi_handle(vpiSysTfCall, null);
    vpiHandle it_arg = vpi_iterate(vpiArgument, call);

    s_vpi_value strVal;
    if (1 != GetArgValue(it_arg, &strVal, vpiStringVal)) {
        return;
    }
    char *sig1 = strVal.value.str;
    if (sig1 == NULL) {
        printf("TBContAssign warning: dest signal name is not given!\n");
        return;
    } else {
        sig1 = strdup(strVal.value.str);
    }
    mhpiHandleT destSig = mhpi_handle_by_name(sig1, NULL);


    if (1 != GetArgValue(it_arg, &strVal, vpiStringVal)) {
        free(sig1);
        return;
    }
    const char *sig2 = strVal.value.str;
    if (sig2 == NULL) {
        printf("TBContAssign warning: source signal name is not given!\n");
        return;
    } else {
        sig2 = strdup(strVal.value.str);
    }

    mhpiHandleT  srcSig = mhpi_handle_by_name(sig2, NULL);
    if (NULL == srcSig) {
        printf("TBContAssign warning: failed to get signal handle for name %s, assignment \"%s=%s\" will not happen!\n",
                sig2, sig1, sig2);
        free(sig1);
        free(sig2);
        return;
    } 
    if (NULL == destSig) {
        printf("TBContAssign warning: failed to get signal handle for name %s, assignment \"%s=%s\" will not happen!\n",
                sig1, sig1, sig2);
        free(sig1);
        free(sig2);
        return;
    } 

    InstantAssign(destSig, srcSig);
    RegisterCBOnSigMhpi(destSig, srcSig);
    free(sig1);
    free(sig2);
}


void MphiSetUndrivenToZero(mhpiHandleT sig)
{
    int st = mhpi_get(mhpiTypeKindP, sig);
    switch(st) {
    case mhpiTypeArrayK:
    {
        mhpiHandleT sigIt = mhpi_iterator(mhpiIndexedNames, sig);
        mhpiHandleT sigItem;
        while (sigItem = mhpi_scan(sigIt)) {
            MphiSetUndrivenToZero(sigItem);
        }
        break;
    }
    case mhpiTypeLogicK:
    {
        mhpiValueT val;
        val.format = mhpiLogicVal;
        mhpi_get_value(sig, &val);
        if(val.value.bit == mhpiZ) {
            mhpiValueT nVal;
            nVal.format = mhpiLogicVal;
            nVal.value.bit = mhpi0;
            mhpi_put_value(sig, &nVal, mhpiNoDelay, NULL);
#ifdef DEBUG_ZFM_VPI
            const char *sigName = mhpi_get_str(mhpiFullNameP, sig);
            printf("set undriven signal %s to 0\n", sigName);
#endif
        }
    }
    default:
    {
        break;
    }
    }
}

void InitialUndrivenSig()
{
    vpiHandle call = vpi_handle(vpiSysTfCall, null);
    vpiHandle it_arg = vpi_iterate(vpiArgument, call);
    s_vpi_value strVal;
    if (1 != GetArgValue(it_arg, &strVal, vpiStringVal)) {
        return;
    }
    const char *instPath = strVal.value.str;

    mhpiHandleT modH = mhpi_handle_by_name(instPath, NULL);
    mhpiHandleT it = mhpi_iterator(mhpiSigDecls, modH);
    mhpiHandleT sig;
    while (sig=mhpi_scan(it)) {
        MphiSetUndrivenToZero(sig);
    }
}

void CheckAndAssign()
{
    vpiHandle call = vpi_handle(vpiSysTfCall, null);
    vpiHandle it_arg = vpi_iterate(vpiArgument, call);
    s_vpi_value strVal;
    if (1 != GetArgValue(it_arg, &strVal, vpiStringVal)) {
        return;
    }
    const char *sig = strVal.value.str;
    if (sig == NULL) {
        printf("CheckAndAssign: signal name not given!\n");
        return;
    }
    s_vpi_value intVal;
    if (1 != GetArgValue(it_arg, &intVal, vpiIntVal)) {
        return;
    }
    int type = intVal.value.integer;

    s_vpi_value val;
    if (1 != GetArgValue(it_arg, &val, type)) {
        return;
    }
    vpiHandle hSig = vpi_handle_by_name(sig, null);
    if (hSig)
    {
        vpiHandle evt = vpi_put_value(hSig, &val, NULL, vpiNoDelay);
    } else {
        printf("CheckAndAssign: failed to get signal handle for name %s!\n", sig);
    }
}
