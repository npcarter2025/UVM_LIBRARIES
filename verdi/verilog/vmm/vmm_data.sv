class vmm_data;



   int stream_id;
   int scenario_id;
   int data_id;

   vmm_notify notify;
   typedef enum int {EXECUTE,
                     STARTED,
                     ENDED} notifications_e;

   function new(vmm_log log);
   endfunction: new

   function vmm_log set_log(vmm_log log);
   endfunction: set_log
   
   function void display(string prefix = "");
   endfunction: display

   virtual function string psdisplay(string prefix = "");
   endfunction: psdisplay

   virtual function bit is_valid(bit silent = 1,
                                 int kind   = -1);
   endfunction: is_valid

   virtual function vmm_data allocate();
   endfunction: allocate

   virtual function vmm_data copy(vmm_data to = null);
   endfunction: copy

   virtual protected function void copy_data(vmm_data to);
   endfunction: copy_data
   
   virtual function bit compare(       vmm_data to,
                                output string   diff,
                                input  int      kind = -1);
   endfunction : compare

   virtual function int unsigned byte_size(int kind = -1);
   endfunction : byte_size
      
   virtual function int unsigned max_byte_size(int kind = -1);
   endfunction : max_byte_size
      
   virtual function int unsigned byte_pack(ref logic [7:0]    bytes[],
                                           input int unsigned offset = 0,
                                           input int          kind   = -1);
   endfunction : byte_pack

   virtual function int unsigned byte_unpack(const ref logic [7:0] bytes[],
                                             input int unsigned    offset = 0,
                                             input int             len    = -1,
                                             input int             kind   = -1);
   endfunction : byte_unpack


   virtual function bit load(int file);
   endfunction: load
      
   virtual function void save(int file);
   endfunction: save

endclass
