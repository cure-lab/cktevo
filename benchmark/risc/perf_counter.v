module perf_counter (
	clk,
	rst,
	count,
	overflow,
	out
);
	
	parameter width = 32;
	input wire clk;
	input wire rst;
	input wire count;
	output reg overflow;
	output reg [width - 1:0] out;
	reg [width - 1:0] data;
	reg _overflow;
	always @(posedge clk or posedge rst)
		if (rst) begin
			data <= 1'sb0;
			_overflow <= 1'b0;
		end
		else begin
			if (count)
				data <= data + 1'b1;
			if (data == {width {1'sb1}})
				_overflow <= 1'b1;
		end
	always @(*) begin
		
		overflow = _overflow;
		out = data;
	end
	
endmodule
