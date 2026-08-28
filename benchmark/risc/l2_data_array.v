module l2_data_array (
	clk,
	read,
	write_en,
	rindex,
	windex,
	datain,
	dataout
);
	parameter s_offset = 5;
	parameter s_index = 3;
	localparam s_mask = 2 ** s_offset;
	localparam s_line = 8 * s_mask;
	localparam num_sets = 2 ** s_index;
	input clk;
	input read;
	input [s_mask - 1:0] write_en;
	input [s_index - 1:0] rindex;
	input [s_index - 1:0] windex;
	input [s_line - 1:0] datain;
	output wire [s_line - 1:0] dataout;
	reg [s_line - 1:0] data [num_sets - 1:0];
	reg [s_line - 1:0] _dataout;
	assign dataout = _dataout;
	always @(posedge clk) begin
		if (read) begin : sv2v_autoblock_1
			reg signed [31:0] i;
			for (i = 0; i < s_mask; i = i + 1)
				_dataout[8 * i+:8] <= (write_en[i] & (rindex == windex) ? datain[8 * i+:8] : data[rindex][8 * i+:8]);
		end
		begin : sv2v_autoblock_2
			reg signed [31:0] i;
			for (i = 0; i < s_mask; i = i + 1)
				data[windex][8 * i+:8] <= (write_en[i] ? datain[8 * i+:8] : data[windex][8 * i+:8]);
		end
	end
endmodule
