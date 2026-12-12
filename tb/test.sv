class test extends uvm_test;
  `uvm_component_utils(test);
  
  environment e;
  generator gen;
  my_config cfg;
  
  function new(string name = "test", uvm_component parent = null);
    super.new(name, parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    virtual alu_intf intf_tmp;
    super.build_phase(phase);
    cfg = my_config::type_id::create("cfg");
    gen = generator::type_id::create("gen");
    
    if(!uvm_config_db#(virtual alu_intf)::get(this, "", "intf", intf_tmp))
      `uvm_fatal("test", "unable to get configuration")
      
    cfg.vif_drv = intf_tmp;
    cfg.vif_mon = intf_tmp;
    
    cfg.is_active = UVM_ACTIVE;
    
    uvm_config_db#(my_config)::set(null, "*", "my_config", cfg);
    e = environment::type_id::create("e", this);
  endfunction
  
  function void end_of_elaboration_phase(uvm_phase phase);
    uvm_top.print_topology();
  endfunction
  
  virtual task run_phase(uvm_phase phase);
    super.run_phase(phase);
    
    phase.raise_objection(this);
    gen.start(e.ag.seq);
    
    #5;
    
    phase.drop_objection(this);
  endtask
  
endclass
