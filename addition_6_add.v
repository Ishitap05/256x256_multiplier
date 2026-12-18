`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    08:20:44 07/21/2013 
// Design Name: 
// Module Name:    addition_6_add 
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
module addition_6_add(in1,in2,out);

input [23:0] in1;
input [26:0] in2;
output [26:0] out;
assign out=in1+in2;



endmodule
