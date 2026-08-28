module control_rom (
	opcode,
	funct3,
	funct7,
	rs1_id,
	rs2_id,
	rd_id,
	ctrl
);
	
	input wire [6:0] opcode;
	input [2:0] funct3;
	input [6:0] funct7;
	input wire [4:0] rs1_id;
	input wire [4:0] rs2_id;
	input wire [4:0] rd_id;
	output reg [48:0] ctrl;
	wire [2:0] branch_funct3;
	wire [2:0] store_funct3;
	wire [2:0] load_funct3;
	wire [2:0] arith_funct3;
	assign arith_funct3 = funct3;
	assign branch_funct3 = funct3;
	assign load_funct3 = funct3;
	assign store_funct3 = funct3;
	
	task setALU;
		input reg sel1;
		input reg sel2;
		input reg setop;
		input reg [2:0] op;
		begin
			ctrl[9] = sel1;
			ctrl[8] = sel2;
			if (setop)
				ctrl[16-:3] = op;
		end
	endtask
	task automatic setCMP;
		input reg sel;
		input reg [2:0] op;
		begin
			ctrl[13-:3] = op;
			ctrl[10] = sel;
		end
	endtask
	task loadPC;
		input reg load_pc;
		ctrl[2] = load_pc;
	endtask
	task loadRegfile;
		input reg [2:0] sel;
		begin
			ctrl[3] = 1'b1;
			ctrl[7-:3] = sel;
		end
	endtask
	task mem_read;
		ctrl[1] = 1'b1;
	endtask
	task mem_write;
		ctrl[0] = 1'b1;
	endtask
	always @(*) begin
		
		ctrl[48-:7] = opcode;
		ctrl[41-:3] = funct3;
		ctrl[38-:7] = funct7;
		ctrl[31-:5] = rs1_id;
		ctrl[26-:5] = rs2_id;
		ctrl[21-:5] = rd_id;
		ctrl[16-:3] = funct3;
		ctrl[13-:3] = funct3;
		ctrl[10] = 1'b0;
		ctrl[9] = 1'b0;
		ctrl[8] = 1'b0;
		ctrl[7-:3] = 3'b000;
		ctrl[4] = 1'b0;
		ctrl[3] = 1'b0;
		ctrl[2] = 1'b1;
		ctrl[1] = 1'b0;
		ctrl[0] = 1'b0;

		case (opcode)
			7'b0110111:
				loadRegfile(3'b010);
			7'b0010111: begin
				setALU(1'b1, 1'b0, 1, 3'b000);
				loadRegfile(3'b000);
			end
			7'b1101111: begin
				setALU(1'b1, 1'b0, 1, 3'b000);
				loadRegfile(3'b100);
			end
			7'b1100111: begin
				setALU(1'b0, 1'b0, 1, 3'b000);
				loadRegfile(3'b100);
				ctrl[4] = 1'b1;
			end
			7'b1100011: begin
				setCMP(1'b0, branch_funct3);
				setALU(1'b1, 1'b0, 1, 3'b000);
			end
			7'b0000011: begin
				setALU(1'b0, 1'b0, 1, 3'b000);
				loadRegfile(3'b011);
				mem_read;
			end
			7'b0100011: begin
				setALU(1'b0, 1'b0, 1, 3'b000);
				mem_write;
			end
			7'b0010011:
				(* full_case, parallel_case *)
				case (arith_funct3)
					3'b010: begin
						setCMP(1'b1, 3'b100);
						loadRegfile(3'b001);
					end
					3'b011: begin
						setCMP(1'b1, 3'b110);
						loadRegfile(3'b001);
					end
					3'b101: begin
						setALU(1'b0, 1'b0, 1, (funct7[5] ? 3'b010 : arith_funct3));
						loadRegfile(3'b000);
					end
					3'b000, 3'b001, 3'b100, 3'b110, 3'b111: begin
						setALU(1'b0, 1'b0, 1, arith_funct3);
						loadRegfile(3'b000);
					end
				endcase
			7'b0110011:
				(* full_case, parallel_case *)
				case (arith_funct3)
					3'b010: begin
						setCMP(1'b0, 3'b100);
						loadRegfile(3'b001);
					end
					3'b011: begin
						setCMP(1'b0, 3'b110);
						loadRegfile(3'b001);
					end
					3'b101: begin
						setALU(1'b0, 1'b1, 1, (funct7[5] ? 3'b010 : arith_funct3));
						loadRegfile(3'b000);
					end
					3'b000: begin
						setALU(1'b0, 1'b1, 1, (funct7[5] ? 3'b011 : arith_funct3));
						loadRegfile(3'b000);
					end
					3'b001, 3'b100, 3'b110, 3'b111: begin
						setALU(1'b0, 1'b1, 1, arith_funct3);
						loadRegfile(3'b000);
					end
				endcase
		endcase
		if (rd_id == 5'b00000)
			ctrl[3] = 1'b0;
	end
	
endmodule
