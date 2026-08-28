module regfile (
	clk,
	rst,
	load,
	in,
	src_a,
	src_b,
	dest,
	reg_a,
	reg_b
);
	
	input clk;
	input rst;
	input load;
	input [31:0] in;
	input [4:0] src_a;
	input [4:0] src_b;
	input [4:0] dest;
	output reg [31:0] reg_a;
	output reg [31:0] reg_b;
	reg [31:0] data [0:31];
	always @(posedge clk)
		if (rst) begin : sv2v_autoblock_1
			reg signed [31:0] i;
			for (i = 0; i < 32; i = i + 1)
				data[i] <= 1'sb0;
		end
		else if (load && dest)
			data[dest] <= in;
	always @(*) begin
		
		if ((src_a == dest) && load)
			reg_a = (src_a ? in : {32 {1'sb0}});
		else
			reg_a = (src_a ? data[src_a] : {32 {1'sb0}});
		if ((src_b == dest) && load)
			reg_b = (src_b ? in : {32 {1'sb0}});
		else
			reg_b = (src_b ? data[src_b] : {32 {1'sb0}});
	end
	
endmodule
