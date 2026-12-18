`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    21:20:31 01/23/2014 
// Design Name: 
// Module Name:    adderout_reg_36 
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
module adderout_reg_36(a,out,clk,rst);

input [35:0] a;
output reg [35:0] out;
input clk,rst;

always@(posedge clk)
begin
if(rst)
out<=0;
else
out<=a;
end


endmodule
