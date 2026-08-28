module pht (
	clk,
	rst,
	increment,
	decrement,
	rindex,
	windex,
	out
);
	
	parameter s_index = 4;
	input wire clk;
	input wire rst;
	input wire increment;
	input wire decrement;
	input wire [s_index - 1:0] rindex;
	input wire [s_index - 1:0] windex;
	output reg out;
	localparam num_sets = 2 ** s_index;
	reg [2:0] data [num_sets - 1:0];
	reg [2:0] in;
	always @(*) begin
		
		in = data[windex];
		if (increment) begin
			if (data[windex] != 3'b111)
				in = data[windex] + 3'b001;
		end
		else if (decrement) begin
			if (data[windex] != 3'b000)
				in = data[windex] - 3'b001;
		end
	end
	always @(posedge clk)
		if (rst) begin : sv2v_autoblock_1
			reg signed [31:0] i;
			for (i = 0; i < num_sets; i = i + 1)
				data[i] <= 3'b100;
		end
		else
			data[windex] <= in;
	always @(*) begin
		
		if ((rindex == windex) && (decrement || increment))
			out = in[2];
		else
			out = data[rindex][2];
	end
	
endmodule
