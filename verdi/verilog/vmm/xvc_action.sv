
typedef class xvc_xactor;

class xvc_action extends `VMM_DATA;
   vmm_xactor_callbacks callbacks[];

   extern function new(string name,
                       vmm_log log);

   extern function string get_name();

   extern virtual function xvc_action parse(string argv[]);
   extern virtual task execute(vmm_channel exec_chan,
                               xvc_xactor  xvc);

   extern virtual function string psdisplay(string prefix = "");
   extern virtual function bit is_valid(bit silent = 1,
                                        int kind   = -1);

   extern virtual function vmm_data allocate();
   extern virtual function vmm_data copy(vmm_data cpy = null);
   extern virtual protected function void copy_data(vmm_data to);

   extern virtual function bit compare(input  vmm_data to,
                                       output string   diff,
                                       input  int      kind = -1);

   extern virtual function int unsigned byte_size(int kind = -1);
   extern virtual function int unsigned max_byte_size(int kind = -1);
   extern virtual function int unsigned byte_pack(ref logic [7:0]    bytes[],
                                                  input int unsigned offset = 0,
                                                  input int          kind   = -1);
   extern virtual function int unsigned byte_unpack(const ref logic [7:0] bytes[],
                                                    input int unsigned    offset = 0,
                                                    input int             len    = -1,
                                                    input int             kind   = -1);
endclass: xvc_action

`vmm_channel(xvc_action)



function xvc_action::new(string name,
                         vmm_log log);
endfunction: new


function string xvc_action::get_name();
endfunction: get_name


function xvc_action xvc_action::parse(string argv[]);
endfunction: parse


task xvc_action::execute(vmm_channel exec_chan,
                         xvc_xactor  xvc);
endtask: execute


function string xvc_action::psdisplay(string prefix);
endfunction: psdisplay


function bit xvc_action::is_valid(bit silent,
                             int kind);
endfunction: is_valid


function vmm_data xvc_action::allocate();
endfunction: allocate


function vmm_data xvc_action::copy(vmm_data cpy);
endfunction: copy


function void xvc_action::copy_data(vmm_data to);
endfunction: copy_data


function bit xvc_action::compare(input  vmm_data to,
                                 output string   diff,
                                 input  int      kind);
endfunction : compare


function int unsigned xvc_action::byte_size(int kind);
endfunction : byte_size
   

function int unsigned xvc_action::max_byte_size(int kind);
endfunction : max_byte_size
   

function int unsigned xvc_action::byte_pack(ref logic [7:0]    bytes[],
                                            input int unsigned offset,
                                            input int          kind);
endfunction : byte_pack


function int unsigned xvc_action::byte_unpack(const ref logic [7:0] bytes[],
                                              input int unsigned    offset,
                                              input int             len,
                                              input int             kind);
endfunction : byte_unpack
