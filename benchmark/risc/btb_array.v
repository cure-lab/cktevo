module btb_array (
	clk,
	rst,
	load,
	rindex,
	windex,
	in,
	out
);
	
	parameter s_index = 3;
	parameter width = 32;
	input wire clk;
	input wire rst;
	input wire load;
	input wire [s_index - 1:0] rindex;
	input wire [s_index - 1:0] windex;
	input [width - 1:0] in;
	output reg [width - 1:0] out;
	localparam num_sets = 2 ** s_index;
	reg [width - 1:0] data [0:num_sets - 1];
	always @(posedge clk)
		if (rst) begin : sv2v_autoblock_1
			reg signed [31:0] i;
			for (i = 0; i < num_sets; i = i + 1)
				data[i] <= 1'sb0;
		end
		else if (load)
			data[windex] <= in;
	always @(*) begin
		
		out = data[rindex];
	end
	
endmodule
