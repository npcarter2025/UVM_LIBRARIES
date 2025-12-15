(* zebu_model *)
module zebu_cosim_aux;
export "DPI-C" function zebu_cosim_aux_set_plusargs;
import "DPI-C" function void ZEMI4_setNoThread();
import "DPI-C" function void ZEMI4_3PSIM_setZcuiWorkPath(string pathname);
import "DPI-C" function void ZEMI4_setVerbose();
import "DPI-C" function void ZEMI4_setDebug();
import "DPI-C" function void ZEMI4_setCcall();
import "DPI-C" function void ZEMI4_set_ccall_synth();
import "DPI-C" function void ZEMI4_3PSIM_setErrorOutUnfinishedTBRequests();
import "DPI-C" function void ZEMI4_3PSIM_setCcallClock(string clockname);
import "DPI-C" function void ZEMI4_3PSIM_setScopeMapFile(string scopemap);
import "DPI-C" function void ZEMI4_3PSIM_setSvLibs(string svlibs);
import "DPI-C" function void ZEMI4_close();
import "DPI-C" function void ZEMI4_3PSIM_open();
import "DPI-C" function void ZEMI4_3PSIM_setNumProcessIdsForImpCtxtTask(input int nIds);
import "DPI-C" context task ZEMI4_3PSIM_serviceloop();
function zebu_cosim_aux_set_plusargs;
    reg [1024:1] strvalue;
    ZEMI4_3PSIM_setNumProcessIdsForImpCtxtTask(0);
    if ($test$plusargs("zemi4nothread")) begin
	ZEMI4_setNoThread();
    end
    if ($value$plusargs("zwork=%s", strvalue)) begin
	ZEMI4_3PSIM_setZcuiWorkPath(strvalue);
    end
    if ($value$plusargs("zcui.work=%s", strvalue)) begin
	ZEMI4_3PSIM_setZcuiWorkPath(strvalue);
    end
    if ($value$plusargs("zebu.work=%s", strvalue)) begin
	ZEMI4_3PSIM_setZcuiWorkPath(strvalue);
    end
    if ($test$plusargs("zebu+verbose")) begin
	ZEMI4_setVerbose();
    end
    if ($test$plusargs("zebu+debug")) begin
	ZEMI4_setDebug();
    end
    if ($test$plusargs("zebu+ccall")) begin
	ZEMI4_setCcall();
	if ($test$plusargs("zebu+callsynch")) begin
	    ZEMI4_set_ccall_synth();
	end
    end
    if ($test$plusargs("errUnfinishedTBRequests")) begin
	ZEMI4_3PSIM_setErrorOutUnfinishedTBRequests();
    end
    if ($value$plusargs("zebu+ccallclock=%s", strvalue)) begin
	ZEMI4_3PSIM_setCcallClock(strvalue);
    end
    if ($value$plusargs("scopemapfile=%s", strvalue)) begin
	ZEMI4_3PSIM_setScopeMapFile(strvalue);
    end
    if ($value$plusargs("zebu+sv_lib=%s", strvalue)) begin
	ZEMI4_3PSIM_setSvLibs(strvalue);
    end
endfunction
export "DPI-C" function zebu_cosim_aux_get_hdlcosimxtor_path;
function string zebu_cosim_aux_get_hdlcosimxtor_path;
    zebu_cosim_aux_get_hdlcosimxtor_path = "test_bench.HDL_COSIM_XTOR";
endfunction
initial begin
    ZEMI4_3PSIM_open();
    ZEMI4_3PSIM_serviceloop();
end
final begin
    ZEMI4_close();
end
int ts_dummy_e = 0;
export "DPI-C" task zebu_cosim_aux_advanceSimTime;
task zebu_cosim_aux_advanceSimTime(input int ts);
if (ts) begin
    #ts;
end
ts_dummy_e = ts_dummy_e + 1;
@(ts_dummy_e);
#0;
endtask

export "DPI-C" task zebu_cosim_aux_triggerExpDpiEvent;
task automatic zebu_cosim_aux_triggerExpDpiEvent(input int taskId);
endtask
export "DPI-C" task zebu_cosim_aux_suspendExpDpiThread;
task automatic zebu_cosim_aux_suspendExpDpiThread(input int taskId);
endtask
export "DPI-C" task zebu_cosim_aux_finish;
task automatic zebu_cosim_aux_finish;
    $finish;
endtask

export "DPI-C" task zebu_cosim_aux_do_next_import;
task automatic zebu_cosim_aux_do_next_import(input int processId);
endtask

import "DPI-C" context task ZEMI4TC3P_do_next_import(input int id);

ZEBU_COSIM_AUX_syncReNBA u_syncReNBA();

endmodule
program ZEBU_COSIM_AUX_syncReNBA();
initial forever begin
    zebu_cosim_aux.ts_dummy_e = zebu_cosim_aux.ts_dummy_e + 1;
    @(zebu_cosim_aux.ts_dummy_e);
end
endprogram
