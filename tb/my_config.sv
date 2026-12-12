class my_config extends uvm_object;
  `uvm_object_utils(my_config)
  
  uvm_active_passive_enum is_active;
  virtual alu_intf.alu_driver vif_drv;
  virtual alu_intf.alu_monitor vif_mon;
  
  function new(string name = "my_config");
    super.new(name);
  endfunction
  
  
endclass
