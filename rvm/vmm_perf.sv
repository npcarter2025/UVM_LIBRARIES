//
// -------------------------------------------------------------
//    Copyright 2004-2009 Synopsys, Inc.
//    All Rights Reserved Worldwide
//
//    Licensed under the Apache License, Version 2.0 (the
//    "License"); you may not use this file except in
//    compliance with the License.  You may obtain a copy of
//    the License at
//
//        http://www.apache.org/licenses/LICENSE-2.0
//
//    Unless required by applicable law or agreed to in
//    writing, software distributed under the License is
//    distributed on an "AS IS" BASIS, WITHOUT WARRANTIES OR
//    CONDITIONS OF ANY KIND, either express or implied.  See
//    the License for the specific language governing
//    permissions and limitations under the License.
// -------------------------------------------------------------
//

`ifndef VMM_PERF__SV
`define VMM_PERF__SV

`include "vmm.sv"

//
// -------------------------------------------------------------
//    Copyright 2004-2009 Synopsys, Inc.
//    All Rights Reserved Worldwide
//
//    Licensed under the Apache License, Version 2.0 (the
//    "License"); you may not use this file except in
//    compliance with the License.  You may obtain a copy of
//    the License at
//
//        http://www.apache.org/licenses/LICENSE-2.0
//
//    Unless required by applicable law or agreed to in
//    writing, software distributed under the License is
//    distributed on an "AS IS" BASIS, WITHOUT WARRANTIES OR
//    CONDITIONS OF ANY KIND, either express or implied.  See
//    the License for the specific language governing
//    permissions and limitations under the License.
// -------------------------------------------------------------
//


`ifndef VMM_SQL__SV
`define VMM_SQL__SV


import "DPI-C" function string vmm_sql_get_hostname_dpi();
import "DPI-C" function string vmm_sql_get_utc_dpi(output int t_sec, output int t_usec, output shortint t_zone);
import "DPI-C" function string vmm_sql_get_envar_dpi(input string envar);
import "DPI-C" function string vmm_sql_get_day_dpi();
import "DPI-C" function string vmm_sql_get_hour_dpi();
import "DPI-C" function string vmm_sql_get_min_dpi();
import "DPI-C" function string vmm_sql_get_month_dpi();
import "DPI-C" function string vmm_sql_get_sec_dpi();
import "DPI-C" function string vmm_sql_get_systime_dpi();
import "DPI-C" function string vmm_sql_get_year_dpi();
import "DPI-C" function void vmm_sql_sys_info_init_dpi();

//
// -------------------------------------------------------------
//    Copyright 2004-2009 Synopsys, Inc.
//    All Rights Reserved Worldwide
//
//    Licensed under the Apache License, Version 2.0 (the
//    "License"); you may not use this file except in
//    compliance with the License.  You may obtain a copy of
//    the License at
//
//        http://www.apache.org/licenses/LICENSE-2.0
//
//    Unless required by applicable law or agreed to in
//    writing, software distributed under the License is
//    distributed on an "AS IS" BASIS, WITHOUT WARRANTIES OR
//    CONDITIONS OF ANY KIND, either express or implied.  See
//    the License for the specific language governing
//    permissions and limitations under the License.
// -------------------------------------------------------------
//


`ifndef VMM_SQL_DB__SV
`define VMM_SQL_DB__SV

typedef class vmm_sql_db;

class vmm_sql_table;
   /*local*/ typedef enum int {PERF_TABLE=0,
                               SYS_TABLE=1,
                               USR_TABLE_DEFAULT=255} datakind_e;
   protected vmm_sql_db db;
   protected string schema;
   protected string schema_data;
   string name;
   byte datakind; 
   

   /*local*/ extern function new(string name,
                                 string schema_data,
                                 vmm_sql_db db,
                                 byte datakind=255);

   extern function string get_tblname();
   extern function vmm_sql_db get_db();
   extern function int insert(string data);

   /*local*/ extern function string Xget_schemaX();
   /*local*/ extern function string Xget_schema_dataX();
endclass: vmm_sql_table

virtual class vmm_sql_db;

   protected vmm_sql_table tables[$];

   // contents of vmm_runs table - consistent across all dbs 
   local static string vmm_runs_table_name;
   local static string vmm_runs_utctime;
   local static string vmm_runs_hostname;
   local static int unsigned vmm_runs_seed;
   local static shortint vmm_runs_t_zone;
   local static int vmm_runs_t_sec;

   // table name expansion variables
   local static string vmm_runs_day;
   local static string vmm_runs_hour;
   local static string vmm_runs_min;
   local static string vmm_runs_month;
   local static string vmm_runs_progname;
   local static string vmm_runs_sec;
   local static string vmm_runs_systime;
   local static string vmm_runs_year;
   
   //singleton control for initialization of table
   local static bit vmm_runs_init = 0;

   // table which contains table lists..
   protected vmm_sql_table tables_table; 

   vmm_log log;

   extern function new();
   extern function string get_dbname();
   extern function string get_info(string format);
   extern function vmm_sql_table get_table(string tablename);
   extern function int get_table_names(output string tablenames[],
                                       input string regexp = "."); 
   extern function vmm_sql_table create_table(string tablename,
                                              string scheme,
                                              byte datakind=255);
   extern virtual function int status();
   extern virtual function int statement(string sql_stmt);
   extern virtual function void commit();
   extern virtual function void close();

   // Return an ID that is unique in the DB
`ifdef VCS2006_06
   extern local virtual function int get_unique_id();
`else
   pure local virtual function int get_unique_id();
`endif

   /*local*/ extern function vmm_sql_table Xcreate_table_baseX(string tablename,
                                              string scheme,
                                              byte datakind=255,
                                              bit add_to_tables=1 );
   /*local*/ extern function void Xcreate_system_tablesX();
   /*local*/ extern function string Xexpand_name_optsX(string instr, 
                                                       string opt);
   /*local*/ extern function string Xexpand_nameX(string regexp);
  
endclass: vmm_sql_db

//------------------------------------------------------------------
//
//  Implementation
//


function vmm_sql_db::new();
  int t_sec, t_usec;
  shortint t_zone; 

  if (!vmm_runs_init) begin
     this.vmm_runs_init = 1;
     this.vmm_runs_hostname = vmm_sql_get_hostname_dpi();
     if (!($value$plusargs("ntb_random_seed=%d", this.vmm_runs_seed))) begin
        this.vmm_runs_seed = 1;
     end 
     this.vmm_runs_utctime = vmm_sql_get_utc_dpi(this.vmm_runs_t_sec, t_usec, this.vmm_runs_t_zone); 
     this.vmm_runs_day = vmm_sql_get_day_dpi();
     this.vmm_runs_hour = vmm_sql_get_hour_dpi();
     this.vmm_runs_min = vmm_sql_get_min_dpi();
     this.vmm_runs_month = vmm_sql_get_month_dpi();
     this.vmm_runs_progname = "NYI"; //TODO
     this.vmm_runs_sec = vmm_sql_get_sec_dpi();
     this.vmm_runs_systime = vmm_sql_get_systime_dpi();
     this.vmm_runs_year = vmm_sql_get_year_dpi();
  end
endfunction: new


function string vmm_sql_db::get_dbname();
   return (this.log.get_instance());
endfunction: get_dbname

function string vmm_sql_db::get_info(string format);
   return this.Xexpand_nameX(format);
endfunction: get_info


function vmm_sql_table vmm_sql_db::get_table(string tablename);
   vmm_sql_table tbl[$];
   tbl = this.tables.find( x ) with ( x.name == tablename ); 
   if (tbl.size()) begin
      //Only one table with that name can exist (maximum)
      return ( tbl[0] ); 
   end else begin
      return (null);
   end
endfunction: get_table

function string vmm_sql_db::Xexpand_name_optsX(string instr, 
                                               string opt);
  string pre, post, outstr; 
  outstr = instr; 
  //incase someone uses the same option multiple times.
  while (`vmm_str_match(outstr, opt)) begin
     pre = `vmm_str_prematch(outstr);
     post = `vmm_str_postmatch(outstr);
     case(opt)
	"%D": begin
	   $swrite(outstr, "%s%s%s", pre, this.vmm_runs_day, post);  
	end 
	"%h": begin
	   $swrite(outstr, "%s%s%s", pre, this.vmm_runs_hostname, post);  
	end 
	"%H": begin
	   $swrite(outstr, "%s%s%s", pre, this.vmm_runs_hour, post);  
	end 
	"%m": begin
	   $swrite(outstr, "%s%s%s", pre, this.vmm_runs_min, post);  
	end 
	"%M": begin
	   $swrite(outstr, "%s%s%s", pre, this.vmm_runs_month, post);  
	end 
	"%p": begin
	   $swrite(outstr, "%s%s%s", pre, this.vmm_runs_progname, post);  
	end 
	"%s": begin
	   $swrite(outstr, "%s%0d%s", pre, this.vmm_runs_seed, post);  
	end 
	"%S": begin
	   $swrite(outstr, "%s%s%s", pre, this.vmm_runs_sec, post);  
	end 
	"%t": begin
	   $swrite(outstr, "%s%s%s", pre, this.vmm_runs_systime, post);  
	end 
	"%Y": begin
	   $swrite(outstr, "%s%s%s", pre, this.vmm_runs_year, post);  
	end 
	"%%": begin
	   $swrite(outstr, "%s%%s", pre, post);  
	end 
	"%$": begin
	   $swrite(outstr, "%s$%s", pre, post);  
	end 
     endcase 
  end

  return (outstr);
endfunction: Xexpand_name_optsX

function string vmm_sql_db::Xexpand_nameX(string regexp);
   string dbname;
   string opts[$];

   opts.push_back("%D");
   opts.push_back("%h");
   opts.push_back("%H");
   opts.push_back("%m");
   opts.push_back("%M");
   opts.push_back("%p");
   opts.push_back("%s");
   opts.push_back("%S");
   opts.push_back("%t");
   opts.push_back("%Y");
   opts.push_back("%%");
   opts.push_back("%$");

   dbname = regexp;
   //fix up ${var[=val]} 
   while (`vmm_str_match(dbname,"[$]{([a-zA-Z0-9.+_]*)(=[^}]+)?}")) begin
      string envar, enval, pre, post, default_enval;
      pre = `vmm_str_prematch(dbname);
      post = `vmm_str_postmatch(dbname);
      envar = `vmm_str_backref(dbname, 0);
      default_enval = `vmm_str_backref(dbname, 1);
      //remove the leading '=' in the default value
      if (default_enval == "") begin
         default_enval = default_enval.substr(1, default_enval.len() - 1); 
      end
     
      if (envar[0] == "+") begin
         if (!($value$plusargs({envar.substr(1,envar.len()-1),"=%s"}, enval))) begin
            enval = default_enval;
         end
         $swrite(dbname, "%0s%0s%0s", pre, enval, post ); 
      end else begin
         enval = vmm_sql_get_envar_dpi(envar);
         if (enval == "") begin
            enval = default_enval;
         end 
         $swrite(dbname, "%0s%0s%0s", pre, enval, post ); 
      end
   end

   //expand the other options..
   foreach (opts[i]) begin
      dbname = Xexpand_name_optsX(dbname, opts[i]);
   end

   return(dbname);

endfunction: Xexpand_nameX
                                         

function int vmm_sql_db::get_table_names(output string tablenames[],
                                         input string regexp = "."); 
   string tablename;
   string matched_tables[$];

   //get the list of tables which match this name
   foreach (this.tables[i]) begin 
       string tblname = this.tables[i].get_tblname();
       //return if not a system table and name matches...
       if (`vmm_str_match(tblname, regexp)) begin
          matched_tables.push_back(tblname);
       end
   end 

   //populate the tablenames output with the above tablenames
   tablenames = matched_tables;

   return (tablenames.size());
endfunction: get_table_names

function vmm_sql_table vmm_sql_db::Xcreate_table_baseX(string tablename,
                                                string scheme,
                                                byte datakind = 255,
                                                bit add_to_tables = 1); 
   vmm_sql_table tbl = new(this.Xexpand_nameX(tablename), scheme,
                           this, datakind);
   if (this.statement(tbl.Xget_schemaX())) begin
      tbl = null;
   end
   else begin
      this.tables.push_back(tbl);
   end

   // Create an entry in tables_table with the correct table type
   // only if it is a user table 
   if (add_to_tables && this.tables_table != null) begin
      void'(this.tables_table.insert($psprintf("\"%0s\", %0d", tablename,
                                         $unsigned(datakind))));
   end
   return (tbl);
endfunction: Xcreate_table_baseX

function vmm_sql_table vmm_sql_db::create_table(string tablename,
                                                string scheme,
                                                byte datakind = 255); 
   return(Xcreate_table_baseX(tablename, scheme, datakind));
endfunction: create_table


function void vmm_sql_db::Xcreate_system_tablesX();
  vmm_sql_table vmm_runs_table;
  string   vmm_tables;

  vmm_runs_table = this.Xcreate_table_baseX(
                      "vmm_runs",
                      "hostname VARCHAR(255), utime INTEGER, systime VARCHAR(30), tzone SMALLINT, seed INTEGER UNSIGNED, tables VARCHAR(255)",
                      vmm_sql_table::SYS_TABLE,
                      0
                   ); 

  $sformat(vmm_tables, "vmm_run_%s_%0d_%0d_%0d", this.vmm_runs_hostname,
           this.vmm_runs_t_sec, this.vmm_runs_seed, this.get_unique_id());

  void'(vmm_runs_table.insert(
     $psprintf("\"%0s\", %0d, \"%0s\", %d, %0d, \"%0s\"",
               this.vmm_runs_hostname,
               this.vmm_runs_t_sec,
               this.vmm_runs_utctime,
               this.vmm_runs_t_zone,
               this.vmm_runs_seed,
               vmm_tables))); 

  this.tables_table = this.Xcreate_table_baseX(
                         vmm_tables,
                         "tblname VARCHAR(255), datakind TINYINT",
                         vmm_sql_table::SYS_TABLE,
                         0 
                      );

endfunction: Xcreate_system_tablesX

function vmm_sql_table::new(string name,
                            string schema_data,
                            vmm_sql_db db,
                            byte datakind = 255);
   this.db = db;
   this.name = name;
   this.datakind = datakind; 
   this.schema_data = schema_data;
   //create the table creation string from the schema_data
   $swrite(this.schema, "CREATE TABLE IF NOT EXISTS %0s (%0s);",
           this.name,
           this.schema_data); 
          
endfunction: new

function string vmm_sql_table::get_tblname();
   return (this.name);
endfunction: get_tblname

function vmm_sql_db vmm_sql_table::get_db();
   return (this.db); 
endfunction: get_db

function int vmm_sql_table::insert(string data);
   string sql_stmt;
   $swrite(sql_stmt,
           "INSERT INTO %0s VALUES (%0s);",
           this.name,
           data);
   return (this.db.statement(sql_stmt));
endfunction: insert

function string vmm_sql_table::Xget_schemaX();
   return(this.schema);
endfunction: Xget_schemaX

function string vmm_sql_table::Xget_schema_dataX();
   return(this.schema_data);
endfunction: Xget_schema_dataX

function int vmm_sql_db::status();
endfunction: status

function int vmm_sql_db::statement(string sql_stmt);
endfunction: statement

function void vmm_sql_db::commit();
endfunction: commit

function void vmm_sql_db::close();
endfunction: close

`endif
//
// -------------------------------------------------------------
//    Copyright 2004-2009 Synopsys, Inc.
//    All Rights Reserved Worldwide
//
//    Licensed under the Apache License, Version 2.0 (the
//    "License"); you may not use this file except in
//    compliance with the License.  You may obtain a copy of
//    the License at
//
//        http://www.apache.org/licenses/LICENSE-2.0
//
//    Unless required by applicable law or agreed to in
//    writing, software distributed under the License is
//    distributed on an "AS IS" BASIS, WITHOUT WARRANTIES OR
//    CONDITIONS OF ANY KIND, either express or implied.  See
//    the License for the specific language governing
//    permissions and limitations under the License.
// -------------------------------------------------------------
//


`ifndef VMM_SQL_DB_ASCII__SV
`define VMM_SQL_DB_ASCII__SV


class vmm_sql_db_ascii extends vmm_sql_db;

   local bit last_failed;
   local int fp; 
   
   extern function new(string dbname,
                       bit    append = 0);
   extern virtual function int status();
   extern virtual function int statement(string sql_stmt);
   extern virtual function void close();

   // Return an ID that is unique in the DB
   extern local virtual function int get_unique_id();
endclass: vmm_sql_db_ascii

//------------------------------------------------------------------
//
//  Implementation
//

function vmm_sql_db_ascii::new(string dbname,
                               bit    append = 0);
   string expanded_name;

   super.new();

   expanded_name = Xexpand_nameX(dbname);
   this.last_failed = 0;
   this.log = new("SQLdb", expanded_name);
   this.fp = $fopen(expanded_name, (append) ? "a" : "w");
   if (!this.fp) begin
      `vmm_error(this.log, {"Unable to open ", expanded_name, " for writing."});
      this.last_failed = 1;
   end else begin
      Xcreate_system_tablesX();
   end
endfunction: new

function int vmm_sql_db_ascii::status();
   return(this.last_failed);
endfunction: status

function int vmm_sql_db_ascii::statement(string sql_stmt);
   if (!this.fp) begin
      `vmm_error(this.log, 
                 {"File ", 
                  this.log.get_instance(), 
                  " not open for writing."});
      this.last_failed = 1;
   end else begin
      $fwrite(this.fp, "%s\n", sql_stmt); 
      this.last_failed = 0;
   end 
   return(this.last_failed);
endfunction: statement

function void vmm_sql_db_ascii::close();
   $fclose(this.fp);
endfunction: close


function int vmm_sql_db_ascii::get_unique_id();
   return $ftell(this.fp);
endfunction: get_unique_id

`endif
//
// -------------------------------------------------------------
//    Copyright 2004-2008 Synopsys, Inc.
//    All Rights Reserved Worldwide
// 
//    Licensed under the Apache License, Version 2.0 (the
//    "License"); you may not use this file except in
//    compliance with the License.  You may obtain a copy of
//    the License at
// 
//        http://www.apache.org/licenses/LICENSE-2.0
// 
//    Unless required by applicable law or agreed to in
//    writing, software distributed under the License is
//    distributed on an "AS IS" BASIS, WITHOUT WARRANTIES OR
//    CONDITIONS OF ANY KIND, either express or implied.  See
//    the License for the specific language governing
//    permissions and limitations under the License.
// -------------------------------------------------------------
//


`ifndef VMM_SQL_DB_SQLITE__SV 
`define VMM_SQL_DB_SQLITE__SV 

import "DPI-C" function int vmm_sqlite_execute_dpi(string dbname, string sql);  
import "DPI-C" function void vmm_sqlite_close_db_dpi(string dbname);
import "DPI-C" function int vmm_sqlite_create_db_dpi(string dbname);  
import "DPI-C" function int vmm_sqlite_init_dpi(); 
import "DPI-C" function string vmm_sqlite_error_dpi();
import "DPI-C" function int vmm_sqlite_unique_id_dpi(string dbname);  

typedef class vmm_sql_db_sqlite; 

//MUST be a power of 2.
`define VMM_SQLITE_NUM_TRANS_TO_COMMIT 2047
class vmm_sql_db_sqlite extends vmm_sql_db;

   local string dbname;

   local static bit init_done = 0;
   local bit last_failed;
   local static int num_transactions = 0;
`ifndef VMM_SQLITE_TRANSACTION_DISABLE
   local static int num_transactions_before_commit = `VMM_SQLITE_NUM_TRANS_TO_COMMIT;
   local static bit uncommitted = 0;
`endif

   extern function new(string dbname);
   extern virtual function int status();
   extern virtual function int statement(string sql_stmt);
   extern virtual function void commit();
   extern virtual function void close();

   // Return an ID that is unique in the DB
   extern local virtual function int get_unique_id();
endclass: vmm_sql_db_sqlite

//------------------------------------------------------------------
//
//  Implementation
//

function vmm_sql_db_sqlite::new(string dbname);
   super.new();
   this.dbname = Xexpand_nameX(dbname);
   this.last_failed = 0;
   this.log = new("SQLdb", this.dbname);
   if (!init_done) begin
      if (vmm_sqlite_init_dpi()) begin
         `vmm_fatal (this.log, vmm_sqlite_error_dpi());
         this.last_failed = 1;
      end else begin
         init_done = 1;
      end
   end    
   if (vmm_sqlite_create_db_dpi(this.dbname)) begin
      `vmm_error (this.log, vmm_sqlite_error_dpi());
      this.last_failed = 1;
   end else begin
      Xcreate_system_tablesX();
   end
endfunction: new

function int vmm_sql_db_sqlite::status();
   return(this.last_failed);
endfunction: status

function int vmm_sql_db_sqlite::statement(string sql_stmt);
`ifndef VMM_SQLITE_TRANSACTION_DISABLE
   int num_transactions_modulo = num_transactions & num_transactions_before_commit;
   if ((num_transactions_modulo == 0) && (this.uncommitted == 0)) begin
      void'(vmm_sqlite_execute_dpi(this.log.get_instance(), "BEGIN TRANSACTION;"));
      this.uncommitted = 1;
   end
`endif
   if(vmm_sqlite_execute_dpi(this.log.get_instance(), sql_stmt)) begin
      this.last_failed = 1;
      `vmm_error (this.log, vmm_sqlite_error_dpi());
   end else begin
      this.last_failed = 0;
   end
`ifndef VMM_SQLITE_TRANSACTION_DISABLE
   if (num_transactions_modulo == num_transactions_before_commit) begin
      void'(vmm_sqlite_execute_dpi(this.log.get_instance(), "END TRANSACTION;"));
      this.uncommitted = 0;
   end
`endif
   num_transactions++;
   return(this.last_failed);
endfunction: statement

function void vmm_sql_db_sqlite::commit();
`ifndef VMM_SQLITE_TRANSACTION_DISABLE
   if (this.uncommitted) begin
      //commit, and begin a new transaction
      void'(vmm_sqlite_execute_dpi(this.log.get_instance(), "END TRANSACTION;"));
      void'(vmm_sqlite_execute_dpi(this.log.get_instance(), "BEGIN TRANSACTION;"));
   end
`endif
endfunction: commit

function void vmm_sql_db_sqlite::close();
`ifndef VMM_SQLITE_TRANSACTION_DISABLE
   //if commit has not already happend, commit transaction before closing. 
   if (this.uncommitted) begin
      void'(vmm_sqlite_execute_dpi(this.log.get_instance(), "END TRANSACTION;"));
      this.uncommitted = 0;
   end
`endif
   vmm_sqlite_close_db_dpi(this.log.get_instance());
endfunction: close


function int vmm_sql_db_sqlite::get_unique_id();
   // Need to return a unique ID from the DB.
   // like the number of rows in the vmm_runs table...
   return vmm_sqlite_unique_id_dpi(this.dbname);
endfunction: get_unique_id

`endif

`endif

//
// -------------------------------------------------------------
//    Copyright 2004-2009 Synopsys, Inc.
//    All Rights Reserved Worldwide
//
//    Licensed under the Apache License, Version 2.0 (the
//    "License"); you may not use this file except in
//    compliance with the License.  You may obtain a copy of
//    the License at
//
//        http://www.apache.org/licenses/LICENSE-2.0
//
//    Unless required by applicable law or agreed to in
//    writing, software distributed under the License is
//    distributed on an "AS IS" BASIS, WITHOUT WARRANTIES OR
//    CONDITIONS OF ANY KIND, either express or implied.  See
//    the License for the specific language governing
//    permissions and limitations under the License.
// -------------------------------------------------------------
//


`ifndef VMM_PERF_TENURE__SV
`define VMM_PERF_TENURE__SV


class vmm_perf_tenure #(type T =vmm_data, object_policy = vmm_data_object_policy);

   local static int unsigned next_tenure_id = 0;

   local int unsigned tenure_id;
   local int unsigned initiator_id;
   local int unsigned target_id;

   local T tr;

   extern function new(int unsigned initiator_id = 0,
                       int unsigned target_id    = 0,
                       T     tr           = null);

   extern function int unsigned get_tenure_id();
   extern function int unsigned get_initiator_id();
   extern function int unsigned get_target_id();
   function T get_tr();
      return this.tr;
   endfunction: get_tr

   extern virtual function string psdisplay(string prefix = "");
endclass: vmm_perf_tenure


function vmm_perf_tenure::new(int unsigned initiator_id = 0,
                              int unsigned target_id = 0,
                              T     tr = null);
   this.tenure_id    = this.next_tenure_id++;
   this.initiator_id = initiator_id;
   this.target_id    = target_id;
   this.tr           = tr;
endfunction: new


function int unsigned vmm_perf_tenure::get_tenure_id();
   return this.tenure_id;
endfunction: get_tenure_id

function int unsigned vmm_perf_tenure::get_initiator_id();
   return this.initiator_id;
endfunction: get_initiator_id


function int unsigned vmm_perf_tenure::get_target_id();
   return this.target_id;
endfunction: get_target_id




function string vmm_perf_tenure::psdisplay(string prefix = "");
   $sformat(psdisplay, "%sTenure #%0d, %0d->%0d", prefix,
            this.tenure_id, this.initiator_id, this.target_id);
   if (this.tr != null) begin
      $sformat(psdisplay, "%s\n%s", psdisplay, object_policy::psdisplay(tr,{prefix, "   "}));
   end
endfunction: psdisplay


`endif // VMM_PERF_TENURE__SV
//
// -------------------------------------------------------------
//    Copyright 2004-2009 Synopsys, Inc.
//    All Rights Reserved Worldwide
//
//    Licensed under the Apache License, Version 2.0 (the
//    "License"); you may not use this file except in
//    compliance with the License.  You may obtain a copy of
//    the License at
//
//        http://www.apache.org/licenses/LICENSE-2.0
//
//    Unless required by applicable law or agreed to in
//    writing, software distributed under the License is
//    distributed on an "AS IS" BASIS, WITHOUT WARRANTIES OR
//    CONDITIONS OF ANY KIND, either express or implied.  See
//    the License for the specific language governing
//    permissions and limitations under the License.
// -------------------------------------------------------------
//


`ifndef VMM_PERF_ANALYZER__SV
`define VMM_PERF_ANALYZER__SV


class vmm_perf_data #(type T =vmm_data, object_policy = vmm_data_object_policy);
   time start_time;
   time end_time;
   time resume_time;
   time active_time = 0;
   string more_data;

   bit  aborted;

   vmm_perf_tenure #(T, object_policy) tenure;
endclass: vmm_perf_data


typedef class vmm_perf_analyzer;


class vmm_perf_analyzer_callbacks #(type T =vmm_data, object_policy = vmm_data_object_policy);
   virtual function void analyze_tenure(vmm_perf_analyzer #(T, object_policy) analyzer,
                                        vmm_perf_tenure #(T, object_policy)   tenure,
                                        ref time          start_time,
                                        ref time          end_time,
                                        ref time          active_time,
                                        ref bit           aborted,
                                        ref string        more_data,
                                        ref bit           filtered);
   endfunction
endclass

class vmm_perf_analyzer #(type T =vmm_data, object_policy = vmm_data_object_policy);

   typedef enum {SOFT, HARD} reset_e;

   vmm_log log;

   local int unsigned max_n_initiators;
   local int unsigned max_n_targets;
   local int unsigned max_n_concurrent;

   local int unsigned known_initiators[*];
   local int unsigned known_targets[*];

   protected vmm_perf_data #(T, object_policy) active[$];
   protected vmm_perf_data #(T, object_policy) suspended[$];
   protected vmm_perf_data #(T, object_policy) completed[$];

   local vmm_sql_table sql_table;
   local string        user_schema;

   local vmm_perf_analyzer_callbacks #(T, object_policy) cbs[$];

   // For simple report
   protected time min_time;
   protected time max_time;
   protected time active_time;
   protected time min_abort_time;
   protected time max_abort_time;
   protected time abort_time;
   protected int  n;

   extern function new(string       name             = "",
                       vmm_sql_db   sql_db,
                       int unsigned max_n_initiators = 0,
                       int unsigned max_n_targets    = 0,
                       int unsigned max_n_concurrent = 1,
                       string user_schema = "");

   extern virtual function time now();

   extern function void start_tenure(vmm_perf_tenure #(T, object_policy) tenure);
   extern function void suspend_tenure(vmm_perf_tenure #(T, object_policy) tenure);
   extern function void resume_tenure(vmm_perf_tenure #(T, object_policy) tenure);
   extern function void end_tenure(vmm_perf_tenure #(T, object_policy) tenure,
                                   string more_data = "");
   extern function void abort_tenure(vmm_perf_tenure #(T, object_policy) tenure,
                                     string more_data = "");
   extern function bit add_tenure(int      initiator_id = -1,
                                  int      target_id    = -1,
                                  time     start_time,
                                  time     end_time,
                                  T tr           = null,
                                  time     active_time  = 0,
                                  bit      aborted      = 0,
                                  string   more_data    = "");

   extern virtual function string psdisplay(string prefix = "");
   extern virtual function void report(string name         = "",
                                       bit    brief        = 1,
                                       string foMode       = "w");

   extern function vmm_sql_db get_db();
   extern function void save_db();
   extern function void save_db_txt(string name = "");

   extern function void reset(reset_e rst_typ = SOFT);

   extern function void append_callback(vmm_perf_analyzer_callbacks #(T, object_policy) cb);
   extern function void prepend_callback(vmm_perf_analyzer_callbacks #(T, object_policy) cb);
   extern function void unregister_callback(vmm_perf_analyzer_callbacks #(T, object_policy) cb);
endclass: vmm_perf_analyzer

function vmm_perf_analyzer::new(string       name = "",
                                vmm_sql_db   sql_db,
                                int unsigned max_n_initiators = 0,
                                int unsigned max_n_targets = 0,
                                int unsigned max_n_concurrent = 1,
                                string user_schema = "");
   string schema;

   this.log = new("Performance Analyzer", name);

   this.max_n_initiators = max_n_initiators;
   this.max_n_targets = max_n_targets;

   this.max_n_concurrent = max_n_concurrent;
   if (this.max_n_concurrent == 0) this.max_n_concurrent = (1<<31)-1;

   schema = "tenureID integer, initiatorID integer, targetID integer, start bigint, end bigint, active bigint, Abort tinyint";
   this.user_schema = user_schema;
   if (user_schema != "") schema = {schema, ", ", user_schema};
   this.sql_table = sql_db.create_table(name, schema, 0);

   this.active_time = 0;
   this.abort_time = 0;
   this.max_time = 0;
   this.min_time = '1;
   this.max_abort_time = 0;
   this.min_abort_time = '1;
   this.n = 0;
endfunction: new


function time vmm_perf_analyzer::now();
   return $time();
endfunction: now


function void vmm_perf_analyzer::start_tenure(vmm_perf_tenure #(T, object_policy) tenure);
   vmm_perf_data #(T, object_policy) datum;

   if (tenure == null) begin
      `vmm_error(this.log, "Attempting to start a NULL tenure");
      return;
   end

   foreach (this.active[i]) begin
      if (this.active[i].tenure == tenure) begin
         `vmm_error(this.log, {"Attempting to start an already-active tenure: ",
                               tenure.psdisplay()});
         return;
      end
   end

   if (this.max_n_initiators > 0) begin
      if (!this.known_initiators.exists(tenure.get_initiator_id())) begin
         this.known_initiators[tenure.get_initiator_id()] = 1;
         if (this.known_initiators.num() > this.max_n_initiators) begin
            `vmm_error(this.log, $psprintf("Too many initiators: %0d > %0d",
                                           this.known_initiators.num(),
                                           this.max_n_initiators));
         end
      end
   end

   if (this.max_n_targets > 0) begin
      if (!this.known_targets.exists(tenure.get_initiator_id())) begin
         this.known_targets[tenure.get_target_id()] = 1;
         if (this.known_targets.num() > this.max_n_targets) begin
            `vmm_error(this.log, $psprintf("Too many targets: %0d > %0d",
                                           this.known_targets.num(),
                                           this.max_n_targets));
         end
      end
   end

   datum = new;
   datum.tenure = tenure;

   datum.start_time = this.now();
   datum.resume_time = datum.start_time;

   this.active.push_back(datum);

   if (this.active.size() > this.max_n_concurrent) begin
      `vmm_error(this.log, $psprintf("Too many active tenures: %0d > %0d",
                                     this.active.size(), this.max_n_concurrent));
      foreach (this.active[i]) begin
         `vmm_debug(this.log, this.active[i].tenure.psdisplay("Active: "));
      end
   end
endfunction: start_tenure


function void vmm_perf_analyzer::suspend_tenure(vmm_perf_tenure #(T, object_policy) tenure);
   if (tenure == null) begin
      `vmm_error(this.log, "Attempting to suspend a NULL tenure");
      return;
   end

   foreach (this.active[i]) begin
      if (this.active[i].tenure == tenure) begin
         vmm_perf_data #(T, object_policy) datum = this.active[i];

         this.active.delete(i);
         this.suspended.push_back(datum);
         datum.active_time += this.now() - datum.resume_time;

         return;
      end
   end

   `vmm_error(this.log, {"Attempting to suspend a non-active tenure: ",
                         tenure.psdisplay()});
endfunction: suspend_tenure


function void vmm_perf_analyzer::resume_tenure(vmm_perf_tenure #(T, object_policy) tenure);
   if (tenure == null) begin
      `vmm_error(this.log, "Attempting to resume a NULL tenure");
      return;
   end

   foreach (this.suspended[i]) begin
      if (this.suspended[i].tenure == tenure) begin
         vmm_perf_data #(T, object_policy) datum = this.suspended[i];

         this.suspended.delete(i);
         this.active.push_back(datum);

         datum.resume_time = datum.start_time;

         if (this.active.size() > this.max_n_concurrent) begin
            `vmm_error(this.log, $psprintf("Too many active tenures: %0d > %0d",
                                           this.active.size(), this.max_n_concurrent));
         end
         return;
      end
   end
   `vmm_error(this.log, {"Attempting to resume a non-suspended tenure: ",
                         tenure.psdisplay()});
endfunction: resume_tenure


function void vmm_perf_analyzer::end_tenure(vmm_perf_tenure #(T, object_policy) tenure, 
                                            string          more_data = "");
   if (tenure == null) begin
      `vmm_error(this.log, "Attempting to end a NULL tenure");
      return;
   end

   foreach (this.active[i]) begin
      if (this.active[i].tenure == tenure) begin
         vmm_perf_data #(T, object_policy) datum = this.active[i];
         bit filtered = 0;

         this.active.delete(i);

         datum.end_time = this.now();
         datum.active_time += this.now() - datum.resume_time;
         datum.aborted = 0;
         datum.more_data = more_data;

         foreach (this.cbs[i]) begin
            this.cbs[i].analyze_tenure(this,
                                       datum.tenure,
                                       datum.start_time,
                                       datum.end_time,
                                       datum.active_time,
                                       datum.aborted,
                                       datum.more_data,
                                       filtered);
         end

         if (filtered) return;

         if (datum.end_time < datum.start_time) begin
            `vmm_warning(this.log, $psprintf("Tenure modified with end time (%0d) < start time (%0d)", datum.end_time, datum.start_time));
            return;
         end

         if (datum.active_time > datum.end_time - datum.start_time) begin
            `vmm_error(this.log, $psprintf("Tenure modified with active time (%0d) > end time - start time (%0d)", datum.active_time, datum.end_time - datum.start_time));
            return;
         end

         this.completed.push_back(datum);

         this.active_time += datum.active_time;
         if (this.min_time > datum.active_time) this.min_time = datum.active_time;
         if (this.max_time < datum.active_time) this.max_time = datum.active_time;
         this.n++;

         return;
      end
   end

   `vmm_error(this.log, {"Attempting to end a non-active tenure: ",
                         tenure.psdisplay()});
endfunction: end_tenure


function void vmm_perf_analyzer::abort_tenure(vmm_perf_tenure #(T, object_policy) tenure,
                                              string          more_data = "");
   if (tenure == null) begin
      `vmm_error(this.log, "Attemtping to abort a NULL tenure");
      return;
   end

   foreach (this.active[i]) begin
      if (this.active[i].tenure == tenure) begin
         vmm_perf_data #(T, object_policy) datum = this.active[i];
         bit filtered = 0;

         this.active.delete(i);

         datum.end_time = this.now();
         datum.active_time += this.now() - datum.resume_time;
         datum.aborted = 1;
         datum.more_data = more_data;

         foreach (this.cbs[i]) begin
            this.cbs[i].analyze_tenure(this,
                                       datum.tenure,
                                       datum.start_time,
                                       datum.end_time,
                                       datum.active_time,
                                       datum.aborted,
                                       datum.more_data,
                                       filtered);
         end

         if (filtered) return;

         if (datum.end_time < datum.start_time) begin
            `vmm_warning(this.log, $psprintf("Tenure modified with end time (%0d) < start time (%0d)", datum.end_time, datum.start_time));
            return;
         end

         if (datum.active_time > datum.end_time - datum.start_time) begin
            `vmm_error(this.log, $psprintf("Tenure modified with active time (%0d) > end time - start time (%0d)", datum.active_time, datum.end_time - datum.start_time));
            return;
         end

         this.completed.push_back(datum);

         this.active_time += datum.active_time;
         if (this.min_time > datum.active_time) this.min_time = datum.active_time;
         if (this.max_time < datum.active_time) this.max_time = datum.active_time;

         this.abort_time += datum.active_time;
         if (this.min_abort_time > datum.active_time) this.min_abort_time = datum.active_time;
         if (this.max_abort_time < datum.active_time) this.max_abort_time = datum.active_time;
         this.n++;

         return;
      end
   end

   `vmm_error(this.log, {"Attempting to abort a non-active tenure: ",
                         tenure.psdisplay()});
endfunction: abort_tenure


function bit vmm_perf_analyzer::add_tenure(int      initiator_id = -1,
                                           int      target_id = -1,
                                           time     start_time,
                                           time     end_time,
                                           T tr = null,
                                           time     active_time = 0,
                                           bit      aborted = 0,
                                           string   more_data = "");
   if (end_time < start_time) begin
      `vmm_error(this.log, $psprintf("Attempting to add tenure with end time (%0d) < start time (%0d)", end_time, start_time));
      return 0;
   end

   if (active_time > end_time - start_time) begin
      `vmm_error(this.log, $psprintf("Attempting to add tenure with active time (%0d) > end time - start time (%0d)", active_time, end_time - start_time));
      return 0;
   end

   if (active_time == 0) active_time = end_time - start_time;

   begin
      vmm_perf_tenure #(T, object_policy) tenure = new(initiator_id, target_id, tr);
      bit             filtered = 0;

      foreach (this.cbs[i]) begin
         this.cbs[i].analyze_tenure(this,
                                    tenure,
                                    start_time,
                                    end_time,
                                    active_time,
                                    aborted,
                                    more_data,
                                    filtered);
      end

      if (filtered) return 1;

      if (end_time < start_time) begin
         `vmm_error(this.log, $psprintf("Tenure modified with end time (%0d) < start time (%0d)", end_time, start_time));
         return 0;
      end

      if (active_time > end_time - start_time) begin
         `vmm_error(this.log, $psprintf("Tenure modified with active time (%0d) > end time - start time (%0d)", active_time, end_time - start_time));
         return 0;
      end

      begin
         vmm_perf_data #(T, object_policy)   datum = new;

         datum.tenure      = tenure;
         datum.start_time  = start_time;
         datum.end_time    = end_time;
         datum.active_time = active_time;
         datum.aborted     = aborted;
         datum.more_data   = more_data;

         this.completed.push_back(datum);

         this.active_time += datum.active_time;
         if (this.min_time > datum.active_time) this.min_time = datum.active_time;
         if (this.max_time < datum.active_time) this.max_time = datum.active_time;

         if (aborted) begin
            this.abort_time += datum.active_time;
            if (this.min_abort_time > datum.active_time) this.min_abort_time = datum.active_time;
            if (this.max_abort_time < datum.active_time) this.max_abort_time = datum.active_time;
         end
         this.n++;

      end
   end

   return 1;
endfunction: add_tenure


function string vmm_perf_analyzer::psdisplay(string prefix = "");
   $sformat(psdisplay, "%s-- Performance Analyzer Status --", prefix);
   $sformat(psdisplay, "%s\n%sMax init/targ/conc = %0d/%0d/%0d",
            psdisplay, prefix, this.max_n_initiators, this.max_n_targets,
            this.max_n_concurrent);
   $sformat(psdisplay, "%s\n%sActive tenures:", psdisplay, prefix);
   foreach (this.active[i]) begin
      $sformat(psdisplay, "%s\n%s", psdisplay, this.active[i].tenure.psdisplay({prefix, "   "}));
   end
   $sformat(psdisplay, "%s\n%sSuspended tenures:", psdisplay, prefix);
   foreach (this.suspended[i]) begin
      $sformat(psdisplay, "%s\n%s", psdisplay, this.suspended[i].tenure.psdisplay({prefix, "   "}));
   end
endfunction: psdisplay


function void vmm_perf_analyzer::report(string name = "",
                                        bit    brief = 1,
                                        string foMode       = "w");
   int fp = 32'h8000_0001; // STDOUT

   if (name != "") begin
      fp = $fopen(name, foMode);
      if (!fp) begin
         `vmm_error(this.log, {"Unable to open ", name, " for writing."});
         return;
      end
   end
   
   $fwrite(fp, "\nPerformance Analysis Report for %s (based on %0d data points)\n", this.log.get_instance(), n);
   $fwrite(fp, "====================================================================\n");
   $fwrite(fp, "                            All Completed  |              Aborted\n");

   if (min_abort_time != '1) begin
      $fwrite(fp, "Min Tenure Duration: %d  | %d\n",
           this.min_time, this.min_abort_time);
      $fwrite(fp, "Avg Tenure Duration: %d  | %d\n",
           this.active_time / n, this.abort_time / n);
      $fwrite(fp, "Max Tenure Duration: %d  | %d\n",
           this.max_time, this.max_abort_time);
      $fwrite(fp, "Utilization        : %d%% | %d%%\n",
           (this.active_time * 100) / this.now(),
           (this.abort_time * 100) / this.now());
   end
   else begin
      $fwrite(fp, "Min Tenure Duration: %d  |                   %s\n",
           this.min_time, "-1");
      $fwrite(fp, "Avg Tenure Duration: %d  | %d\n",
           this.active_time / n, this.abort_time / n);
      $fwrite(fp, "Max Tenure Duration: %d  | %d\n",
           this.max_time, this.max_abort_time);
      $fwrite(fp, "Utilization        : %d%% | %d%%\n",
           (this.active_time * 100) / this.now(),
           (this.abort_time * 100) / this.now());
   end

   if (name != "") begin
      $fclose(fp);
   end

   if (this.active.size() != 0 ||
       this.suspended.size() != 0) begin
      `vmm_warning(this.log, $psprintf("There are %0d active/suspended tenures not included in the report",
                   this.active.size() + this.suspended.size()));
   end
endfunction: report

function vmm_sql_db vmm_perf_analyzer::get_db();
   return this.sql_table.get_db();
endfunction: get_db

function void vmm_perf_analyzer::save_db();
   foreach (this.completed[i]) begin
      vmm_perf_data #(T, object_policy)   datum  = this.completed[i];
      vmm_perf_tenure #(T, object_policy) tenure = datum.tenure;
      string row;

      $sformat(row, "%0d,%0d,%0d,%0d,%0d,%0d,%b",
	       tenure.get_tenure_id(),
	       tenure.get_initiator_id(), 
	       tenure.get_target_id(),
	       datum.start_time, 
	       datum.end_time, 
	       datum.active_time, 
	       datum.aborted);

      if (this.user_schema != "") row = {row, ",", datum.more_data};

      void'(this.sql_table.insert(row));
   end
   this.completed.delete();

   begin
      vmm_sql_db sql_db = this.sql_table.get_db();
      sql_db.commit();
   end

   if (this.active.size() != 0 ||
       this.suspended.size() != 0) begin
      `vmm_warning(this.log, $psprintf("There are %0d active/suspended tenures not included in the report",
                   this.active.size() + this.suspended.size()));
   end
endfunction: save_db

function void vmm_perf_analyzer::save_db_txt(string name = "");
   int fp;

   if (name == "") begin
      name = {this.log.get_instance(), ".perf.db"};
   end
   
   fp = $fopen(name, "w");
   if (!fp) begin
      `vmm_error(this.log, {"Unable to open ", name, " for writing."});
      return;
   end

   $fwrite(fp,"TenureID InitiatorID TargetID Start End Active Abort\n");
   foreach (this.completed[i]) begin
      vmm_perf_data #(T, object_policy)   datum  = this.completed[i];
      vmm_perf_tenure #(T, object_policy) tenure = datum.tenure;

      if (datum.more_data != "") begin
         $fwrite(fp, "%0d,%0d,%0d,%0d,%0d,%0d,%b,%s", tenure.get_tenure_id(),
                 tenure.get_initiator_id(), tenure.get_target_id(),
                 datum.start_time, datum.end_time, datum.active_time, datum.aborted,
                 datum.more_data);
      end
      else begin
         $fwrite(fp, "%0d %0d %0d %0d %0d %0d %b\n", tenure.get_tenure_id(),
                 tenure.get_initiator_id(), tenure.get_target_id(),
                 datum.start_time, datum.end_time, datum.active_time, datum.aborted);
      end
   end

   $fclose(fp);

   if (this.active.size() != 0 ||
       this.suspended.size() != 0) begin
      `vmm_warning(this.log, $psprintf("There are %0d active/suspended tenures not included in the DB",
                   this.active.size() + this.suspended.size()));
   end
endfunction: save_db_txt

function void vmm_perf_analyzer::reset(reset_e rst_typ = SOFT);
   this.known_initiators.delete();
   this.known_targets.delete();
   this.active.delete();
   this.completed.delete();
   begin
     vmm_sql_db sql_db = this.sql_table.get_db();
     void'(sql_db.statement(
         $psprintf(
             "DELETE FROM TABLE %s;",
             this.sql_table.get_tblname)
         ));
   end

   this.active_time = 0;
   this.abort_time = 0;
   this.max_time = 0;
   this.min_time = '1;
   this.max_abort_time = 0;
   this.min_abort_time = '1;
   this.n = 0;

   if (rst_typ == HARD) begin
      this.cbs.delete();
   end
endfunction: reset


function void vmm_perf_analyzer::append_callback(vmm_perf_analyzer_callbacks #(T, object_policy) cb);
   foreach (this.cbs[i]) begin
      if (this.cbs[i] == cb) begin
         `vmm_warning(this.log, "Callback has already been registered");
         return;
      end
   end
   
   // Append new callback
   this.cbs.push_back(cb);
endfunction: append_callback


function void vmm_perf_analyzer::prepend_callback(vmm_perf_analyzer_callbacks #(T, object_policy) cb);
   foreach (this.cbs[i]) begin
      if (this.cbs[i] == cb) begin
         `vmm_warning(this.log, "Callback has already been registered");
         return;
      end
   end
   
   // Prepend new callback
   this.cbs.push_front(cb);
endfunction: prepend_callback


function void vmm_perf_analyzer::unregister_callback(vmm_perf_analyzer_callbacks #(T, object_policy) cb);
   foreach (this.cbs[i]) begin
      if (this.cbs[i] == cb) begin
         int j = i;
         // Unregister it
         this.cbs.delete(j);
         return;
      end
   end

   `vmm_warning(this.log, "Callback was not registered");
endfunction: unregister_callback

`endif // VMM_PERF_ANALYZER__SV
//
// -------------------------------------------------------------
//    Copyright 2004-2009 Synopsys, Inc.
//    All Rights Reserved Worldwide
//
//    Licensed under the Apache License, Version 2.0 (the
//    "License"); you may not use this file except in
//    compliance with the License.  You may obtain a copy of
//    the License at
//
//        http://www.apache.org/licenses/LICENSE-2.0
//
//    Unless required by applicable law or agreed to in
//    writing, software distributed under the License is
//    distributed on an "AS IS" BASIS, WITHOUT WARRANTIES OR
//    CONDITIONS OF ANY KIND, either express or implied.  See
//    the License for the specific language governing
//    permissions and limitations under the License.
// -------------------------------------------------------------
//

`ifndef VMM_PERF_VERSION__SV
`define VMM_PERF_VERSION__SV

class vmm_perf_version;
   function int major();
      major = 1;
   endfunction: major

   function int minor();
      minor = 1;
   endfunction: minor

   function int patch();
      patch = 12;
   endfunction: patch


   function string vendor();
      vendor = "Synopsys";
   endfunction: vendor

   function void display(string prefix = "");
      $write("%s\n", this.psdisplay(prefix));
   endfunction: display

   function string psdisplay(string prefix = "");
      $sformat(psdisplay, "%sVMM Performance Analyzer Version %0d.%0d.%0d (%s)",
               prefix, this.major(), this.minor(), this.patch(), this.vendor());
   endfunction: psdisplay
endclass: vmm_perf_version

`endif // VMM_PERF_VERSION__SV


`endif // VMM_PERF__SV
