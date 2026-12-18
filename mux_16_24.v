`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    00:29:55 01/23/2014 
// Design Name: 
// Module Name:    mux_16_24 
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
module mux_16_24(in1,in2,in3,in4,in5,in6,in7,in8,in9,in10,in11,in12,in13,in14,in15,in16,sel,out);

input [23:0] in1,in2,in3,in4,in5,in6,in7,in8,in9,in10,in11,in12,in13,in14,in15,in16;
output reg [23:0] out;
input [4:0] sel;


always@(*)
begin
case(sel)
5'd0: out<= in1;
5'd1: out<= in2;
5'd2: out<= in3;
5'd3: out<= in4;
5'd4: out<= in5;
5'd5: out<= in6;
5'd6: out<= in7;
5'd7: out<= in8;
5'd8: out<= in9;
5'd9: out<=in10;
5'd10:out<=in11;
5'd11:out<=in12;
5'd12:out<=in13;
5'd13:out<=in14;
5'd14:out<=in15;
5'd15:out<=in16;
default: out<=24'd0;
endcase
end



endmodule
