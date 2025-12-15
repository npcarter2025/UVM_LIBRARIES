`define vmm_channel_(T) T``_channel

class vmm_channel;

   vmm_log log;
   vmm_notify notify;

   typedef enum int unsigned {FULL,
                              EMPTY,
                              PUT,
                              GOT,
                              PEEKED,
                              ACTIVATED,
                              ACT_STARTED,
                              ACT_COMPLETED,
                              ACT_REMOVED,
                              LOCKED,
                              UNLOCKED} notifications_e;


   typedef enum bit [1:0] {SOURCE = 2'b01,
                           SINK   = 2'b10} endpoints_e;

   typedef enum int unsigned {INACTIVE  = 0,
                              PENDING   = 1,
                              STARTED   = 2,
                              COMPLETED = 3} active_status_e;

   
   function new(string       name,
                string       inst,
                int unsigned full           = 1,
                int unsigned empty          = 0,
                bit          fill_as_bytes  = 1'b0);
   endfunction : new

   function void reconfigure(int   full          = -1,
                             int   empty         = -1,
                             logic fill_as_bytes = 1'bx);
   endfunction: reconfigure

   function int unsigned full_level();
   endfunction: full_level

   function int unsigned empty_level();
   endfunction: empty_level

   function int unsigned level();
   endfunction: level

   function int unsigned size();
   endfunction : size

   function bit is_full();
   endfunction : is_full

   function void flush();
   endfunction: flush

   function void sink();
   endfunction: sink

   function void flow();
   endfunction: flow

   function void reset();
   endfunction: reset

   function void lock(bit [1:0] who);
   endfunction: lock

   function void unlock(bit [1:0] who);
   endfunction: unlock

   function bit  is_locked(bit [1:0] who);
   endfunction: is_locked

   function void display(string prefix = "");
   endfunction: display

   function string psdisplay(string prefix = "");
   endfunction: psdisplay

   function void display_all(string prefix = "");
   endfunction: display_all

   task put(vmm_data obj, int offset = -1);
   endtask: put

   function void sneak(vmm_data obj, int offset = -1);
   endfunction: sneak

   function vmm_data unput(int offset = -1);
   endfunction: unput

   task get(output vmm_data obj,
            input  int      offset = 0);
   endtask: get

   task peek(output vmm_data obj,
             input  int      offset = 0);
   endtask: peek

   task activate(output vmm_data obj,
                 input  int      offset = 0);
   endtask: activate

   function vmm_data active_slot();
   endfunction: active_slot

   function vmm_data start();
   endfunction: start

   function vmm_data complete(vmm_data status = null);
   endfunction: complete

   function vmm_data remove();
   endfunction: remove

   function active_status_e status();
   endfunction: status
   
   function bit tee_mode(bit is_on);
   endfunction: tee_mode

   task tee(output vmm_data obj);
   endtask: tee

   function void connect(vmm_channel downstream);
   endfunction: connect

   function vmm_data for_each(bit reset = 0);
   endfunction: for_each
      
   function int unsigned for_each_offset();
   endfunction: for_each_offset

   function bit record(string filename);
   endfunction: record

   task playback(output bit      success,
                 input  string   filename,
                 input  vmm_data loader,
                 input  bit      metered = 0);
   endtask: playback

 
endclass

`define vmm_channel(T) \
class `vmm_channel_(T) extends vmm_channel; \
 \
   function new(string name, \
                string inst, \
                int    full = 1, \
                int    empty = 0, \
                bit    fill_as_bytes = 0); \
   endfunction: new \
 \
   function T unput(int offset = -1); \
   endfunction: unput \
 \
   task get(output T obj, input int offset = 0); \
   endtask: get \
 \
   task peek(output T obj, input int offset = 0); \
   endtask: peek \
 \
   task activate(output T obj, input int offset = 0); \
   endtask: activate \
 \
   function T active_slot(); \
   endfunction: active_slot \
 \
   function T start(); \
   endfunction: start \
 \
   function T complete(vmm_data status = null); \
   endfunction: complete \
 \
   function T remove(); \
   endfunction: remove \
 \
   task tee(output T obj); \
   endtask: tee \
 \
   function T for_each(bit reset = 0); \
   endfunction: for_each \
 \
endclass
