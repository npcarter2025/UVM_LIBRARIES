`define vmm_scenario_(class)                class``_scenario
`define vmm_scenario_constr_basic_(class)   class``_scenario_constr_basic
`define vmm_atomic_scenario_(class)         class``_atomic_scenario
`define vmm_scenario_election_(class)       class``_scenario_election
`define vmm_scenario_election_valid_(class) class``_scenario_election_valid
`define vmm_scenario_gen_(class)            class``_scenario_gen
`define vmm_scenario_gen_callbacks_(class)  class``_scenario_gen_callbacks

`define vmm_scenario_gen(class_name, text) \
`vmm_scenario_gen_using(class_name, `vmm_channel_(class_name), text)

`define vmm_scenario_gen_using(class_name, channel_name, text) \
 \
class `vmm_scenario_(class_name) extends vmm_data; \
 \
   static vmm_log log; \
 \
   int stream_id; \
   int scenario_id; \
 \
   rand int unsigned scenario_kind; \
   rand int unsigned length; \
   rand class_name items[]; \
        class_name using; \
   rand int unsigned  repeated; \
   static int unsigned repeat_thresh = 100; \
 \
   constraint `vmm_scenario_constr_basic_(class_name) { \
      } \
   function new(); \
   endfunction: new \
 \
   virtual function void display(string prefix = ""); \
   endfunction: display \
 \
   virtual function string psdisplay(string prefix = ""); \
   endfunction: psdisplay \
 \
   function int unsigned define_scenario(string name, \
                                         int unsigned max_len); \
   endfunction: define_scenario \
 \
   function void redefine_scenario(int unsigned scenario_kind, \
                                   string       name, \
                                   int unsigned max_len); \
   endfunction: redefine_scenario \
 \
   function string scenario_name(int unsigned scenario_kind); \
   endfunction: scenario_name \
 \
   function void allocate_scenario(class_name using = null); \
   endfunction: allocate_scenario \
 \
   function void fill_scenario(class_name using = null); \
   endfunction: fill_scenario \
 \
   function void pre_randomize(); \
   endfunction: pre_randomize \
 \
   virtual task apply(channel_name     channel, \
                      ref int unsigned n_insts); \
   endtask: apply \
endclass \
 \
 \
class `vmm_atomic_scenario_(class_name) extends `vmm_scenario_(class_name); \
 \
   int unsigned ATOMIC; \
 \
   constraint atomic_scenario ; \
 \
   function new(); \
   endfunction: new \
 \
   virtual function string psdisplay(string prefix = ""); \
   endfunction:psdisplay \
 \
   virtual task apply(channel_name     channel, \
                      ref int unsigned n_insts); \
   endtask: apply \
 \
endclass \
 \
 \
class `vmm_scenario_election_(class_name); \
   int stream_id; \
   int scenario_id; \
   int unsigned n_scenarios; \
   int unsigned last_selected[$]; \
   int unsigned next_in_set; \
 \
   `vmm_scenario_(class_name) scenario_set[$]; \
 \
   rand int select; \
 \
   constraint `vmm_scenario_election_valid_(class_name); \
 \
   constraint round_robin; \
 \
endclass \
 \
typedef class `vmm_scenario_gen_(class_name); \
 \
(* vmm_callback_class *) \
class `vmm_scenario_gen_callbacks_(class_name) extends vmm_xactor_callbacks; \
   virtual task pre_scenario_randomize(`vmm_scenario_gen_(class_name) gen, \
                                       ref `vmm_scenario_(class_name) scenario); \
   endtask \
 \
   virtual task post_scenario_gen(`vmm_scenario_gen_(class_name) gen, \
                                  `vmm_scenario_(class_name)     scenario, \
                                  ref bit                        dropped); \
   endtask \
endclass \
 \
 \
class `vmm_scenario_gen_(class_name) extends `VMM_XACTOR; \
 \
   int unsigned stop_after_n_insts; \
   int unsigned stop_after_n_scenarios; \
 \
   typedef enum int {GENERATED, \
                     DONE} symbols_e; \
 \
   `vmm_scenario_election_(class_name) select_scenario; \
 \
   `vmm_scenario_(class_name) scenario_set[$]; \
 \
   channel_name out_chan; \
 \
   function new(string       inst, \
                int          stream_id = -1, \
                channel_name out_chan  = null); \
   endfunction: new \
 \
   virtual task inject_obj(class_name obj); \
   endtask: inject_obj \
 \
   virtual task inject(`vmm_scenario_(class_name) scenario); \
   endtask: inject \
 \
   virtual function void reset_xactor(reset_e rst_type = SOFT_RST); \
   endfunction: reset_xactor \
 \
   virtual protected task main(); \
   endtask: main \
  \
endclass
