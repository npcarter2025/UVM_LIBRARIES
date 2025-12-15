/***************************************************************************
   SYNOPSYS CONFIDENTIAL -- This is an unpublished, proprietary work of
   Synopsys, Inc., and is fully protected under copyright and trade secret
   laws. You may not view, use, disclose, copy, or distribute this file or
   any information contained herein except pursuant to a valid written
   license from Synopsys.
 ***************************************************************************/

#include <cstdlib>
#include <iostream>
#include "libZebu.hh"

#include "zdpi_gen_utils.hh"

pthread_mutex_t zdpi_int_mutex = PTHREAD_MUTEX_INITIALIZER;

bool zebu_isZdpiDiag()
{
    static bool zdpiDiag = (getenv("SNPS_ZEBU_INTERNAL_ZDPIGEN_DIAG") != NULL);
    return zdpiDiag;
}

void zebu_zdpiError(const std::string& msg)
{
    std::cerr << "ZDPI-ERROR: " << msg << std::endl;
    exit(1);
}

void* zebu_doWriteRegisters(void* data)
{
    pthread_mutex_lock(&zdpi_int_mutex);
    ZDPI_DBG("WRITE_REG THREAD Start...\n");
    
    signalDB* signals = (signalDB*)data;
    ZEBU::Board* z = ZEBU::Board::getBoard();
    if (!z) {
        zebu_zdpiError("Could not get Board for ZDPI.");
        delete signals;
        signals = NULL;
        data = NULL;
        pthread_mutex_unlock(&zdpi_int_mutex);

        return NULL;
    }

    for (signalDBIter it = signals->begin(); it != signals->end(); ++it) {
        zebu_writeSignal(it->first, &(it->second));
    }

    delete signals;
    signals = NULL;
    data = NULL;
    
    ZDPI_DBG("WRITE_REG THREAD Calling writeRegisters()\n");
    z->writeRegisters();
    ZDPI_DBG("WRITE_REG THREAD writeRegisters() Done\n");

    pthread_mutex_unlock(&zdpi_int_mutex);
    return NULL;
}

void zebu_asyncWB(signalDB* signals)
{
    pthread_t thread;
    int rc = pthread_create(&thread, NULL, zebu_doWriteRegisters, (void *)signals);
    
    if (rc){
        std::stringstream msg;
        msg << "Failed to create ZDPI thread.\nreturn code is " << rc << std::endl;
        zebu_zdpiError(msg.str());
        exit(1);
    }
}

std::string zebu_makeSigFullPath(const std::string& path, const std::string& var)
{
    std::stringstream sigPath;
    sigPath << path << "." << var;
    return sigPath.str();
}

bool zebu_writeSignal(const std::string& fullPath, const unsigned int* value)
{

    ZEBU::Board* z = ZEBU::Board::getBoard();
    if (!z) {
        zebu_zdpiError("Could not get Board for ZDPI.");
        return false;
    }
    ZEBU::Signal* sig = z->getSignal(fullPath.c_str());
    if (!sig) {
        std::stringstream msg;
        msg << "Internal Error - could not get internal Signal: " << fullPath.c_str();
        zebu_zdpiError(msg.str());
        return false;
    }
    if (!ZEBU::Signal::IsInjectable(z, sig)) {
        std::stringstream msg;
        msg << "Internal Error - the internal signal " << fullPath.c_str()
            << " is not injectable.";
        zebu_zdpiError(msg.str());
        return false;
    }
    ZDPI_DBG ("Signal %s found and injectable!\n",fullPath.c_str());
    ZEBU::Signal::Inject(z, sig, value);
    return true;
}

bool zebu_isOfflineMode()
{
    ZEBU::Board* z = ZEBU::Board::getBoard();
    if (!z) {
        zebu_zdpiError("Could not get Board for ZDPI.");
        return false;
    }

    return z->isOfflineMode();
}
