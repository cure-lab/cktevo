module forward_control_unit (
	id_ex_in_ctrl,
	id_ex_out_ctrl,
	ex_mem_out_ctrl,
	mem_wb_out_ctrl,
	id_forward_A_MUX_sel,
	id_forward_B_MUX_sel,
	ex_forward_A_MUX_sel,
	ex_forward_B_MUX_sel,
	wb_mem_forward_MUX_sel
);
	
	input wire [48:0] id_ex_in_ctrl;
	input wire [48:0] id_ex_out_ctrl;
	input wire [48:0] ex_mem_out_ctrl;
	input wire [48:0] mem_wb_out_ctrl;
	output reg [2:0] id_forward_A_MUX_sel;
	output reg [2:0] id_forward_B_MUX_sel;
	output reg [2:0] ex_forward_A_MUX_sel;
	output reg [2:0] ex_forward_B_MUX_sel;
	output reg wb_mem_forward_MUX_sel;
	task set_defaults_mem;
		wb_mem_forward_MUX_sel = 1'b0;
	endtask
	task set_defaults_ex;
		begin
			ex_forward_A_MUX_sel = 3'b000;
			ex_forward_B_MUX_sel = 3'b000;
		end
	endtask
	task set_defaults_id;
		begin
			id_forward_A_MUX_sel = 3'b000;
			id_forward_B_MUX_sel = 3'b000;
		end
	endtask
	always @(*) begin : MEM_EX_AND_WB_EX
		
		set_defaults_ex;
		if ((ex_mem_out_ctrl[3] && (ex_mem_out_ctrl[21-:5] == id_ex_out_ctrl[31-:5])) && (ex_mem_out_ctrl[21-:5] != 0)) begin
			if (ex_mem_out_ctrl[48-:7] != 7'b0000011) begin
				if (ex_mem_out_ctrl[48-:7] == 7'b0110111)
					ex_forward_A_MUX_sel = 3'b010;
				else if (ex_mem_out_ctrl[7-:3] == 3'b001)
					ex_forward_A_MUX_sel = 3'b100;
				else
					ex_forward_A_MUX_sel = 3'b001;
			end
		end
		if ((ex_mem_out_ctrl[3] && (ex_mem_out_ctrl[21-:5] == id_ex_out_ctrl[26-:5])) && (ex_mem_out_ctrl[21-:5] != 0)) begin
			if (ex_mem_out_ctrl[48-:7] != 7'b0000011) begin
				if (ex_mem_out_ctrl[48-:7] == 7'b0110111)
					ex_forward_B_MUX_sel = 3'b010;
				else if (ex_mem_out_ctrl[7-:3] == 3'b001)
					ex_forward_B_MUX_sel = 3'b100;
				else
					ex_forward_B_MUX_sel = 3'b001;
			end
		end
		if ((mem_wb_out_ctrl[3] && (mem_wb_out_ctrl[21-:5] == id_ex_out_ctrl[31-:5])) && (mem_wb_out_ctrl[21-:5] != 0)) begin
			if (ex_forward_A_MUX_sel == 3'b000)
				ex_forward_A_MUX_sel = 3'b011;
		end
		if ((mem_wb_out_ctrl[3] && (mem_wb_out_ctrl[21-:5] == id_ex_out_ctrl[26-:5])) && (mem_wb_out_ctrl[21-:5] != 0)) begin
			if (ex_forward_B_MUX_sel == 3'b000)
				ex_forward_B_MUX_sel = 3'b011;
		end
	end
	function automatic [2:0] sv2v_cast_3;
		input reg [2:0] inp;
		sv2v_cast_3 = inp;
	endfunction
	always @(*) begin : EX_ID_AND_MEM_ID
		
		set_defaults_id;
		if ((((((id_ex_in_ctrl[48-:7] == 7'b1100011) || (id_ex_in_ctrl[48-:7] == 7'b1100111)) || ((id_ex_in_ctrl[48-:7] == 7'b0110011) && (sv2v_cast_3(id_ex_in_ctrl[41-:3]) == 3'b011))) || ((id_ex_in_ctrl[48-:7] == 7'b0110011) && (sv2v_cast_3(id_ex_in_ctrl[41-:3]) == 3'b010))) || ((id_ex_in_ctrl[48-:7] == 7'b0010011) && (sv2v_cast_3(id_ex_in_ctrl[41-:3]) == 3'b011))) || ((id_ex_in_ctrl[48-:7] == 7'b0010011) && (sv2v_cast_3(id_ex_in_ctrl[41-:3]) == 3'b010))) begin
			if ((id_ex_out_ctrl[3] && (id_ex_out_ctrl[21-:5] == id_ex_in_ctrl[31-:5])) && (id_ex_out_ctrl[21-:5] != 0)) begin
				if (id_ex_out_ctrl[48-:7] == 7'b0110111)
					id_forward_A_MUX_sel = 3'b010;
				else if (id_ex_out_ctrl[7-:3] == 3'b001)
					id_forward_A_MUX_sel = 3'b001;
			end
			if ((id_ex_out_ctrl[3] && (id_ex_out_ctrl[21-:5] == id_ex_in_ctrl[26-:5])) && (id_ex_out_ctrl[21-:5] != 0)) begin
				if (id_ex_out_ctrl[48-:7] == 7'b0110111)
					id_forward_B_MUX_sel = 3'b010;
				else if (id_ex_out_ctrl[7-:3] == 3'b001)
					id_forward_B_MUX_sel = 3'b001;
			end
			if ((ex_mem_out_ctrl[3] && (ex_mem_out_ctrl[21-:5] == id_ex_in_ctrl[31-:5])) && (ex_mem_out_ctrl[21-:5] != 0)) begin
				if (id_forward_A_MUX_sel == 3'b000) begin
					if ((ex_mem_out_ctrl[48-:7] == 7'b1101111) || (ex_mem_out_ctrl[48-:7] == 7'b1100111))
						id_forward_A_MUX_sel = 3'b011;
					else if (ex_mem_out_ctrl[48-:7] == 7'b0110111)
						id_forward_A_MUX_sel = 3'b101;
					else if (ex_mem_out_ctrl[48-:7] != 7'b0000011)
						id_forward_A_MUX_sel = 3'b100;
				end
			end
			if ((ex_mem_out_ctrl[3] && (ex_mem_out_ctrl[21-:5] == id_ex_in_ctrl[26-:5])) && (ex_mem_out_ctrl[21-:5] != 0)) begin
				if (id_forward_B_MUX_sel == 3'b000) begin
					if ((ex_mem_out_ctrl[48-:7] == 7'b1101111) || (ex_mem_out_ctrl[48-:7] == 7'b1100111))
						id_forward_B_MUX_sel = 3'b011;
					else if (ex_mem_out_ctrl[48-:7] == 7'b0110111)
						id_forward_B_MUX_sel = 3'b101;
					else if (ex_mem_out_ctrl[48-:7] != 7'b0000011)
						id_forward_B_MUX_sel = 3'b100;
				end
			end
		end
	end
	always @(*) begin : WB_MEM
		
		set_defaults_mem;
		if (mem_wb_out_ctrl[48-:7] == 7'b0000011) begin
			if (ex_mem_out_ctrl[48-:7] == 7'b0100011) begin
				if ((mem_wb_out_ctrl[3] && (mem_wb_out_ctrl[21-:5] == ex_mem_out_ctrl[26-:5])) && (mem_wb_out_ctrl[21-:5] != 0))
					wb_mem_forward_MUX_sel = 1'b1;
			end
		end
	end
	
endmodule
