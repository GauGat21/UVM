`include "dff_pkg.sv"

module tb_top;
  import uvm_pkg::*;
  import dff_pkg::*;
  
  
  logic clk;
  
  dff_if dif(clk);
  
  dff dut(.dif(dif));
  
  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end
  
  initial begin
    
    uvm_config_db#(virtual dff_if)::set(null,"*","vif",dif);
    
    run_test("dff_test");
    
  end

endmodule