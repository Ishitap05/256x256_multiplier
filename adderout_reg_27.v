`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:31:19 01/23/2014 
// Design Name: 
// Module Name:    adderout_reg_27 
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
module adderout_reg_27(a,out,clk,rst);

input [26:0] a;
output reg [26:0] out;
input clk,rst;

always@(posedge clk)
begin
if(rst)
out<=0;
else
out<=a;
end

endmodule
