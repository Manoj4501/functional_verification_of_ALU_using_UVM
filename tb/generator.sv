class generator extends uvm_sequence #(transaction);
  `uvm_object_utils(generator)
  
  transaction t1;
  
  function new(string name = "generator");
    super.new(name);
  endfunction
  
  virtual task body();
    req = transaction::type_id::create("req");
    
    repeat(20) begin
      start_item(req);
      if(!req.randomize())
        `uvm_fatal("generator", "randomization failed")
        finish_item(req);
    end  
  endtask
  
endclass
