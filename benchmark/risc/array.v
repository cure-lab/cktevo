module array (
	clk,
	rst,
	load,
	rindex,
	windex,
	datain,
	dataout
);
	
	parameter width = 1;
	input clk;
	input rst;
	input wire load;
	input wire [2:0] rindex;
	input wire [2:0] windex;
	input wire [width - 1:0] datain;
	output reg [width - 1:0] dataout;
	reg [width - 1:0] data [0:7];
	always @(*) begin
		
		dataout = (load & (rindex == windex) ? datain : data[rindex]);
	end
	always @(posedge clk)
		if (rst) begin : sv2v_autoblock_1
			reg signed [31:0] i;
			for (i = 0; i < 8; i = i + 1)
				data[i] <= 1'sb0;
		end
		else if (load)
			data[windex] <= datain;
	
endmodule
