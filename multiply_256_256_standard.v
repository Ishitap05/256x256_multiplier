`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    18:51:26 01/23/2014 
// Design Name: 
// Module Name:    multiply_256_256_standard 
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
module multiply_256_256_standard(a,b,clk,rst,sout,cout,done);

input [255:0] a,b;
input clk,rst;
output [511:0] sout, cout;
output done;


wire [16:0] mul_in_17;
wire [47:0] m[0:10];
wire dspsel;
wire [23:0] start,start_in;

wire [23:0] add0,add1,add2,add3,add4,add5,add6,add7,add8,add9,
			  add10,add11,add12,add13,add14,add15,add16,add17,add18;
wire [31:0] big_add;

wire [1:0] sel3,sel22;
wire [2:0] sel4,sel5,sel19,sel20,sel21;
wire [3:0] sel6,sel7,sel8,sel9,sel10,sel11,sel14,sel15,sel16,sel17,sel18;
wire [4:0] sel12,sel13;

wire [23:0] add0_in,add1_in,add2_in,add3_in,add4_in,add5_in,add6_in,add7_in,add8_in,
				add9_in,add10_in,add11_in,add12_in,add13_in,add14_in,add15_in,add16_in,add17_in,add18_in;
wire [31:0] big_add_in;

wire [24:0] s0,out0,s19,out19;
wire [25:0] s1,out1,s2,out2,s17,out17,s18,out18;
wire [26:0] s3,s4,s5,s6,out3,out4,out5,out6,s13,s14,s15,s16,out13,out14,out15,out16;
wire [27:0] s7,s8,s9,out7,out8,out9,s11,out11,s12,out12;
wire [35:0] s10,out10;		

//control unit
control_unit_256mul con(clk,rst,sel1,sel2,sel3,sel4,sel5,sel6,sel7,sel8,sel9,
						sel10,sel11,sel12,sel13,sel14,sel15,sel16,sel17,sel18,sel19,sel20,sel21,sel22,dspsel,done);

//multiplier input register

mulin_reg_256 reg1(b,clk,rst,mul_in_17);

//dsp blocks instantiation

dspblocks_256 dsps({8'd0,a},mul_in_17,clk,rst,dspsel,m[0],m[1],m[2],m[3],m[4],m[5],m[6],m[7],m[8],m[9],m[10]);

//muxblock instantiations

assign start[16:0]=(sel1==1)?m[0][16:0]:  start_in[16:0];
assign start[23:17]=(sel2==1)?m[0][6:0]: start_in[23:17];

muxblock_256 muxes(m[0],m[1],m[2],m[3],m[4],m[5],m[6],m[7],m[8],m[9],m[10],
						add0,add1,add2,add3,add4,add5,add6,add7,add8,add9,add10,add11,
						add12,add13,add14,add15,add16,add17,add18,
						sel3,sel4,sel5,sel6,sel7,sel8,sel9,sel10,sel11,sel12,sel13,sel14,
						sel15,sel16,sel17,sel18,sel19,sel20,sel21,sel22,big_add);

//mux output register blocks

muxout_reg_24 regmuxinit(start,start_in,clk,rst);

muxout_reg_24 regmux0(add0,add0_in,clk,rst);
muxout_reg_24 regmux1(add1,add1_in,clk,rst);
muxout_reg_24 regmux2(add2,add2_in,clk,rst);
muxout_reg_24 regmux3(add3,add3_in,clk,rst);
muxout_reg_24 regmux4(add4,add4_in,clk,rst);
muxout_reg_24 regmux5(add5,add5_in,clk,rst);
muxout_reg_24 regmux6(add6,add6_in,clk,rst);
muxout_reg_24 regmux7(add7,add7_in,clk,rst);
muxout_reg_24 regmux8(add8,add8_in,clk,rst);
muxout_reg_24 regmux9(add9,add9_in,clk,rst);
muxout_reg_24 regmux10(add10,add10_in,clk,rst);
muxout_reg_24 regmux11(add11,add11_in,clk,rst);
muxout_reg_24 regmux12(add12,add12_in,clk,rst);
muxout_reg_24 regmux13(add13,add13_in,clk,rst);
muxout_reg_24 regmux14(add14,add14_in,clk,rst);
muxout_reg_24 regmux15(add15,add15_in,clk,rst);
muxout_reg_24 regmux16(add16,add16_in,clk,rst);
muxout_reg_24 regmux17(add17,add17_in,clk,rst);
muxout_reg_24 regmux18(add18,add18_in,clk,rst);

muxout_reg_32 regmux19(big_add,big_add_in,clk,rst);

//addition blocks//

addition_2_add addblock1(add0_in,s0,out0);
addition_3_add addblock2(add1_in,s1,out1);
addition_4_add addblock3(add2_in,s2,out2);
addition_5_add addblock4(add3_in,s3,out3);
addition_6_add addblock5(add4_in,s4,out4);
addition_7_add addblock6(add5_in,s5,out5);
addition_8_add addblock7(add6_in,s6,out6);
addition_9_add addblock8(add7_in,s7,out7);
addition_10_add addblock9(add8_in,s8,out8);
addition_11_add addblock10(add9_in,s9,out9);

addition_11_add_32 addblock11(big_add_in,s10,out10);

addition_10_add addblock12(add10_in,s11,out11);
addition_9_add addblock13(add11_in,s12,out12);
addition_8_add addblock14(add12_in,s13,out13);
addition_7_add addblock15(add13_in,s14,out14);
addition_6_add addblock16(add14_in,s15,out15);
addition_5_add addblock17(add15_in,s16,out16);
addition_4_add addblock18(add16_in,s17,out17);
addition_3_add addblock19(add17_in,s18,out18);
addition_2_add addblock20(add18_in,s19,out19);

//final_register_blocks

adderout_reg_25 addreg1(out0,s0,clk,rst);

adderout_reg_26 addreg2(out1,s1,clk,rst);
adderout_reg_26 addreg3(out2,s2,clk,rst);

adderout_reg_27 addreg4(out3,s3,clk,rst);
adderout_reg_27 addreg5(out4,s4,clk,rst);
adderout_reg_27 addreg6(out5,s5,clk,rst);
adderout_reg_27 addreg7(out6,s6,clk,rst);

adderout_reg_28 addreg8(out7,s7,clk,rst);
adderout_reg_28 addreg9(out8,s8,clk,rst);
adderout_reg_28 addreg10(out9,s9,clk,rst);

adderout_reg_36 addreg11(out10,s10,clk,rst);

adderout_reg_28 addreg12(out11,s11,clk,rst);
adderout_reg_28 addreg13(out12,s12,clk,rst);

adderout_reg_27 addreg14(out13,s13,clk,rst);
adderout_reg_27 addreg15(out14,s14,clk,rst);
adderout_reg_27 addreg16(out15,s15,clk,rst);
adderout_reg_27 addreg17(out16,s16,clk,rst);

adderout_reg_26 addreg18(out17,s17,clk,rst);
adderout_reg_26 addreg19(out18,s18,clk,rst);

adderout_reg_25 addreg20(out19,s19,clk,rst);

//final assignment

assign sout[23:0]=start;
assign sout[47:24]=out0[23:0];
assign sout[71:48]=out1[23:0];
assign sout[95:72]=out2[23:0];
assign sout[119:96]=out3[23:0];
assign sout[143:120]=out4[23:0];
assign sout[167:144]=out5[23:0];
assign sout[191:168]=out6[23:0];
assign sout[215:192]=out7[23:0];
assign sout[239:216]=out8[23:0];
assign sout[263:240]=out9[23:0];
assign sout[295:264]=out10[31:0];
assign sout[319:296]=out11[23:0];
assign sout[343:320]=out12[23:0];
assign sout[367:344]=out13[23:0];
assign sout[391:368]=out14[23:0];
assign sout[415:392]=out15[23:0];
assign sout[439:416]=out16[23:0];
assign sout[463:440]=out17[23:0];
assign sout[487:464]=out18[23:0];
assign sout[511:488]=out19[23:0];

assign cout[47:0]=48'd0;
assign cout[48]=out0[24];
assign cout[71:49]=23'd0;
assign cout[73:72]=out1[25:24];
assign cout[95:74]=22'd0;
assign cout[97:96]=out2[25:24];
assign cout[119:98]=22'd0;
assign cout[122:120]=out3[26:24];
assign cout[143:123]=21'd0;
assign cout[146:144]=out4[26:24];
assign cout[167:147]=21'd0;
assign cout[170:168]=out5[26:24];
assign cout[191:171]=21'd0;
assign cout[194:192]=out6[26:24];
assign cout[215:195]=21'd0;
assign cout[219:216]=out7[27:24];
assign cout[239:220]=20'd0;
assign cout[243:240]=out8[27:24];
assign cout[263:244]=20'd0;
assign cout[267:264]=out9[27:24];
assign cout[295:268]=28'd0;
assign cout[299:296]=out10[35:32];
assign cout[319:300]=20'd0;
assign cout[323:320]=out11[27:24];
assign cout[343:324]=20'd0;
assign cout[347:344]=out12[27:24];
assign cout[367:348]=20'd0;
assign cout[370:368]=out13[26:24];
assign cout[391:371]=21'd0;
assign cout[394:392]=out14[26:24];
assign cout[415:395]=21'd0;
assign cout[418:416]=out15[26:24];
assign cout[439:419]=21'd0;
assign cout[442:440]=out16[26:24];
assign cout[463:443]=21'd0;
assign cout[465:464]=out17[25:24];
assign cout[487:466]=22'd0;
assign cout[489:488]=out18[25:24];
assign cout[511:490]=22'd0;

endmodule
