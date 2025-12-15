/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/

#ifndef TLI_PACK_DATA
#define TLI_PACK_DATA

#include "systemc.h"
#include <string>
#include <vector>
#include <typeinfo>

//  Use defines to differenciate between VMM and UVM/OVM pack/unpack behavior
#define TLI_VMM_PACK 0
#define TLI_UVM_PACK 1
#define TLI_OVM_PACK 1

//  some helper fcts
bool tli_pack_data_isCharPtrOrString(const char*);
bool tli_pack_data_checkStringArray(const char*, const char*);
bool tli_pack_data_checkIsDynamicPointer(const char*);
bool tli_pack_data_isConstCharOrChar(const char* );

unsigned int tli_pack_data_getNrOfBytes(bool val );
unsigned int tli_pack_data_getNrOfBytes(char val );
unsigned int tli_pack_data_getNrOfBytes(signed char val );
unsigned int tli_pack_data_getNrOfBytes(unsigned char val );
unsigned int tli_pack_data_getNrOfBytes(short val );
unsigned int tli_pack_data_getNrOfBytes(unsigned short val );
unsigned int tli_pack_data_getNrOfBytes(int val );
unsigned int tli_pack_data_getNrOfBytes(unsigned int val );
unsigned int tli_pack_data_getNrOfBytes(long val );
unsigned int tli_pack_data_getNrOfBytes(unsigned long val ) ;
unsigned int tli_pack_data_getNrOfBytes(long long val );
unsigned int tli_pack_data_getNrOfBytes(unsigned long long val );
unsigned int tli_pack_data_getNrOfBytes(const char* val );
unsigned int tli_pack_data_getNrOfBytes(std::string val );
unsigned int tli_pack_data_getNrOfBytes(const sc_logic& val );
unsigned int tli_pack_data_getNrOfBytes(const sc_bv_base& val );
unsigned int tli_pack_data_getNrOfBytes(const sc_lv_base& val );
unsigned int tli_pack_data_getNrOfBytes(const sc_int_base& val );
unsigned int tli_pack_data_getNrOfBytes(const sc_uint_base& val );
unsigned int tli_pack_data_getNrOfBytes(const sc_signed& val );
unsigned int tli_pack_data_getNrOfBytes(const sc_unsigned& val );

// forward declaration of implementation class
class tli_pack_data_rep;

// VCS error reporting package
extern "C" {
void vcsMsgReportNoSource(const char *code);
void vcsMsgReportNoSource1(const char *code, const char *arg0);
}

class tli_pack_data {

    public:
      tli_pack_data(int useUVMorVMM=TLI_VMM_PACK);
      tli_pack_data(char* bfr, int useUVMorVMM=TLI_VMM_PACK);
      ~tli_pack_data();

    void setOVMPack();
    void setUVMPack();
    void setVMMPack();
    bool isOVMPack() const;
    bool isUVMPack() const;
    bool isVMMPack() const;
    //  resets the content to it's initial state. The content of the buffer is lost too.
    void reset();
     //  returns a pointer (not a copy) of the internal used buffer
    const char* getPackBuffer() const;
    //  get packed buffer size (size of internal used buffer)
    unsigned int getPackBufferSize() const;
    //  get next unused internal buffer index
    unsigned int getNextUnusedIndex() const;
    //  get next unused bit index (inside a "char" of buffer. Used by UVM/OVM
    unsigned int getNextUnusedBitIndex() const;
    //  internal offset (start index for next unpack call)
    unsigned int getOffset() const;
    //  get bit offset:  Used by UVM/OVM
    unsigned int getBitOffset() const;
    // resize internal buffer to new size "newBuffSize", existent 
    // buffer content is saved.
    void resizePackBuffer(unsigned int newBuffSize);
    //  copies the content of newBuffer into the internal buffer. newBuffer
    //  represents packed data.
    //  newBuffer is not deleted here because class is not owner of the Buffer
    void setPackBuffer(const char* newBuffer, unsigned int bufferSize, unsigned int nextUnusedIndex);
   //  newBuffer is not deleted here because class is not owner of the Buffer. Used by UVM/OVM
    void setPackBuffer(const char* newBuffer, unsigned int bufferSize,
                       unsigned int lastUnusedIndex, unsigned int lastUnusedBitIndex);
    //  upload packed data from C++/SC area to SV/VMM area
    void upload(void* ID=0);
    //  download the C++ packed data container(initiated by SV with an upload
    void download(void* ID=0);
    //  reset the buffer used within up/download for data exchange between SV-SC 
    void reset_updownload_buffer(void* ID=0);
    void reset_all_updownload_buffers();

    // pack and unpack SV class end marker for nested SV classes
    // [un]packClassBeginMarker handles the class-begin-markers in case of UVM
    // [un]packClassEndMarker creates class-end-markers in case of VMM and 
    // the argument specifies the number of "class-end-markers" to be packed/unpacked.
    tli_pack_data&   packClassBeginMarker();
    tli_pack_data&   packClassEndMarker(int ctr = 1);
    tli_pack_data& unpackClassBeginMarker();
    tli_pack_data& unpackClassEndMarker(int ctr = 1);

     //  assignment operator, content is copied(!)
     //  This means, even the internal state is copied.
    tli_pack_data& operator = (const tli_pack_data&);

     // PACK  methods
    tli_pack_data& operator << ( bool val );
    tli_pack_data& operator << ( char val );
    tli_pack_data& operator << ( signed char val );
    tli_pack_data& operator << ( unsigned char val );
    tli_pack_data& operator << ( short val );
    tli_pack_data& operator << ( unsigned short val );
    tli_pack_data& operator << ( int val );
    tli_pack_data& operator << ( unsigned int val );
    tli_pack_data& operator << ( long val );
    tli_pack_data& operator << ( unsigned long val );
    tli_pack_data& operator << ( long long val );
    tli_pack_data& operator << ( unsigned long long val );
    tli_pack_data& operator << ( const char* val );
    tli_pack_data& operator << ( std::string val );
    tli_pack_data& operator << ( const sc_logic& val );
    tli_pack_data& operator << ( const sc_bv_base& val );
    tli_pack_data& operator << ( const sc_lv_base& val );
    tli_pack_data& operator << ( const sc_int_base& val );
    tli_pack_data& operator << ( const sc_uint_base& val );
    tli_pack_data& operator << ( const sc_signed& val );
    tli_pack_data& operator << ( const sc_unsigned& val );

template <class T> tli_pack_data& operator << ( const std::vector<T>& val ) 
{
    const char* tName = typeid(val).name();

    // first pack the size of the vector before packing its elements
    int nElems = val.size();
    (*this) << nElems;
    if (isVMMPack()) {
        bool isTCharPtr = tli_pack_data_isCharPtrOrString(tName);
        if (!isTCharPtr) {
            unsigned int storedSize = (nElems == 0) ? 0:tli_pack_data_getNrOfBytes(val[0]);
            (*this) << storedSize;
        }
    }

    for (int i = 0; i < nElems; i++) {
      (*this) << val[i];
    }
    return (*this);
}

// operator '<<' is in conflict with "const char*" and with "const sc*"
template <class T> tli_pack_data& pack( const T& val, unsigned int nrOfElems= 0 )
{
    const char* tName = typeid(val).name();
    bool isPtr = tli_pack_data_checkIsDynamicPointer(tName);
      //  check for NULL-pointer, and in case of null-pointer pack a '0' for nrOfElems
    if (isPtr && val == 0) {
        nrOfElems = 0;
        (*this) << nrOfElems; 
        if (isVMMPack()) {
            bool isTCharPtr = tli_pack_data_isCharPtrOrString(tName);
            if (!isTCharPtr)
                  (*this) << nrOfElems;
        }
        return (*this);
    }

    int n =0;
    if (isPtr) {
        if(!nrOfElems) {
	    vcsMsgReportNoSource1("TLI-PACK-2", tName);
            (*this) << n;
            return(*this);
        }
    }
    n = nrOfElems;

    bool isStringArray = tli_pack_data_checkStringArray(tName, typeid(val[0]).name());
    unsigned int s1 = sizeof(val);
    unsigned int s2 = sizeof(*val);
    unsigned int s3 = tli_pack_data_getNrOfBytes(*val);
    if (nrOfElems == 0)
        n = s1/s2;

    // In case of UVM/OVM, numberOfElems are packed only in case of dyn. arrays
    if (isVMMPack() || ((isUVMPack() || isOVMPack()) && isPtr)) {
        (*this) << n;
    }
    if (isVMMPack()) {
        if (!isStringArray)
            (*this) << s3;
    }
    for (int i = 0; i < n; i++) {
      (*this) << val[i];
    }
    return (*this);
}

     // UNPACK  methods
    tli_pack_data& operator >> ( bool& val );
    tli_pack_data& operator >> ( char& val );
    tli_pack_data& operator >> ( signed char& val );
    tli_pack_data& operator >> ( unsigned char& val );
    tli_pack_data& operator >> ( short& val );
    tli_pack_data& operator >> ( unsigned short& val );
    tli_pack_data& operator >> ( int& val );
    tli_pack_data& operator >> ( unsigned int& val );
    tli_pack_data& operator >> ( long& val );
    tli_pack_data& operator >> ( unsigned long& val );
    tli_pack_data& operator >> ( long long& val );
    tli_pack_data& operator >> ( unsigned long long& val );
    tli_pack_data& operator >> ( char*&  val );
    tli_pack_data& operator >> ( std::string& val );
    tli_pack_data& operator >> ( sc_logic& val );
    tli_pack_data& operator >> ( sc_bv_base& val );
    tli_pack_data& operator >> ( sc_lv_base& val );
    tli_pack_data& operator >> ( sc_int_base& val );
    tli_pack_data& operator >> ( sc_uint_base& val );
    tli_pack_data& operator >> ( sc_signed& val );
    tli_pack_data& operator >> ( sc_unsigned& val );

template <class T> tli_pack_data& operator >> ( std::vector<T>& val )
{
    const char* tName = typeid(val).name();
    bool isTCharPtr = tli_pack_data_isCharPtrOrString(tName);

    val.clear();
    int nElems;
    (*this) >> nElems;
    if (isVMMPack()) {
        if (!isTCharPtr) {
            unsigned int storedSize;
            (*this) >> storedSize;
        }
    }
    for (int i = 0; i < nElems; i++) {
      T t;
      (*this) >> t;
      val.push_back(t);
    }
    return (*this);
}
// Helper function:  unpack array elements
template <class T> tli_pack_data& unpackArrayElems( T& val, unsigned int nrOfElems, bool upCount=true )
{
    unsigned int i;
    if (upCount) {
        for (i = 0; i < nrOfElems; i++)
            (*this) >> val[i];
    } else {
        for (i = nrOfElems; i > 0; i--)
            (*this) >> val[i-1];
    }
    return (*this);
}
// Helper function: dynamic arrays of basic types are allocated within this method
template <class T> tli_pack_data& unpackDynArray(T*& val, unsigned int nElems, bool isCharArray, bool isStringArray, bool isChar)
{
    //  allocate memory
    val = new T[nElems+1];
    if ( (!isChar || isCharArray) && !isStringArray) {
        if (isVMMPack()) {
            unsigned int storedSize;
            (*this) >> storedSize;
        }
        unpackArrayElems(val, nElems);
    } else {
        unpackArrayElems(val, nElems, isStringArray);
    }
    return (*this);
}
// Dynamic arrays of  basic types are allocated within this method
template <class T> tli_pack_data& unpackDynArray( T& val, bool isCharArray=false) {
// static arrays as function arguments are causing a compile error. No check required. 
    unsigned int storedSize;
    unsigned int nElems;
    const char* typeN;
    const char* tName = typeid(val).name();
    bool isDynPtr = tli_pack_data_checkIsDynamicPointer(tName);
    if (isDynPtr) 
        typeN = &tName[1];
    else
        typeN = typeid(val[0]).name();
       
    bool isStringArray = tli_pack_data_checkStringArray(tName, typeN);
    bool isChar = tli_pack_data_isConstCharOrChar(typeN);

    (*this) >> nElems;
    if ((isUVMPack() || isOVMPack()) && (nElems >> 3) > getPackBufferSize()) {
       vcsMsgReportNoSource1("TLI-PACK-5",tName);
       return (*this);
    }
    if (isDynPtr && nElems == 0) { 
         // required for VMM DA storage
        if (isCharArray || !tli_pack_data_isCharPtrOrString(tName)) {
            if (isVMMPack()) {
                (*this) >> storedSize;
            }
         }
         return (*this);
    }
    if (isDynPtr) {
        if (!isCharArray) {
           isStringArray = isStringArray ? 
               isStringArray : tli_pack_data_isCharPtrOrString(tName);
        }
        return unpackDynArray(val, nElems, isCharArray, isStringArray, isChar);
    }
    if ( (!isChar || isCharArray) && !isStringArray) {
        if (isVMMPack()) {
            (*this) >> storedSize;
        }
        unpackArrayElems(val, nElems);
    } else {
        unpackArrayElems(val, nElems, isStringArray);
    }

    //  Depends on VMM, whether \0  is part of a char* or not
    //  must distinguish between string and byte-array from VMM
    if (isChar && !isCharArray) {
        // P80000979-134568: use memset instead of val[nElems] = '\0' because gcc 7 is more restrictive with templates
        memset((void*) (&val[nElems]),0,sizeof(char));
    }
    return(*this);
}

// operator '<<' is in conflict with "const char*"  and "const sc_*"
template <class T> tli_pack_data& unpackArray( T& val, bool isCharArray=false) {
    if (val==0) {
         vcsMsgReportNoSource("TLI-PACK-6");
         return (*this);
    }
    unsigned int storedSize;
    unsigned int nElems;
    const char* tName = typeid(val).name();
    const char* typeN = typeid(val[0]).name();
    bool isStringArray = tli_pack_data_checkStringArray(tName, typeN);
    bool isChar = tli_pack_data_isConstCharOrChar(typeN);
    bool isDynPtr = tli_pack_data_checkIsDynamicPointer(tName);

    if ((isUVMPack() || isOVMPack()) && isDynPtr) {
        vcsMsgReportNoSource1("TLI-PACK-7", tName);
        return (*this);
    }

    if (isUVMPack()) {
        unsigned int s1 = sizeof(val);
        unsigned int s2 = sizeof(*val);
        nElems = s1/s2;
        unpackArrayElems(val, nElems);
        return (*this);
    }
    (*this) >> nElems;
    if (!isDynPtr && isVMMPack() ) {
        unsigned int s1 = sizeof(val);
        unsigned int s2 = sizeof(*val);

        unsigned int nE = s1/s2;
        if (nE < nElems) {
            vcsMsgReportNoSource1("TLI-PACK-8", tName);
        }
    }
    if ( (!isChar || isCharArray) && !isStringArray) {
        (*this) >> storedSize;
        unpackArrayElems(val, nElems);
    } else {
        unpackArrayElems(val, nElems, isStringArray);
    }
    //  must distinguish between string and byte-array from VMM
    if (isChar && !isCharArray) {
        // P80000979-134568: use memset instead of val[nElems] = '\0' because gcc 7 is more restrictive with templates
        memset((void*) (&val[nElems]),0,sizeof(char));
    }
    return(*this);
}

template <class T, class U> tli_pack_data& unpackArray( T& val, U&, bool isCharArray=false) {
    return unpackArray(val,isCharArray);
}

    protected:
           // implementation of pack/unpack routines
       tli_pack_data_rep* m_rep;
};
// prints contents of a tli_pack_data object
std::ostream& operator<< (std::ostream&, const tli_pack_data&);
#endif
