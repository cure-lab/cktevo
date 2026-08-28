module pc_register (
	clk,
	rst,
	load,
	in,
	out
);
	
	parameter width = 32;
	input clk;
	input rst;
	input load;
	input [width - 1:0] in;
	output reg [width - 1:0] out;
	reg [width - 1:0] data;
	always @(posedge clk)
		if (rst)
			data <= 32'h00000060;
		else if (load)
			data <= in;
		else
			data <= data;
	always @(*) begin
		
		out = data;
	end
	
endmodule
