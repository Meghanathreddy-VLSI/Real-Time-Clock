`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.02.2026 07:11:10
// Design Name: 
// Module Name: RTC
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


module RTC(input clk,rst, output reg[3:0] secm,secl,minm,minl,hrm,hrl);


always@(posedge clk) begin
  if(rst) begin
   secm<=0;
   secl<=0;
   minm<=0;
   minl<=0;
   hrm<=0;
   hrl<=0;
   
  end 
  else  begin
  if(secl<9) 
    secl<=secl+1;
    else begin
    secl<=0;
    if(secm<5)
    secm<=secm+1;
    else begin
    secm<=0;
    if(minl<9)
    minl<=minl+1;
    else begin
    minl<=0;
    if(minm<5)
    minm<=minm+1;
    else begin
    minm<=0;
    if(hrl<9)
    hrl<=hrl+1;
    else begin
    hrl<=0;
    if(hrm<2)
    hrm<=hrm+1;
    else begin
    hrm<=0;
    end
    end
    end
    end
    end
    end
    end
    if ((hrm==2&&hrl==3)&&(minm==5&&minl==9)&&(secm==5&&secl==9)) begin
    hrm<=0;hrl<=0;minm<=0;minl<=0;secm<=0;secl<=0;
    end
 
    end
    endmodule

