/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/

`include "tli_sv_bindings.sv"
package ovm_tlmfifo_pkg;

//import the global pacakge
import global_pkg::*;

//include files
`include "ovm.svh"

// enum to specify the direction
typedef enum {SV_2_SC = 0, SC_2_SV } direction_e;

// To store the OVM TLM fifo objects with the unique id
tlm_fifo #(tlmpkt) fifo_obj_arr[string]; 

// queue to store the unique ids 
string fifos_id_q[$];

// bind function called by the SV program 
function tli_ovm_bind(ovm_port_base #(tlm_if_base #(tlmpkt,tlmpkt) ) port_intf,
                                       string fifo_id, direction_e dir);

// this is to provide id for fifo each time it is instantiating
   string id_apnd = "fifo:";
   string fifo_id_apnd;
   fifo_id_apnd = {id_apnd,fifo_id};

// call the register function provided by global pkg with unique id p   
   register_unique_id(fifo_id);
   case(dir)
      SV_2_SC:
      begin
// export declaration by this tlmfifo package
         ovm_put_export#(tlmpkt) pkg_put_export;
// port declaration to typecast the base port port_intf(1st argument of this fn)
         ovm_put_port#(tlmpkt) usr_put_port;
// ovm tlmfifo declaration
         tlm_fifo #(tlmpkt) f_put;
// initializing the pkg_put_export
         pkg_put_export = new(fifo_id,null);
// initiatlizing the ovm tlmfifo
         f_put = new(fifo_id_apnd,null,10);
// casting base port to ovm put port         
         $cast(usr_put_port,port_intf);
// connecting user port(ovm_put_port) to pkg_put_export (ovm_put_export)
         usr_put_port.connect(pkg_put_export);
// connecting pkg export to ovm tlmfifo export
         pkg_put_export.connect(f_put.put_export);
// store the fifo object with unique id
         fifo_obj_arr[fifo_id] = f_put;
// store the unique id
         fifos_id_q.push_back(fifo_id);  
// fork off a process to interact with TLI using global pkg APIs
         fork
            fifo_get_b_process();
         join_none
      end 

      SC_2_SV:
      begin
// export declaration by this tlmfifo package
         ovm_get_export#(tlmpkt) pkg_get_export;
// port declaration to typecast the base port port_intf(1st argument of this fn)
         ovm_get_port#(tlmpkt) usr_get_port;
// ovm tlmfifo declaration
         tlm_fifo #(tlmpkt) f_get;
// initializing the pkg_get_export
         pkg_get_export = new(fifo_id,null);
// initiatlizing the ovm tlmfifo
         f_get = new(fifo_id_apnd,null,10);
// casting base port to ovm get port         
         $cast(usr_get_port,port_intf);
// connecting user port(ovm_get_port) to pkg_get_export (ovm_get_export)
         usr_get_port.connect(pkg_get_export);
// connecting pkg export to ovm tlmfifo export
         pkg_get_export.connect(f_get.get_export);
// store the fifo object with unique id
         fifo_obj_arr[fifo_id] = f_get;
// store the unique id
         fifos_id_q.push_back(fifo_id);  
// fork off a process to interact with TLI using global pkg APIs
         fork
            fifo_put_b_process();
         join_none
      end 
    endcase
   
endfunction

//-------------------------------------------------------------
//  @task     fifo_get_process
//  @brief
// a thread which gets data from SV and calls global interface methods
// to send data to SC.
//-------------------------------------------------------------
task automatic fifo_get_b_process();
   tlmpkt data_obj;
   tlm_fifo #(tlmpkt) f;
   string id = fifos_id_q.pop_front();
   f = fifo_obj_arr[id];

   forever begin
// Read the userdata from the fifo
      f.get(data_obj);
//call the interface method to put the transaction obj
      tli_imc.put_data(data_obj, id);
      data_obj = null;  
   end
endtask

task automatic fifo_put_b_process();
   tlmpkt data_obj;
   tlm_fifo #(tlmpkt) f;
   string id = fifos_id_q.pop_front();
   f = fifo_obj_arr[id];

   forever begin
// call the interface method to get the transaction data  
      tli_imc.get_data(data_obj,id);
// put the data obj into the channel
      f.put(data_obj);
// dummy call of the API put_resp (which is needed)
      tli_imc.put_resp(data_obj,id);
   end
endtask
endpackage //ovm package
