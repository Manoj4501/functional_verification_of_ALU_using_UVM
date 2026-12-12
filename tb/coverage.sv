class coverage;
  transaction t1;
  mailbox  #(transaction) mbx;
  
  covergroup cg_alu;
    option.per_instance = 1;
    option.comment = "Functional coverage for alu";
    
    cp_opcode: coverpoint t1.opcode{
      bins add_op = {3'b000};
      bins sub_op = {3'b001};
      bins logic_op = {3'b010, 3'b011, 3'b100, 3'b101};
      bins shift_op = {3'b110, 3'b111};
    }
    
    cp_all_ops: coverpoint t1.opcode{
      bins op[] = {[0:7]};
    }
    
    cp_A: coverpoint t1.A{
      bins zero = {4'h0};
      bins max_pos = {4'h7};
      bins min_neg = {4'h8};
      bins all_one = {4'hf};
      bins others = default;
    }
    
    cp_B: coverpoint t1.B{
      bins zero = {4'h0};
      bins max_pos = {4'h7};
      bins min_neg = {4'h8};
      bins all_one = {4'hf};
      bins others = default;
    }
    
    cp_carry: coverpoint t1.carry;
    cp_zero_flag: coverpoint t1.zero_flag;
    cp_ovf: coverpoint t1.ovf;
    cp_neg: coverpoint t1.neg;
    
    cx_op_carry: cross cp_opcode, cp_carry{
      ignore_bins no_carry_logic = binsof(cp_opcode.logic_op) && binsof(cp_carry) intersect {1};
    }
    
    cx_op_ovf : cross cp_opcode, cp_ovf{
      ignore_bins no_ovf_logic = binsof(cp_opcode.logic_op) && binsof(cp_ovf) intersect {1};
      ignore_bins no_ovf_shift = binsof(cp_opcode.shift_op) && binsof(cp_ovf) intersect {1};
    }
    
    cx_op_zero: cross cp_all_ops, cp_zero_flag;
    
  endgroup
  
  
  function new();
    cg_alu = new();
  endfunction
  
  function void sample(transaction t1);
    this.t1 = t1;
    cg_alu.sample();
  endfunction
    
    
  function void report();
    $display("==================================================");
    $display("ALU FUNCTIONAL COVERAGE : %0.2f%%", $get_coverage());
    $display("  - All 8 Opcodes       : %0.2f%%", cg_alu.cp_all_ops.get_coverage());
    $display("  - Operand A Corners   : %0.2f%%", cg_alu.cp_A.get_coverage());
    $display("  - Operand B Corners   : %0.2f%%", cg_alu.cp_B.get_coverage());
    $display("  - Opcode x Carry      : %0.2f%%", cg_alu.cx_op_carry.get_coverage());
    $display("  - Opcode x Overflow   : %0.2f%%", cg_alu.cx_op_ovf.get_coverage());
    $display("  - Opcode x Zero Flag  : %0.2f%%", cg_alu.cx_op_zero.get_coverage());
    $display("==================================================");
  endfunction
  
endclass
