module if_id_reg (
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
	localparam rv32i_types_history_depth = 8;
	input wire [117:0] in;
	output reg [117:0] out;
	reg [117:0] data;
	always @(posedge clk)
		if (rst)
			data <= 1'sb0;
		else if (load) begin
			if (flush) begin
				data[117-:32] <= 1'sb0;
				data[85-:32] <= 32'h00000013;
			end
			else
				data <= in;
		end
	always @(*) begin
		
		out = data;
	end
	
endmodule
