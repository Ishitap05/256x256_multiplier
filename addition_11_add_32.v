`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    21:05:00 01/23/2014 
// Design Name: 
// Module Name:    addition_11_add_32 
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
module addition_11_add_32(in1,in2,out);

input [31:0] in1;
input [35:0] in2;
output [35:0] out;

assign out=in1+in2;


endmodule
