`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   16:02:51 04/01/2014
// Design Name:   multiply_256_256_standard
// Module Name:   D:/tiling_multiplier/test_multiply_256_256_standard.v
// Project Name:  tiling_multiplier
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: multiply_256_256_standard
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module test_multiply_256_256_standard;

	// Inputs
	reg [255:0] a;
	reg [255:0] b;
	reg clk;
	reg rst;

	// Outputs
	wire [511:0] sout;
	wire [511:0] cout;
	wire [511:0] result,test;
	assign result=a*b;
	assign test=result^(sout+cout);
	wire done;




	// Instantiate the Unit Under Test (UUT)
	multiply_256_256_standard uut (
		.a(a), 
		.b(b), 
		.clk(clk), 
		.rst(rst), 
		.sout(sout), 
		.cout(cout), 
		.done(done)
	);
	
	
initial	
begin
clk<=0;
forever #10 clk<=~clk;
end


initial begin
$monitor("test=%0x",test);
end




	initial begin
		// Initialize Inputs
		a = 256'habcd_ffff_3234_5678_abcd_1236_fdfe_1234_5678_9abc_def0_ffff_3456_1221_3434_4444;
		b = 256'h1234_5678_9abc_def0_fefe_cdcd_abab_9898_7676_5454_3232_abcd_ffff_6767_9999_6898;
		//clk = 0;
		rst = 1;

		// Wait 100 ns for global reset to finish
		#100;
		rst=0;
        
		// Add stimulus here

	end
      
endmodule

