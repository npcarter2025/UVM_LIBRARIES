/***************************************************************************
   SYNOPSYS CONFIDENTIAL -- This is an unpublished, proprietary work of
   Synopsys, Inc., and is fully protected under copyright and trade secret
   laws. You may not view, use, disclose, copy, or distribute this file or
   any information contained herein except pursuant to a valid written
   license from Synopsys.
 ***************************************************************************/

#ifndef RADIFY_SRC_UNIZFE_ZDPI_ZDPI_GEN_UTILS_HH
#define RADIFY_SRC_UNIZFE_ZDPI_ZDPI_GEN_UTILS_HH

#include <cstdio>
#include <pthread.h>
#include <sstream>
#include <string>
#include <vector>
#include <utility>

typedef std::vector< std::pair<std::string, unsigned int> > signalDB;
typedef std::vector< std::pair<std::string, unsigned int> >::iterator signalDBIter;

bool zebu_isZdpiDiag();
void zebu_zdpiError(const std::string& msg);
void* zebu_doWriteRegisters(void* data);
void zebu_asyncWB(signalDB* signals);
std::string zebu_makeSigFullPath(const std::string& path, const std::string& var);
bool zebu_writeSignal(const std::string& fullPath, const unsigned int* value);
bool zebu_isOfflineMode();

#define ZDPI_DBG(...) \
    if (zebu_isZdpiDiag()) {printf ("ZDPI: "); printf(__VA_ARGS__);}

extern pthread_mutex_t zdpi_int_mutex;

#endif
