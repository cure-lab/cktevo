module data_array (
	clk,
	rst,
	write_en,
	rindex,
	windex,
	datain,
	dataout
);
	
	input clk;
	input rst;
	input wire [31:0] write_en;
	input wire [2:0] rindex;
	input wire [2:0] windex;
	input wire [255:0] datain;
	output reg [255:0] dataout;
	reg [255:0] data [0:7];
	always @(*) begin
		
		begin : sv2v_autoblock_1
			reg signed [31:0] i;
			for (i = 0; i < 32; i = i + 1)
				dataout[8 * i+:8] = (write_en[i] & (rindex == windex) ? datain[8 * i+:8] : data[rindex][8 * i+:8]);
		end
	end
	always @(posedge clk)
		if (rst) begin : sv2v_autoblock_2
			reg signed [31:0] i;
			for (i = 0; i < 8; i = i + 1)
				data[i] <= 1'sb0;
		end
		else begin : sv2v_autoblock_3
			reg signed [31:0] i;
			for (i = 0; i < 32; i = i + 1)
				data[windex][8 * i+:8] <= (write_en[i] ? datain[8 * i+:8] : data[windex][8 * i+:8]);
		end
	
endmodule
