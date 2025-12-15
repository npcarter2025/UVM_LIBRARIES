
`define vmmd_scenario_begin(dut, scname) \
class scname extends dut``_scenario_base; \
  `vmm_scenario_new(scname) \
  `vmm_scenario_member_begin(scname) \
  `vmm_scenario_member_end(scname) \

`define vmmd_scenario_end(dut, scname) \
endclass: scname


`define vmmd_test_begin(dut, testname) \
class testname extends dut``_test_base; \
   function new(); \
     super.new(`"testname`"); \
   endfunction
   
  
`define vmmd_test_end(dut, testname) \
endclass: testname \
testname testname``_inst = new();

`define vmmd_execute_scenario(scen) \
begin \
  int n; \
  bit stat; \
  scen scn = new; \
  stat = scn.randomize(); \
  scn.execute(n); \
end
  
`define vmmd_execute_trans(inst) \
  inst.do_random();

`define vmmd_execute_trans_with(name, inst, block) \
  begin \
    bit res; \
    name``_trans tr = new; \
    res = tr.randomize() with { block }; \
    inst.do_random(tr); \
  end

`define vmmd_execute_scenario_with(scname, block) \
  begin \
    bit res; \
    int n; \
    scname scn = new(); \
    res = scn.randomize() with { block }; \
    scn.execute(n); \
  end



