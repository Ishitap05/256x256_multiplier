`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    01:10:54 01/24/2014 
// Design Name: 
// Module Name:    control_unit_256mul 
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
module control_unit_256mul(clk,rst,s1,s2,s3,s4,s5,s6,s7,s8,s9,
						s10,s11,s12,s13,s14,s15,s16,s17,s18,s19,s20,s21,s22,dspsel,done);
						
input clk,rst;
output reg s1,s2;
output reg [1:0] s3,s22;
output reg [2:0] s4,s5,s19,s20,s21;
output reg [3:0] s6,s7,s8,s9,s10,s11,s14,s15,s16,s17,s18;
output reg [4:0] s12,s13;
output reg dspsel;
output done;

reg [4:0] pstate,nstate;

assign done=(pstate==5'h12)?1:0;

always@(posedge clk)
begin
if(rst)
pstate<=0;
else
pstate<=nstate;
end

always@(pstate)
begin
case(pstate)
5'd0:
begin
s1<=0;s2<=0;
s3<=2'd3;s4<=3'd5;s5<=3'd6;s6<=4'd8;s7<=4'd9;s8<=4'd10;s9<=4'd12;s10<=4'd13;s11<=4'd15;s12<=5'd16;
dspsel<=0;
s13<=5'd16;s14<=4'd14;s15<=4'd13;s16<=4'd11;s17<=4'd10;s18<=4'd9;s19<=3'd7;s20<=3'd6;s21<=3'd4;s22<=2'd3;
end
5'd1:
begin
s1<=1;s2<=0;
s3<=2'd2;s4<=3'd4;s5<=3'd5;s6<=4'd7;s7<=4'd8;s8<=4'd9;s9<=4'd11;s10<=4'd12;s11<=4'd14;s12<=5'd15;
dspsel<=0;
s13<=5'd16;s14<=4'd14;s15<=4'd13;s16<=4'd11;s17<=4'd10;s18<=4'd9;s19<=3'd7;s20<=3'd6;s21<=3'd4;s22<=2'd3;
end
5'd2:
begin
s1<=0;s2<=1;
s3<=2'd1;s4<=3'd3;s5<=3'd4;s6<=4'd6;s7<=4'd7;s8<=4'd8;s9<=4'd10;s10<=4'd11;s11<=4'd13;s12<=5'd14;
dspsel<=0;
s13<=5'd15;s14<=4'd14;s15<=4'd13;s16<=4'd11;s17<=4'd10;s18<=4'd9;s19<=3'd7;s20<=3'd6;s21<=3'd4;s22<=2'd3;
end
5'd3:
begin
s1<=0;s2<=0;
s3<=2'd0;s4<=3'd2;s5<=3'd3;s6<=4'd5;s7<=4'd6;s8<=4'd7;s9<=4'd9;s10<=4'd10;s11<=4'd12;s12<=5'd13;
dspsel<=0;
s13<=5'd14;s14<=4'd14;s15<=4'd13;s16<=4'd11;s17<=4'd10;s18<=4'd9;s19<=3'd7;s20<=3'd6;s21<=3'd4;s22<=2'd3;
end
5'd4:
begin
s1<=0;s2<=0;
s3<=2'd3;s4<=3'd1;s5<=3'd2;s6<=4'd4;s7<=4'd5;s8<=4'd6;s9<=4'd8;s10<=4'd9;s11<=4'd11;s12<=5'd12;
dspsel<=0;
s13<=5'd13;s14<=4'd13;s15<=4'd13;s16<=4'd11;s17<=4'd10;s18<=4'd9;s19<=3'd7;s20<=3'd6;s21<=3'd4;s22<=2'd3;
end
5'd5:
begin
s1<=0;s2<=0;
s3<=2'd3;s4<=3'd0;s5<=3'd1;s6<=4'd3;s7<=4'd4;s8<=4'd5;s9<=4'd7;s10<=4'd8;s11<=4'd10;s12<=5'd11;
dspsel<=0;
s13<=5'd12;s14<=4'd12;s15<=4'd12;s16<=4'd11;s17<=4'd10;s18<=4'd9;s19<=3'd7;s20<=3'd6;s21<=3'd4;s22<=2'd3;
end
5'd6:
begin
s1<=0;s2<=0;
s3<=2'd3;s4<=3'd5;s5<=3'd0;s6<=4'd2;s7<=4'd3;s8<=4'd4;s9<=4'd6;s10<=4'd7;s11<=4'd9;s12<=5'd10;
dspsel<=0;
s13<=5'd11;s14<=4'd11;s15<=4'd11;s16<=4'd11;s17<=4'd10;s18<=4'd9;s19<=3'd7;s20<=3'd6;s21<=3'd4;s22<=2'd3;
end
5'd7:
begin
s1<=0;s2<=0;
s3<=2'd3;s4<=3'd5;s5<=3'd6;s6<=4'd1;s7<=4'd2;s8<=4'd3;s9<=4'd5;s10<=4'd6;s11<=4'd8;s12<=5'd9;
dspsel<=0;
s13<=5'd10;s14<=4'd10;s15<=4'd10;s16<=4'd10;s17<=4'd10;s18<=4'd9;s19<=3'd7;s20<=3'd6;s21<=3'd4;s22<=2'd3;
end
5'd8:
begin
s1<=0;s2<=0;
s3<=2'd3;s4<=3'd5;s5<=3'd6;s6<=4'd0;s7<=4'd1;s8<=4'd2;s9<=4'd4;s10<=4'd5;s11<=4'd7;s12<=5'd8;
dspsel<=0;
s13<=5'd9;s14<=4'd9;s15<=4'd9;s16<=4'd9;s17<=4'd9;s18<=4'd9;s19<=3'd7;s20<=3'd6;s21<=3'd4;s22<=2'd3;
end
5'd9:
begin
s1<=0;s2<=0;
s3<=2'd3;s4<=3'd5;s5<=3'd6;s6<=4'd8;s7<=4'd0;s8<=4'd1;s9<=4'd3;s10<=4'd4;s11<=4'd6;s12<=5'd7;
dspsel<=0;
s13<=5'd8;s14<=4'd8;s15<=4'd8;s16<=4'd8;s17<=4'd8;s18<=4'd8;s19<=3'd7;s20<=3'd6;s21<=3'd4;s22<=2'd3;
end
5'd10:
begin
s1<=0;s2<=0;
s3<=2'd3;s4<=3'd5;s5<=3'd6;s6<=4'd8;s7<=4'd9;s8<=4'd0;s9<=4'd2;s10<=4'd3;s11<=4'd5;s12<=5'd6;
dspsel<=0;
s13<=5'd7;s14<=4'd7;s15<=4'd7;s16<=4'd7;s17<=4'd7;s18<=4'd7;s19<=3'd7;s20<=3'd6;s21<=3'd4;s22<=2'd3;
end
5'd11:
begin
s1<=0;s2<=0;
s3<=2'd3;s4<=3'd5;s5<=3'd6;s6<=4'd8;s7<=4'd9;s8<=4'd10;s9<=4'd1;s10<=4'd2;s11<=4'd4;s12<=5'd5;
dspsel<=0;
s13<=5'd6;s14<=4'd6;s15<=4'd6;s16<=4'd6;s17<=4'd6;s18<=4'd6;s19<=3'd6;s20<=3'd6;s21<=3'd4;s22<=2'd3;
end
5'd12:
begin
s1<=0;s2<=0;
s3<=2'd3;s4<=3'd5;s5<=3'd6;s6<=4'd8;s7<=4'd9;s8<=4'd10;s9<=4'd0;s10<=4'd1;s11<=4'd3;s12<=5'd4;
dspsel<=0;
s13<=5'd5;s14<=4'd5;s15<=4'd5;s16<=4'd5;s17<=4'd5;s18<=4'd5;s19<=3'd5;s20<=3'd5;s21<=3'd4;s22<=2'd3;
end
5'd13:
begin
s1<=0;s2<=0;
s3<=2'd3;s4<=3'd5;s5<=3'd6;s6<=4'd8;s7<=4'd9;s8<=4'd10;s9<=4'd12;s10<=4'd0;s11<=4'd2;s12<=5'd3;
dspsel<=0;
s13<=5'd4;s14<=4'd4;s15<=4'd4;s16<=4'd4;s17<=4'd4;s18<=4'd4;s19<=3'd4;s20<=3'd4;s21<=3'd4;s22<=2'd3;
end
5'd14:
begin
s1<=0;s2<=0;
s3<=2'd3;s4<=3'd5;s5<=3'd6;s6<=4'd8;s7<=4'd9;s8<=4'd10;s9<=4'd12;s10<=4'd13;s11<=4'd1;s12<=5'd2;
dspsel<=0;
s13<=5'd3;s14<=4'd3;s15<=4'd3;s16<=4'd3;s17<=4'd3;s18<=4'd3;s19<=3'd3;s20<=3'd3;s21<=3'd3;s22<=2'd3;
end
5'd15:
begin
s1<=0;s2<=0;
s3<=2'd3;s4<=3'd5;s5<=3'd6;s6<=4'd8;s7<=4'd9;s8<=4'd10;s9<=4'd12;s10<=4'd13;s11<=4'd0;s12<=5'd1;
dspsel<=0;
s13<=5'd2;s14<=4'd2;s15<=4'd2;s16<=4'd2;s17<=4'd2;s18<=4'd2;s19<=3'd2;s20<=3'd2;s21<=3'd2;s22<=2'd2;
end
5'd16:
begin
s1<=0;s2<=0;
s3<=2'd3;s4<=3'd5;s5<=3'd6;s6<=4'd8;s7<=4'd9;s8<=4'd10;s9<=4'd12;s10<=4'd13;s11<=4'd15;s12<=5'd0;
dspsel<=1;
s13<=5'd1;s14<=4'd1;s15<=4'd1;s16<=4'd1;s17<=4'd1;s18<=4'd1;s19<=3'd1;s20<=3'd1;s21<=3'd1;s22<=2'd1;
end
5'd17:
begin
s1<=0;s2<=0;
s3<=2'd3;s4<=3'd5;s5<=3'd6;s6<=4'd8;s7<=4'd9;s8<=4'd10;s9<=4'd12;s10<=4'd13;s11<=4'd15;s12<=5'd16;
dspsel<=1;
s13<=5'd0;s14<=4'd0;s15<=4'd0;s16<=4'd0;s17<=4'd0;s18<=4'd0;s19<=3'd0;s20<=3'd0;s21<=3'd0;s22<=2'd0;
end
default:
begin
s1<=0;s2<=0;
s3<=2'd3;s4<=3'd5;s5<=3'd6;s6<=4'd8;s7<=4'd9;s8<=4'd10;s9<=4'd12;s10<=4'd13;s11<=4'd15;s12<=5'd16;
dspsel<=1;
s13<=5'd16;s14<=4'd14;s15<=4'd13;s16<=4'd11;s17<=4'd10;s18<=4'd9;s19<=3'd7;s20<=3'd6;s21<=3'd4;s22<=2'd3;
end
endcase
end

always@(pstate)
begin
case(pstate)
5'd0: nstate<=5'd1;
5'd1: nstate<=5'd2;
5'd2: nstate<=5'd3;
5'd3: nstate<=5'd4;
5'd4: nstate<=5'd5;
5'd5: nstate<=5'd6;
5'd6: nstate<=5'd7;
5'd7: nstate<=5'd8;
5'd8: nstate<=5'd9;
5'd9: nstate<=5'd10;
5'd10: nstate<=5'd11;
5'd11: nstate<=5'd12;
5'd12: nstate<=5'd13;
5'd13: nstate<=5'd14;
5'd14: nstate<=5'd15;
5'd15: nstate<=5'd16;
5'd16: nstate<=5'd17;
5'd17: nstate<=5'd18;

default: nstate<=5'd18;
endcase
end

endmodule
