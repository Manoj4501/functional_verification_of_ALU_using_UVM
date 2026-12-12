
`include "interface.sv"
`include "tb_pkg.sv"

import tb_pkg::*;

class base_test extends test;
  `uvm_component_utils(base_test)
  
  function new(string name = "base_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction
endclass

module top;
  
  alu_intf intf();
  
  alu dut(.A(intf.A), .B(intf.B), .opcode(intf.opcode), .res(intf.res), .zero_flag(intf.zero_flag), .ovf(intf.ovf), .neg(intf.neg), .carry(intf.carry));
  
  
  base_test t;
  
  initial begin
    uvm_config_db#(virtual alu_intf)::set(null,"*", "intf", intf);
    run_test("base_test");
  end
  
endmodule
