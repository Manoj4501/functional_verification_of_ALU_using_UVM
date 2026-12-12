class monitor extends uvm_monitor;
  `uvm_component_utils(monitor)
  
  transaction t1;
  virtual alu_intf.alu_monitor vif;
  my_config cfg;
  uvm_analysis_port #(transaction) ap;
  
  
  function new(string name = "monitor", uvm_component parent);
    super.new(name, parent);
    ap = new("ap", this);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    
    if(!uvm_config_db#(my_config)::get(this, "", "my_config", cfg))
      `uvm_fatal("mon", "unable to get configuration")
  endfunction
      
  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    vif = cfg.vif_mon;
  endfunction
  
  task run_phase(uvm_phase phase);
    super.run_phase(phase);
    #1;
    forever begin
      t1 = transaction::type_id::create("t1", this);
      t1.A = vif.A;
      t1.B = vif.B;
      t1.opcode = vif.opcode;
      t1.res = vif.res;
      t1.carry = vif.carry;
      t1.zero_flag = vif.zero_flag;
      t1.ovf = vif.ovf;
      t1.neg = vif.neg;
      
      if(^t1.opcode !== 1'bx)
        ap.write(t1);
      
      #5;
    end
  endtask
  
endclass
