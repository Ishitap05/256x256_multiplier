`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    18:59:28 01/23/2014 
// Design Name: 
// Module Name:    mulin_reg_256 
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
module mulin_reg_256(a,clk,rst,mul_17_out);

input [255:0] a;
input clk,rst;
output [16:0] mul_17_out;

reg [255:0] a_r;

always@(posedge clk)
begin
if(rst)
a_r<=a;
else
a_r<={17'd0,a_r[255:17]};
end


assign mul_17_out = a_r[16:0];



endmodule
