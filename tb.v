`timescale 1ns/1ns
module tb;
  reg clk=0, reset=1;
  wire [3:0] q;
  integer i;
  counter dut(clk,reset,q);
  always #5 clk = ~clk;
  initial begin
    $dumpfile("trace.vcd"); $dumpvars(0,tb);
    for (i=0;i<=19;i=i+1) begin
      reset=(i==0 || i==19);
      @(posedge clk); #1;
      $display("%0d %b %b",i,reset,q);
      if (q !== (reset ? 4'd0 : i[3:0])) $fatal(1,"Mismatch");
      @(negedge clk);
    end
    $display("PASS: reset, count and wrap");
    $finish;
  end
endmodule
