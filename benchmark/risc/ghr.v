module ghr (
	clk,
	rst,
	load,
	in,
	out
);
	
	parameter depth = 4;
	input wire clk;
	input wire rst;
	input wire load;
	input wire in;
	output reg [depth - 1:0] out;
	reg [depth - 1:0] data;
	reg [depth - 1:0] _in;
	always @(*) begin
		
		_in = data;
		if (load) begin
			_in = data << 1;
			_in[0] = in;
		end
	end
	always @(posedge clk)
		if (rst)
			data <= 1'sb1;
		else
			data <= _in;
	always @(*) begin
		
		if (load)
			out = _in;
		else
			out = data;
	end
	
endmodule
