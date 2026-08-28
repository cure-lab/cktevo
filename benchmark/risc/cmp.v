module cmp (
	cmpop,
	a,
	b,
	f
);
	
	input wire [2:0] cmpop;
	input wire [31:0] a;
	input wire [31:0] b;
	output reg f;
	always @(*) begin
		
		f = 1'sb0;
		(* full_case, parallel_case *)
		case (cmpop)
			3'b000: f = a == b;
			3'b001: f = a != b;
			3'b100: f = $signed(a) < $signed(b);
			3'b101: f = $signed(a) >= $signed(b);
			3'b110: f = a < b;
			3'b111: f = a >= b;
			default:
				;
		endcase
	end
	
endmodule
