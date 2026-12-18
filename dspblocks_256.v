`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    19:04:50 01/23/2014 
// Design Name: 
// Module Name:    dspblocks_256 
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
module dspblocks_256(a,b,clk,rst,dspsel,m0,m1,m2,m3,m4,m5,m6,m7,m8,m9,m10);

input [263:0] a;
input [16:0] b;
input dspsel,rst,clk;
output [47:0] m0,m1,m2,m3,m4,m5,m6,m7,m8,m9,m10;

dspmul_new dsp1(.clk(clk),.sclr(rst),.sel(dspsel),.a({1'b0,a[23:0]}),.b({1'b0,b}),.p(m0));
dspmul_new dsp2(.clk(clk),.sclr(rst),.sel(dspsel),.a({1'b0,a[47:24]}),.b({1'b0,b}),.p(m1));
dspmul_new dsp3(.clk(clk),.sclr(rst),.sel(dspsel),.a({1'b0,a[71:48]}),.b({1'b0,b}),.p(m2));
dspmul_new dsp4(.clk(clk),.sclr(rst),.sel(dspsel),.a({1'b0,a[95:72]}),.b({1'b0,b}),.p(m3));
dspmul_new dsp5(.clk(clk),.sclr(rst),.sel(dspsel),.a({1'b0,a[119:96]}),.b({1'b0,b}),.p(m4));
dspmul_new dsp6(.clk(clk),.sclr(rst),.sel(dspsel),.a({1'b0,a[143:120]}),.b({1'b0,b}),.p(m5));
dspmul_new dsp7(.clk(clk),.sclr(rst),.sel(dspsel),.a({1'b0,a[167:144]}),.b({1'b0,b}),.p(m6));
dspmul_new dsp8(.clk(clk),.sclr(rst),.sel(dspsel),.a({1'b0,a[191:168]}),.b({1'b0,b}),.p(m7));
dspmul_new dsp9(.clk(clk),.sclr(rst),.sel(dspsel),.a({1'b0,a[215:192]}),.b({1'b0,b}),.p(m8));
dspmul_new dsp10(.clk(clk),.sclr(rst),.sel(dspsel),.a({1'b0,a[239:216]}),.b({1'b0,b}),.p(m9));
dspmul_new dsp11(.clk(clk),.sclr(rst),.sel(dspsel),.a({1'b0,a[263:240]}),.b({1'b0,b}),.p(m10));


endmodule
