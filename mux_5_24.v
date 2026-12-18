`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    18:29:54 01/22/2014 
// Design Name: 
// Module Name:    mux_5_24 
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
module mux_5_24(in1,in2,in3,in4,in5,sel,out);

input [23:0] in1,in2,in3,in4,in5;
output reg [23:0] out;
input [2:0] sel;


always@(*)
begin
case(sel)
3'd0: out<= in1;
3'd1: out<= in2;
3'd2: out<= in3;
3'd3: out<= in4;
3'd4: out<= in5;
default: out<=24'd0;
endcase
end


endmodule
