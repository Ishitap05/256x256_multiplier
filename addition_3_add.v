`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:23:10 07/10/2013 
// Design Name: 
// Module Name:    addition_3_add 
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
module addition_3_add(in1,in2,out);

input [23:0] in1;
input [25:0] in2;
output [25:0] out;

assign out=in1+in2;


endmodule
