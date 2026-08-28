module immediate_gen (
	ir,
	imm
);
	
	input wire [31:0] ir;
	output reg [31:0] imm;
	wire [31:0] i_imm;
	wire [31:0] s_imm;
	wire [31:0] b_imm;
	wire [31:0] u_imm;
	wire [31:0] j_imm;
	wire [6:0] opcode;
	assign i_imm = {{21 {ir[31]}}, ir[30:20]};
	assign s_imm = {{21 {ir[31]}}, ir[30:25], ir[11:7]};
	assign b_imm = {{20 {ir[31]}}, ir[7], ir[30:25], ir[11:8], 1'b0};
	assign u_imm = {ir[31:12], 12'h000};
	assign j_imm = {{12 {ir[31]}}, ir[19:12], ir[20], ir[30:21], 1'b0};
	assign opcode = ir[6:0];
	always @(*) begin
		
		imm = 1'sb0;
		(* full_case, parallel_case *)
		case (opcode)
			7'b0110111, 7'b0010111: imm = u_imm;
			7'b1101111: imm = j_imm;
			7'b1100111: imm = i_imm;
			7'b1100011: imm = b_imm;
			7'b0000011: imm = i_imm;
			7'b0100011: imm = s_imm;
			7'b0010011: imm = i_imm;
			default:
				;
		endcase
	end
	
endmodule
