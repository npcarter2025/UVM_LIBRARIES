
`define vmm_warning(log, msg)
`define vmm_error(log, msg)
`define vmm_fatal(log, msg)

`ifdef VMM_NULL_LOG_MACROS

`define vmm_trace(log, msg)
`define vmm_debug(log, msg)
`define vmm_verbose(log, msg)
`define vmm_note(log, msg)
`define vmm_report(log, msg)
`define vmm_command(log, msg)
`define vmm_protocol(log, msg)
`define vmm_transaction(log, msg)
`define vmm_cycle(log, msg)
`define vmm_user(n, log, msg)

`else

`define vmm_trace(log, msg)
`define vmm_debug(log, msg)
`define vmm_verbose(log, msg)
`define vmm_note(log, msg)
`define vmm_report(log, msg)
`define vmm_command(log, msg)
`define vmm_protocol(log, msg)
`define vmm_transaction(log, msg)
`define vmm_cycle(log, msg)
`define vmm_user(n, log, msg)

`endif


typedef class vmm_log;

class vmm_log_modifier;
   int       typ;
   int       severity;
   string    pattern;
   int       new_typ;
   int       new_severity;
   int       handling;


   function new();
   endfunction: new
   
   extern function string psdisplay(string prefix = "");
endclass: vmm_log_modifier
     

typedef class vmm_log_msg;

class vmm_log_watchpoint;
   int       typ;
   int       severity;
   string    pattern;
   logic     issued;

   event       seen;
   vmm_log_msg msg;

   
   function new();
   endfunction: new

   extern function void   display(string prefix = "");
   extern function string psdisplay(string prefix = "");
endclass:vmm_log_watchpoint


class vmm_log_msg;
   vmm_log    log;
   
   time       timestamp;
   int        original_typ;
   int        original_severity;
   int        effective_typ;
   int        effective_severity;
   string     text[$];
   logic      issued;
   int        handling;

   /*local*/ int flushed;

   function new(vmm_log log);
   endfunction: new

   extern function void   display(string prefix = "");
   extern function string psdisplay(string prefix = "");
   extern function vmm_log_msg copy();
endclass: vmm_log_msg


class vmm_log_format;
   extern virtual function string format_msg(string name,
                                             string inst,
                                             string msg_typ,
                                             string severity,
                                             ref string lines[$]);

   extern virtual function string continue_msg(string name,
                                               string inst,
                                               string msg_typ,
                                               string severity,
                                               ref string lines[$]);

   extern virtual function string abort_on_error(int count,
                                                 int limit);

   extern virtual function string pass_or_fail(bit    pass,
                                               string name,
                                               string inst,
                                               int    fatals,
                                               int    errors,
                                               int    warnings,
                                               int    dem_errs,
                                               int    dem_warns);
endclass: vmm_log_format


class vmm_log_callbacks;
   virtual function void pre_abort(vmm_log log);
   endfunction

   virtual function pre_stop(vmm_log log);
   endfunction

   virtual function pre_debug(vmm_log log);
   endfunction
endclass: vmm_log_callbacks



                      

typedef class vmm_log_below_iter;

class vmm_log;


   typedef enum int {DEFAULT   = -1,
                     UNCHANGED = -2} symbols_e;

 
   typedef enum int {FAILURE_TYP     = 'h0001,
                     NOTE_TYP        = 'h0002,
                     DEBUG_TYP       = 'h0004,
                     REPORT_TYP      = 'h0008,
                     NOTIFY_TYP      = 'h0010,
                     TIMING_TYP      = 'h0020,
                     XHANDLING_TYP   = 'h0040,
                     PROTOCOL_TYP    = 'h0080,
                     TRANSACTION_TYP = 'h0100,
                     COMMAND_TYP     = 'h0200,
                     CYCLE_TYP       = 'h0400,
                     USER_TYP_0      = 'h0800,
                     USER_TYP_1      = 'h1000,
                     USER_TYP_2      = 'h2000,
                     INTERNAL_TYP    = 'h4000,
                     DEFAULT_TYP     = -1,
                     ALL_TYPS        = 'hFFFF} types_e;

 
   typedef enum int {FATAL_SEV   = 'h0001,
                     ERROR_SEV   = 'h0002,
                     WARNING_SEV = 'h0004,
                     NORMAL_SEV  = 'h0010,
                     TRACE_SEV   = 'h0020,
                     DEBUG_SEV   = 'h0040,
                     VERBOSE_SEV = 'h0080,
                     HIDDEN_SEV  = 'h0100,
                     IGNORE_SEV  = 'h0200,
                     DEFAULT_SEV = -1,
                     ALL_SEVS    = 'hFFFF} severities_e;

  
   typedef enum int {ABORT_SIM        = 'h0001,
                     COUNT_ERROR      = 'h0002,
                     STOP_PROMPT      = 'h0004,
                     DEBUGGER         = 'h0008,
                     DUMP_STACK       = 'h0010,
                     CONTINUE         = 'h0020,
                     IGNORE           = 'h0040,
                     DEFAULT_HANDLING = -1} handling_e;

 
   typedef enum int {STDOUT = 32'h8000_0001} stdout_e;
   
 
   
   extern function new(string name,
                       string inst,
                       vmm_log under = null);
      
   extern virtual function void is_above(vmm_log log);
   extern virtual function vmm_log copy(vmm_log to = null);

   extern virtual function void set_name(string name);
   extern virtual function string get_name();
   extern virtual function void set_instance(string inst);
   extern virtual function string get_instance();

   extern virtual function void list(string name     = "/./",
                                     string inst     = "/./",
                                     bit    recurse  = 0);
   extern virtual function void display(string prefix = "");
   extern virtual function string psdisplay(string prefix = "");

   extern virtual function void kill();


   extern virtual function vmm_log_format set_format(vmm_log_format fmt);
   extern virtual function string set_typ_image(int typ, string  image);
   extern /*local*/ function string typ_image(int typ);
   extern virtual function string set_sev_image(int severity, string  image);
   extern /*local*/ function string sev_image(int severity);
   extern /*local*/ function string handling_image(int handling);

   extern virtual function void report(string name     = "/./",
                                       string inst     = "/./",
                                       bit    recurse  = 0);
      

   extern virtual function bit start_msg(int typ,
                                         int severity = DEFAULT_SEV);

   extern virtual function bit text(string msg = "");
   extern virtual function void end_msg();

   extern virtual function void enable_types(int     typs,
                                             string  name      = "",
                                             string  inst      = "",
                                             bit     recursive = 0);
   extern virtual function void disable_types(int     typs,
                                              string  name      = "",
                                              string  inst      = "",
                                              bit     recursive = 0);
   extern virtual function int modify(string name         = "",
                                      string inst         = "",
                                      bit    recursive    = 0,
                                      int    typ          = ALL_TYPS,
                                      int    severity     = ALL_SEVS,
                                      string text         = "",
                                      int    new_typ      = UNCHANGED,
                                      int    new_severity = UNCHANGED,
                                      int    handling     = UNCHANGED);

   extern virtual function void unmodify(int    modification_id = -1,
                                         string name            = "",
                                         string inst            = "",
                                         bit    recurse         = 0);



   extern virtual function void set_verbosity(int    severity,
                                              string name      = "",
                                              string inst      = "",
                                              bit    recurse   = 0);
   extern function int get_verbosity();

   extern virtual function void log_start(int    file,
                                          string name     = "",
                                          string inst     = "",
                                          bit    recurse  = 0);
   extern virtual function void log_stop(int    file,
                                         string name     = "",
                                         string inst     = "",
                                         bit    recurse  = 0);

   extern virtual function void stop_after_n_errors(int n);
   extern virtual function int get_message_count(int    severity = ALL_SEVS,
                                                 string name     = "",
                                                 string inst     = "",
                                                 bit    recurse  = 0);

   extern virtual task wait_for_msg(string name     = "",
                                    string inst     = "",
                                    bit    recurse  = 0,
                                    int    typs     = ALL_TYPS,
                                    int    severity = ALL_SEVS,
                                    string text     = "",
                                    logic  issued   = 1'bx,
                                    ref vmm_log_msg msg);

   extern virtual function int create_watchpoint(int    typs     = ALL_TYPS,
                                                 int    severity = ALL_SEVS,
                                                 string text     = "",
                                                 logic  issued   = 1'bx);
   extern virtual function void add_watchpoint(int    watchpoint_id,
                                               string name            = "",
                                               string inst            = "",
                                               bit    recurse         = 0);
   extern virtual function void remove_watchpoint(int    watchpoint_id = -1,
                                                  string name          = "",
                                                  string inst          = "",
                                                  bit    recurse       = 0);

   extern virtual task wait_for_watchpoint(int             watchpoint_id,
                                           ref vmm_log_msg msg);

   extern virtual function void prepend_callback(vmm_log_callbacks cb);
   extern virtual function void append_callback(vmm_log_callbacks cb);
   extern virtual function void unregister_callback(vmm_log_callbacks cb);

   extern virtual function void reset(string name, string inst, bit recurse);
   extern virtual function vmm_log for_each();

endclass: vmm_log



function string vmm_log_modifier::psdisplay(string prefix);
endfunction: psdisplay


function void vmm_log_watchpoint::display(string prefix);
endfunction: display
   
function string vmm_log_watchpoint::psdisplay(string prefix);
endfunction: psdisplay

 
function void   vmm_log_msg::display(string prefix);
endfunction: display

function string vmm_log_msg::psdisplay(string prefix);
endfunction: psdisplay

function vmm_log_msg vmm_log_msg::copy();
endfunction: copy



function void vmm_log::reset(string name,
                             string inst,
                             bit    recurse);
endfunction: reset
   

class vmm_log_below_iter;

   function new(vmm_log log);
   endfunction

   function vmm_log data();
   endfunction

   function vmm_log start();
   endfunction

   function vmm_log next();
   endfunction
endclass


function vmm_log vmm_log::for_each();
endfunction: for_each

   
function vmm_log::new(string  name,
                      string  inst,
                      vmm_log under);
endfunction: new


function void vmm_log::is_above(vmm_log log);
endfunction: is_above

  
function vmm_log vmm_log::copy(vmm_log to);
endfunction: copy


function void vmm_log::set_name(string name);
endfunction: set_name

  
function string vmm_log::get_name();
endfunction: get_name

  
function void vmm_log::set_instance(string inst);
endfunction: set_instance
   

function string vmm_log::get_instance();
endfunction: get_instance
   

function void vmm_log::list(string name,
                            string inst,
                            bit    recurse);
endfunction: list
   

function void vmm_log::display(string prefix);
endfunction


function string vmm_log::psdisplay(string prefix);
endfunction


function void vmm_log::kill();
endfunction: kill


function vmm_log_format vmm_log::set_format(vmm_log_format fmt);
endfunction: set_format

  
function string vmm_log::set_typ_image(int    typ,
                                       string image);
endfunction: set_typ_image
   

function string vmm_log::typ_image(int typ);
endfunction: typ_image
   

function string vmm_log::set_sev_image(int    severity,
                                       string image);
endfunction: set_sev_image

  
function string vmm_log::sev_image(int severity);
endfunction: sev_image


function string vmm_log::handling_image(int handling);
endfunction: handling_image

   

   

function void vmm_log::report(string name,
                              string inst,
                              bit    recurse);
endfunction: report
   

function bit vmm_log::start_msg(int typ,
                                int severity);
endfunction: start_msg
   

function bit vmm_log::text(string msg);
endfunction: text
   

function void vmm_log::end_msg();
endfunction: end_msg


function void vmm_log::enable_types(int    typs,
                                    string name,
                                    string inst,
                                    bit    recursive);
endfunction: enable_types


function void vmm_log::disable_types(int    typs,
                                     string name,
                                     string inst,
                                     bit    recursive);
endfunction: disable_types

   
function int vmm_log::modify(string name,
                             string inst,
                             bit    recursive,
                             int    typ,
                             int    severity,
                             string text,
                             int    new_typ,
                             int    new_severity,
                             int    handling);
endfunction: modify


function void vmm_log::unmodify(int    modification_id,
                                string name,
                                string inst,
                                bit    recurse);
endfunction: unmodify


function void vmm_log::set_verbosity(int    severity,
                                     string name,
                                     string inst,
                                     bit    recurse);
endfunction: set_verbosity
   

function int vmm_log::get_verbosity();
endfunction: get_verbosity


function void vmm_log::log_start(int    file,
                                 string name,
                                 string inst,
                                 bit    recurse);
endfunction: log_start


function void vmm_log::log_stop(int    file,
                                string name,
                                string inst,
                                bit    recurse);
endfunction: log_stop


function void vmm_log::stop_after_n_errors(int n);
endfunction: stop_after_n_errors
   
function int vmm_log::get_message_count(int    severity,
                                        string name,
                                        string inst,
                                        bit    recurse);
endfunction: get_message_count


task vmm_log::wait_for_msg(string          name,
                           string          inst,
                           bit             recurse,
                           int             typs,
                           int             severity,
                           string          text,
                           logic           issued,
                           ref vmm_log_msg msg);
endtask: wait_for_msg


function int vmm_log::create_watchpoint(int     typs,
                                        int     severity,
                                        string  text,
                                        logic   issued);
endfunction: create_watchpoint


function void vmm_log::add_watchpoint(int     watchpoint_id,
                                      string  name,
                                      string  inst,
                                      bit     recurse);
endfunction: add_watchpoint
   

function void vmm_log::remove_watchpoint(int     watchpoint_id,
                                         string  name,
                                         string  inst,
                                         bit     recurse);
endfunction: remove_watchpoint

   
task vmm_log::wait_for_watchpoint(int             watchpoint_id,
                                  ref vmm_log_msg msg);
endtask: wait_for_watchpoint


function void vmm_log::prepend_callback(vmm_log_callbacks cb);
endfunction: prepend_callback
   

function void vmm_log::append_callback(vmm_log_callbacks cb);
endfunction: append_callback
   

function void vmm_log::unregister_callback(vmm_log_callbacks cb);
endfunction: unregister_callback   



function string vmm_log_format::format_msg(string name,
                                           string inst,
                                           string msg_typ,
                                           string severity,
                                           ref string lines[$]);
endfunction: format_msg
  

function string vmm_log_format::continue_msg(string name,
                                             string inst,
                                             string msg_typ,
                                             string severity,
                                             ref string lines[$]);
endfunction: continue_msg


function string vmm_log_format::abort_on_error(int count,
                                               int limit);
endfunction: abort_on_error


function string vmm_log_format::pass_or_fail(bit    pass,
                                             string name,
                                             string inst,
                                             int    fatals,
                                             int    errors,
                                             int    warnings,
                                             int    dem_errs,
                                             int    dem_warns);
endfunction: pass_or_fail
