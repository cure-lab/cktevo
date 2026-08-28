module l2_array (
	clk,
	rst,
	read,
	load,
	rindex,
	windex,
	datain,
	dataout
);
	parameter s_index = 3;
	parameter width = 1;
	localparam num_sets = 2 ** s_index;
	input clk;
	input rst;
	input read;
	input load;
	input [s_index - 1:0] rindex;
	input [s_index - 1:0] windex;
	input [width - 1:0] datain;
	output wire [width - 1:0] dataout;
	reg [width - 1:0] data [num_sets - 1:0];
	reg [width - 1:0] _dataout;
	assign dataout = _dataout;
	always @(posedge clk)
		if (rst) begin : sv2v_autoblock_1
			reg signed [31:0] i;
			for (i = 0; i < num_sets; i = i + 1)
				data[i] <= 1'sb0;
		end
		else begin
			if (read)
				_dataout <= (load & (rindex == windex) ? datain : data[rindex]);
			if (load)
				data[windex] <= datain;
		end
endmodule
