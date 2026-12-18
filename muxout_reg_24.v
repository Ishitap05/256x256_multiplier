`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    08:33:13 01/23/2014 
// Design Name: 
// Module Name:    muxout_reg_24 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module muxout_reg_24(a,out,clk,rst);

input [23:0] a;
output reg [23:0] out;
input clk,rst;

always@(posedge clk)
begin
if(rst)
out<=0;
else
out<=a;
end


endmodule
