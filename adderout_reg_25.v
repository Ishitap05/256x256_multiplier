`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:28:50 01/23/2014 
// Design Name: 
// Module Name:    adderout_reg_25 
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
module adderout_reg_25(a,out,clk,rst);

input [24:0] a;
output reg [24:0] out;
input clk,rst;

always@(posedge clk)
begin
if(rst)
out<=0;
else
out<=a;
end

endmodule
