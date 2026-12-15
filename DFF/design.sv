interface dff_if(input logic clk);
  logic d;
  logic rst_n;
  logic q;
  
  modport DUT(
    input clk,rst_n,d,
    output q
  );
  
  modport TB(
    input clk,q,
    output rst_n,d
  );
  
endinterface

module dff(dff_if.DUT dif);
  
  always_ff @(posedge dif.clk or negedge dif.rst_n)begin
    
    if(!dif.rst_n)
      dif.q <= 1'b0;
    else
      dif.q <= dif.d;
  end
endmodule