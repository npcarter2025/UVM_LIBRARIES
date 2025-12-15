`ifndef DISTSIM_COMP_PKG
`define DISTSIM_COMP_PKG

`define VCSDISTSIM_FLAG_ARRAY_SIZE 10000 

package vcsdistsim_pkg;
static bit waitFlags[`VCSDISTSIM_FLAG_ARRAY_SIZE] ;
static int index = 0;

static function int getIndex();
  return (index++ % `VCSDISTSIM_FLAG_ARRAY_SIZE );
endfunction
endpackage

`include "vcsdistsim_macros.svp" 

`endif
