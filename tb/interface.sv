interface alu_intf();
  logic [3:0] A;
  logic [3:0] B;
  logic [3:0] res;
  logic [2:0] opcode;
  logic carry, zero_flag, ovf, neg;
  
  modport alu_driver(output A, B, opcode);
  modport alu_monitor(input A, B, opcode, res, zero_flag, carry, ovf, neg);
  
  
endinterface
