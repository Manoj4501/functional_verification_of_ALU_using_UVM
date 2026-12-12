class agent extends uvm_agent;
  `uvm_component_utils(agent)
  driver drv;
  monitor mon;
  sequencer seq;
  my_config cfg;
  
  
  function new(string name = "agent", uvm_component parent = null);
    super.new(name, parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    
    if(!uvm_config_db #(my_config)::get(this, "", "my_config", cfg))
      `uvm_fatal("agent", "unable to get configuration")
      
      mon = monitor::type_id::create("mon", this);
    
    if(cfg.is_active == UVM_ACTIVE) begin
      drv = driver::type_id::create("drv", this);
      seq = sequencer::type_id::create("seq", this);
    end
  endfunction
  
  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    if(cfg.is_active == UVM_ACTIVE)
      drv.seq_item_port.connect(seq.seq_item_export);
    
  endfunction
endclass
