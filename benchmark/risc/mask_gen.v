module mask_gen (
	alu_out,
	funct3,
	write_read_mask
);
	
	input wire [31:0] alu_out;
	input wire [2:0] funct3;
	output reg [3:0] write_read_mask;
	always @(*) begin
		
		write_read_mask = 1'sb0;
		(* full_case, parallel_case *)
		case (funct3)
			3'b000, 3'b100:
				(* full_case, parallel_case *)
				case (alu_out[1:0])
					2'b00: write_read_mask = 4'b0001;
					2'b01: write_read_mask = 4'b0010;
					2'b10: write_read_mask = 4'b0100;
					2'b11: write_read_mask = 4'b1000;
					default:
						;
				endcase
			3'b001, 3'b101:
				(* full_case, parallel_case *)
				case (alu_out[1:0])
					2'b00: write_read_mask = 4'b0011;
					2'b10: write_read_mask = 4'b1100;
					default:
						;
				endcase
			3'b010: write_read_mask = 4'b1111;
			default:
				;
		endcase
	end
	
endmodule
