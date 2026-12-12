class driver extends uvm_driver #(transaction);
  `uvm_component_utils(driver)
  
  virtual alu_intf.alu_driver vif;
  my_config cfg;
  
  function new(string name = "driver", uvm_component parent);
    super.new(name, parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    
    if(!uvm_config_db#(my_config)::get(this, "", "my_config", cfg))
      `uvm_error("drv", "unable to get configuration")
  endfunction
  
  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    vif = cfg.vif_drv;
  endfunction
  
  task run_phase(uvm_phase phase);
    super.run_phase(phase);
    
    forever begin
      seq_item_port.get_next_item(req);
      vif.A = req.A;
      vif.B = req.B;
      vif.opcode = req.opcode;
      #5;
      seq_item_port.item_done();
      
    end
  endtask
      
  
endclass
