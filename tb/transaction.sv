class transaction extends uvm_sequence_item;
  `uvm_object_utils(transaction)
  rand bit[3:0] A;
  rand bit[3:0] B;
  rand bit[2:0] opcode;
  
  bit[3:0] res;
  bit carry;
  bit zero_flag;
  bit ovf;
  bit neg;
  
  constraint c1{opcode dist {[0:7] := 1};}
  
  function new(string name = "transaction");
    super.new(name);
  endfunction
  
endclass
