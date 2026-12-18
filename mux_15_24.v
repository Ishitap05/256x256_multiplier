`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    00:23:38 01/23/2014 
// Design Name: 
// Module Name:    mux_15_24 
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
module mux_15_24(in1,in2,in3,in4,in5,in6,in7,in8,in9,in10,in11,in12,in13,in14,in15,sel,out);

input [23:0] in1,in2,in3,in4,in5,in6,in7,in8,in9,in10,in11,in12,in13,in14,in15;
output reg [23:0] out;
input [3:0] sel;


always@(*)
begin
case(sel)
4'd0: out<= in1;
4'd1: out<= in2;
4'd2: out<= in3;
4'd3: out<= in4;
4'd4: out<= in5;
4'd5: out<= in6;
4'd6: out<= in7;
4'd7: out<= in8;
4'd8: out<= in9;
4'd9: out<=in10;
4'd10:out<=in11;
4'd11:out<=in12;
4'd12:out<=in13;
4'd13:out<=in14;
4'd14:out<=in15;
default: out<=24'd0;
endcase
end


endmodule
