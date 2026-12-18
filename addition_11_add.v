`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    21:02:20 01/23/2014 
// Design Name: 
// Module Name:    addition_11_add 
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
module addition_11_add(in1,in2,out);

input [23:0] in1;
input [27:0] in2;
output [27:0] out;

assign out=in1+in2;


endmodule
