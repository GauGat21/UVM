class dff_env extends uvm_env;
  
  `uvm_component_utils(dff_env);
  
  dff_agent agent;
  dff_scoreboard scoreboard;
  dff_coverage coverage;
  
  function new(string name = "dff_env",uvm_component parent = null);
    super.new(name,parent);
    
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    
    agent = dff_agent::type_id::create("agent",this);
    
    scoreboard = dff_scoreboard::type_id::create("scoreboard",this);
    
    coverage = dff_coverage::type_id::create("coverage",this);
  endfunction
  
  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    
    agent.monitor.ap.connect(scoreboard.analysis_export);
    agent.monitor.ap.connect(coverage.analysis_export);
    
  endfunction
  
endclass