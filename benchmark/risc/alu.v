module alu (
	aluop,
	a,
	b,
	f
);
	input wire [2:0] aluop;
	input [31:0] a;
	input [31:0] b;
	output reg [31:0] f;
	always @(*) begin
		case (aluop)
			3'b000: f = a + b;
			3'b001: f = a << b[4:0];
			3'b010: f = $signed(a) >>> b[4:0];
			3'b011: f = a - b;
			3'b100: f = a ^ b;
			3'b101: f = a >> b[4:0];
			3'b110: f = a | b;
			3'b111: f = a & b;
		endcase
	end
endmodule
