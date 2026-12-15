class dff_coverage extends uvm_subscriber #(dff_seq_item);
  
  `uvm_component_utils(dff_coverage);
  
  covergroup dff_cg with function sample(
  	bit rst_n,
    bit d,
    logic q    
  );
    
    option.per_instance=1;
    
    cp_reset: coverpoint rst_n {
      
      bins reset_asserted = {0};
      bins reset_inactive = {1};
    }
    
    cp_d: coverpoint d {
      
      bins  data_zero = {0};
      bins  data_ont = {1};
    }
    
    cp_q: coverpoint q {
      
      bins  output_zero = {0};
      bins  output_one = {1};
      
      bins output_rise = (0 => 1);
      bins output_fall = (1 => 0);
    }
    
  endgroup
  
  function new(string name = "dff_coverage",uvm_component parent = null);
    super.new(name,parent);
    
    dff_cg = new();
  endfunction
  
  function void write(dff_seq_item t);
    
    dff_cg.sample(t.rst_n,t.d,t.q);
  endfunction
  
endclass