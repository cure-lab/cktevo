module p_i_cache_reg (
	clk,
	rst,
	load,
	in,
	out
);
	
	input wire clk;
	input wire rst;
	input wire load;
	input wire [31:0] in;
	output reg [31:0] out;
	reg [31:0] data;
	always @(posedge clk)
		if (rst)
			data <= 1'sb0;
		else if (load)
			data <= in;
	always @(*) begin
		
		out = data;
	end
	
endmodule
