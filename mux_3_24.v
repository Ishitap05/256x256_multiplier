`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    18:25:09 01/22/2014 
// Design Name: 
// Module Name:    mux_3_24 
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
module mux_3_24(in1,in2,in3,sel,out);

input [23:0] in1,in2,in3;
output reg [23:0] out;
input [1:0] sel;


always@(*)
begin
case(sel)
2'd0: out<= in1;
2'd1: out<= in2;
2'd2: out<= in3;
2'd3: out<= 24'd0;
endcase
end



endmodule
