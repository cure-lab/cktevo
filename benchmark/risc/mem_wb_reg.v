module mem_wb_reg (
	clk,
	rst,
	flush,
	load,
	in,
	out
);
	
	input wire clk;
	input wire rst;
	input wire flush;
	input wire load;
	input wire [309:0] in;
	output reg [309:0] out;
	reg [309:0] data;
	always @(posedge clk)
		if (rst)
			data <= 1'sb0;
		else if (load) begin
			if (flush)
				data <= 1'sb0;
			else
				data <= in;
		end
	always @(*) begin
		
		out = data;
	end
	
endmodule
