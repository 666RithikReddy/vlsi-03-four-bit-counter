`timescale 1ns/1ns
module counter(input clk, reset, output reg [3:0] q);
  always @(posedge clk)
    if (reset) q <= 4'd0;
    else q <= q + 4'd1;
endmodule
