`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.02.2026 07:24:32
// Design Name: 
// Module Name: tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module tb;

reg clk, rst;
wire [3:0]  secm,secl,minm,minl,hrm,hrl;

RTC dut (clk,rst, secm,secl,minm,minl,hrm,hrl);
initial begin
    clk = 0;
    forever #1 clk = ~clk;
  end
initial begin
    rst = 1;
    #2 rst = 0;
 $monitor($time,("time=%0d%0d:%0d%0d:%0d%0d"), hrm,hrl,minm,minl,secm,secl);
 #1000000 $finish;
  end

endmodule
