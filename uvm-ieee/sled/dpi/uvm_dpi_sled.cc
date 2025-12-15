#include "svdpi.h"
#include "sled/SimpleClient.hh"

#include <map>
#include <string>




extern "C" {


void
sled_log(char*  stream, int severity, char* message, uint64_t timestamp)
{
    //const static char* uvm_package_scope_name = "uvm_pkg:: ";
    //svScope old_scope = svSetScope(svGetScopeFromName(uvm_package_scope_name));
   // svSetScope(old_scope);
    auto run = SLED::Simple::Run::getRun();
    if (run == NULL) run = SLED::Simple::Run::open("UVM_SLED");
    if (run == NULL) return;
    
//    void* scope = svGetScope();
  //  const char* name = svGetNameFromScope(scope);

    auto src  = run->createSource("VCS", "UVM");
    SLED::Simple::LogStream*     log = src->createLogStream(stream);
    static SLED::LogSeverity_t  arr_sled[3];
    arr_sled[0] = SLED::Note;
    arr_sled[1] = SLED::Warning;
    arr_sled[2] = SLED::Error;
    arr_sled[3] = SLED::Fatal;
    log->log(arr_sled[severity], message, timestamp);

    

   //  log->log(SLED::Note,"This is warning");

      

}



}
