package dff_pkg;
  import uvm_pkg::*;
`include "uvm_macros.svh";
	
class dff_seq_item extends uvm_sequence_item;
  
  rand bit rst_n;
  rand bit d;
  logic q;
  
  `uvm_object_utils_begin(dff_seq_item)
  `uvm_field_int(rst_n,UVM_ALL_ON);
  `uvm_field_int(d,UVM_ALL_ON);
  `uvm_field_int(q,UVM_ALL_ON);
  `uvm_object_utils_end;
  
  function new(string name = "dff_seq_item");
    super.new(name);
  endfunction
  
endclass

class dff_sequencer extends uvm_sequencer #(dff_seq_item);
  
  `uvm_component_utils(dff_sequencer);
  
  function new(string name = "dff_sequencer",uvm_component parent = null);
    super.new(name,parent);
  endfunction
endclass

class dff_sequence extends uvm_sequence#(dff_seq_item);
  
  `uvm_object_utils(dff_sequence);
  
  dff_seq_item req;
  
  function new(string name = "dff_sequence");
    super.new();
  endfunction
  
  task body();
    
    req = dff_seq_item::type_id::create("req");
    
    start_item(req);
    req.rst_n = 0;
    req.d = 0;
    finish_item(req);
    
    start_item(req);
    req.rst_n = 1;
    req.d = 0;
    finish_item(req);
    
    start_item(req);
    req.rst_n = 1;
    req.d = 1;
    finish_item(req);
    
    start_item(req);
    req.rst_n = 0;
    req.d = 0;
    finish_item(req);
    
    start_item(req);
    req.rst_n = 0;
    req.d = 1;
    finish_item(req);
  endtask
  
endclass

class dff_driver extends uvm_driver#(dff_seq_item);
  
  `uvm_component_utils(dff_driver);
  
  virtual dff_if vif;
  
  function new(string name="dff_driver",uvm_component parent = null);
    super.new(name,parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    
    if(!uvm_config_db#(virtual dff_if)::get(this,"","vif",vif))
      `uvm_fatal("DRV","Virtual interface not found!");
    
  endfunction
  
  task run_phase(uvm_phase phase);
    
    dff_seq_item req;

    forever begin
      seq_item_port.get_next_item(req);

      @(negedge vif.clk);

      vif.d = req.d;
      vif.rst_n = req.rst_n;

      seq_item_port.item_done();
    end
    
  endtask;

endclass

class dff_monitor extends uvm_monitor;

  `uvm_component_utils(dff_monitor);
  
  virtual dff_if vif;
  
  uvm_analysis_port #(dff_seq_item) ap;
  
  function new(string name = "dff_monitor",uvm_component parent = null);
    super.new(name,parent);
    
    ap = new("ap",this);
    
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
  	
    if(!uvm_config_db#(virtual dff_if)::get(this,"","vif",vif))
      `uvm_fatal("MON","Virtual interface not found!");
  endfunction
  
  task run_phase(uvm_phase phase);
    
    dff_seq_item tr;
    
    forever begin
      
      tr = dff_seq_item::type_id::create("tr");
      
      @(posedge vif.clk or negedge vif.rst_n);
      
      #1;
      tr.rst_n = vif.rst_n;
      tr.d = vif.d;
      tr.q = vif.q;
      
      ap.write(tr);
    end
    
  endtask
    
endclass

class dff_agent extends uvm_agent;
  
  `uvm_component_utils(dff_agent);
  
  dff_sequencer sequencer;
  dff_driver driver;
  dff_monitor monitor;
  
  function new(string name ="dff_agent",uvm_component parent = null);
    super.new(name,parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    
    if(!uvm_config_db#(uvm_active_passive_enum)::get(this,"","is_active",is_active))
      is_active = UVM_ACTIVE;
    
    monitor = dff_monitor::type_id::create("monitor",this);
    
    if(is_active == UVM_ACTIVE)begin
      
      sequencer = dff_sequencer::type_id::create("sequnecer",this);
      
      
      driver = dff_driver::type_id::create("driver",this);
      
    end
    
  endfunction
  
  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    
    if(is_active == UVM_ACTIVE)
      driver.seq_item_port.connect(sequencer.seq_item_export);
    
  endfunction
  
endclass

`include "scoreboard.sv";
`include "dff_coverage.sv";
`include "dff_env.sv";
`include "dff_test.sv";
endpackage
