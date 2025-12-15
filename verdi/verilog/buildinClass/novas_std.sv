package std;
/* refer to std 1800-2005 AnnexC */
//C.1 General
 
//C.2 Semaphore
class semaphore;
  function new(int keyCount = 0);           endfunction
  task put(int keyCount = 1);               endtask
  task get(int keyCount = 1);               endtask
  function int try_get(int keyCount = 1);   endfunction
endclass

//C.3 Mailbox
class mailbox #(type T = string) ;
  function new(int bound = 0);              endfunction 
  function int num();                       endfunction
  task put( T message);                     endtask
  function int try_put( T message);         endfunction   
  task get( ref T message );                endtask    
  function int try_get( ref T message );    endfunction
  task peek( ref T message );               endtask
  function int try_peek( ref T message );   endfunction
endclass

//C.4 Randomize
function automatic int randomize(arg1=0,arg2=0,arg3=0,arg4=0,arg5=0,arg6=0,arg7=0,arg8=0,arg9=0,arg10=0);
    return 0;
endfunction

//C.5 Process
class process;
  typedef enum  { FINISHED, RUNNING, WAITING, SUSPENDED, KILLED } state;
  static function process self();           endfunction
  function state status();                  endfunction
  task kill();                              endtask 
  task await();                             endtask
  task suspend();                           endtask
  task resume();                            endtask
endclass

endpackage
