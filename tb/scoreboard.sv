class scoreboard extends uvm_scoreboard;
  `uvm_component_utils(scoreboard)
  
  coverage cov;
  uvm_analysis_imp #(transaction, scoreboard) ai;
  
  bit [3:0] exp_res;
  bit exp_zero_flag;
  bit exp_carry;
  bit exp_ovf;
  bit exp_neg;
  
  bit[4:0] temp;
  
  int pass_cnt = 0;
  int fail_cnt = 0;
  
  typedef enum bit [2:0] {ADD = 3'b000, SUB, AND, OR, XOR, NOT, LEFT_SHIFT, RIGHT_SHIFT} op_name_t;
  op_name_t op_name;
  
  function new(string name = "scoreboard", uvm_component parent);
    super.new(name, parent);
    ai = new("ai", this);
    cov = new();
  endfunction
  
  function void write(transaction t1);
    cov.sample(t1);
      
    op_name = op_name_t'(t1.opcode);
    exp_carry = 1'b0;
    exp_ovf = 1'b0;
      
    case(op_name)
      3'b000: begin
        temp = {1'b0, t1.A} + {1'b0, t1.B};
        exp_res = temp[3:0];
        exp_carry = temp[4];
        exp_ovf = (~t1.A[3] ^ t1.B[3]) & (t1.res[3] ^ t1.A[3]);
      end
       
      3'b001: begin
        exp_res = t1.A - t1.B;
        exp_ovf = (t1.A[3] ^ t1.B[3]) & (t1.res[3] ^ t1.A[3]);
      end
        
      3'b010: exp_res = t1.A & t1.B;
      3'b011: exp_res = t1.A | t1.B;
      3'b100: exp_res = t1.A ^ t1.B;
      3'b101: exp_res = ~t1.A;
      3'b110: exp_res = t1.A << 1'b1;
      3'b111: exp_res = t1.A >> 1'b1;
    endcase
      
    exp_zero_flag = (exp_res == '0);
    exp_neg = exp_res[3];
      
    if(t1.res == exp_res &&
      t1.carry == exp_carry &&
      t1.ovf == exp_ovf &&
      t1.neg == exp_neg && 
      t1.zero_flag == exp_zero_flag) begin
        
      pass_cnt++;
      `uvm_info("scoreboard",$sformatf("[PASS #%0d] t=%0t | op=%s (%0d) | A=%0d (%b) B=%0d (%b) -> res=%0d (%b) | Z=%b C=%b V=%b N=%b", pass_cnt, $time, op_name.name(), op_name, t1.A, t1.A, t1.B, t1.B, t1.res, t1.res, t1.zero_flag, t1.carry, t1.ovf, t1.neg), UVM_LOW);
    end
    else begin
      fail_cnt++;
      `uvm_error("scoreboard",$sformatf("SB MISMATCH [op=%0d A=%b B=%b] | EXP: res=%b Z=%b C=%b V=%b N=%b | GOT: res=%b Z=%b C=%b V=%b N=%b", t1.opcode, t1.A, t1.B, exp_res, exp_zero_flag, exp_carry, exp_ovf, exp_neg, t1.res, t1.zero_flag, t1.carry, t1.ovf, t1.neg));
    end
    
    
  endfunction
  
  function void report_phase(uvm_phase phase);
    super.report_phase(phase);
    
    `uvm_info("scoreboard",$sformatf("ALU SCB RESULT: PASS=%0d FAIL=%0d -> %s", pass_cnt, fail_cnt, (fail_cnt == 0) ? "TEST PASSED" : "TEST FAILED"), UVM_LOW);
    
    cov.report();
  endfunction
  
endclass
