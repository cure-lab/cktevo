module bht (
	clk,
	rst,
	load,
	rindex,
	windex,
	in,
	out
);
	
	parameter s_index = 4;
	parameter depth = 4;
	input wire clk;
	input wire rst;
	input wire load;
	input wire [s_index - 1:0] rindex;
	input wire [s_index - 1:0] windex;
	input wire in;
	output reg [depth - 1:0] out;
	localparam num_sets = 2 ** s_index;
	reg [depth - 1:0] data [num_sets - 1:0];
	reg [depth - 1:0] _in;
	always @(*) begin
		
		_in = data[windex];
		if (load) begin
			_in = data[windex] << 1;
			_in[0] = in;
		end
	end
	always @(posedge clk)
		if (rst) begin : sv2v_autoblock_1
			reg signed [31:0] i;
			for (i = 0; i < num_sets; i = i + 1)
				data[i] <= 1'sb1;
		end
		else
			data[windex] <= _in;
	always @(*) begin
		
		if ((rindex == windex) && load)
			out = _in;
		else
			out = data[rindex];
	end
	
endmodule
