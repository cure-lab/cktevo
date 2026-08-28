module stall_control_unit (
	instr_mem_resp,
	data_mem_resp,
	if_btb_read_hit,
	if_btb_out,
	if_br_pr,
	id_btb_read_hit,
	id_btb_out,
	id_local_pr,
	id_global_pr,
	id_br_pr,
	br_jal_wrong_target,
	jalr_wrong_target,
	id_ex_in_ctrl,
	id_ex_in_br_en,
	id_ex_out_ctrl,
	ex_mem_out_ctrl,
	mem_wb_out_ctrl,
	load_pc,
	if_id_reg_load,
	id_ex_reg_load,
	ex_mem_reg_load,
	mem_wb_reg_load,
	if_id_reg_flush,
	id_ex_reg_flush,
	ex_mem_reg_flush,
	mem_wb_reg_flush,
	pc_MUX_sel,
	btb_load,
	ghr_load,
	bht_load,
	increment_pht,
	decrement_pht,
	increment_tournament_pht,
	decrement_tournament_pht,
	global_stall,
	continue_i_cache
);
	
	input wire instr_mem_resp;
	input wire data_mem_resp;
	input wire if_btb_read_hit;
	input wire [33:0] if_btb_out;
	input wire if_br_pr;
	input wire id_btb_read_hit;
	input wire [33:0] id_btb_out;
	input wire id_local_pr;
	input wire id_global_pr;
	input wire id_br_pr;
	input wire br_jal_wrong_target;
	input wire jalr_wrong_target;
	input wire [48:0] id_ex_in_ctrl;
	input wire id_ex_in_br_en;
	input wire [48:0] id_ex_out_ctrl;
	input wire [48:0] ex_mem_out_ctrl;
	input wire [48:0] mem_wb_out_ctrl;
	output reg load_pc;
	output reg if_id_reg_load;
	output reg id_ex_reg_load;
	output reg ex_mem_reg_load;
	output reg mem_wb_reg_load;
	output reg if_id_reg_flush;
	output reg id_ex_reg_flush;
	output reg ex_mem_reg_flush;
	output reg mem_wb_reg_flush;
	output reg [2:0] pc_MUX_sel;
	output reg btb_load;
	output reg ghr_load;
	output reg bht_load;
	output reg increment_pht;
	output reg decrement_pht;
	output reg increment_tournament_pht;
	output reg decrement_tournament_pht;
	output reg global_stall;
	output reg continue_i_cache;
	reg local_c;
	reg global_c;
	task set_defaults;
		begin
			load_pc = 1'b1;
			if_id_reg_load = 1'b1;
			id_ex_reg_load = 1'b1;
			ex_mem_reg_load = 1'b1;
			mem_wb_reg_load = 1'b1;
			if_id_reg_flush = 1'b0;
			id_ex_reg_flush = 1'b0;
			ex_mem_reg_flush = 1'b0;
			mem_wb_reg_flush = 1'b0;
			pc_MUX_sel = 3'b000;
			btb_load = 1'b0;
			ghr_load = 1'b0;
			bht_load = 1'b0;
			increment_pht = 1'b0;
			decrement_pht = 1'b0;
			increment_tournament_pht = 1'b0;
			decrement_tournament_pht = 1'b0;
			local_c = 1'b0;
			global_c = 1'b0;
			global_stall = 1'b0;
			continue_i_cache = 1'b1;
		end
	endtask
	task pipeline_load;
		input reg load_if_id;
		input reg load_id_ex;
		input reg load_ex_mem;
		input reg load_mem_wb;
		begin
			if_id_reg_load = load_if_id;
			id_ex_reg_load = load_id_ex;
			ex_mem_reg_load = load_ex_mem;
			mem_wb_reg_load = load_mem_wb;
		end
	endtask
	task pipeline_flush;
		input reg flush_if_id;
		input reg flush_id_ex;
		input reg flush_ex_mem;
		input reg flush_mem_wb;
		begin
			if_id_reg_flush = flush_if_id;
			id_ex_reg_flush = flush_id_ex;
			ex_mem_reg_flush = flush_ex_mem;
			mem_wb_reg_flush = flush_mem_wb;
		end
	endtask
	function automatic [2:0] sv2v_cast_3;
		input reg [2:0] inp;
		sv2v_cast_3 = inp;
	endfunction
	always @(*) begin
		
		set_defaults;
		if (~instr_mem_resp) begin
			load_pc = 1'b0;
			pipeline_load(1'b0, 1'b0, 1'b0, 1'b0);
			global_stall = 1'b1;
		end
		if ((((((id_ex_out_ctrl[48-:7] == 7'b0110011) && (sv2v_cast_3(id_ex_out_ctrl[41-:3]) != 3'b010)) || ((id_ex_out_ctrl[48-:7] == 7'b0110011) && (sv2v_cast_3(id_ex_out_ctrl[41-:3]) != 3'b011))) || ((id_ex_out_ctrl[48-:7] == 7'b0010011) && (sv2v_cast_3(id_ex_out_ctrl[41-:3]) != 3'b010))) || ((id_ex_out_ctrl[48-:7] == 7'b0010011) && (sv2v_cast_3(id_ex_out_ctrl[41-:3]) != 3'b011))) || (id_ex_out_ctrl[48-:7] == 7'b0010111)) begin
			if (((((id_ex_in_ctrl[48-:7] == 7'b1100011) || ((id_ex_in_ctrl[48-:7] == 7'b0110011) && (sv2v_cast_3(id_ex_in_ctrl[41-:3]) == 3'b010))) || ((id_ex_in_ctrl[48-:7] == 7'b0110011) && (sv2v_cast_3(id_ex_in_ctrl[41-:3]) == 3'b011))) || ((id_ex_in_ctrl[48-:7] == 7'b0010011) && (sv2v_cast_3(id_ex_in_ctrl[41-:3]) == 3'b010))) || ((id_ex_in_ctrl[48-:7] == 7'b0010011) && (sv2v_cast_3(id_ex_in_ctrl[41-:3]) == 3'b011))) begin
				if (((id_ex_out_ctrl[21-:5] == id_ex_in_ctrl[31-:5]) || (id_ex_out_ctrl[21-:5] == id_ex_in_ctrl[26-:5])) && (id_ex_out_ctrl[21-:5] != 0)) begin
					load_pc = 1'b0;
					pipeline_load(1'b0, 1'b1, 1'b1, 1'b1);
					pipeline_flush(1'b0, 1'b1, 1'b0, 1'b0);
					continue_i_cache = 1'b0;
				end
			end
			if (id_ex_in_ctrl[48-:7] == 7'b1100111) begin
				if ((id_ex_out_ctrl[21-:5] == id_ex_in_ctrl[31-:5]) && (id_ex_out_ctrl[21-:5] != 0)) begin
					load_pc = 1'b0;
					pipeline_load(1'b0, 1'b1, 1'b1, 1'b1);
					pipeline_flush(1'b0, 1'b1, 1'b0, 1'b0);
					continue_i_cache = 1'b0;
				end
			end
		end
		if (id_ex_out_ctrl[48-:7] == 7'b0000011) begin
			if (((((id_ex_in_ctrl[48-:7] == 7'b1100011) || ((id_ex_in_ctrl[48-:7] == 7'b0110011) && (sv2v_cast_3(id_ex_in_ctrl[41-:3]) == 3'b010))) || ((id_ex_in_ctrl[48-:7] == 7'b0110011) && (sv2v_cast_3(id_ex_in_ctrl[41-:3]) == 3'b011))) || ((id_ex_in_ctrl[48-:7] == 7'b0010011) && (sv2v_cast_3(id_ex_in_ctrl[41-:3]) == 3'b010))) || ((id_ex_in_ctrl[48-:7] == 7'b0010011) && (sv2v_cast_3(id_ex_in_ctrl[41-:3]) == 3'b011))) begin
				if (((id_ex_out_ctrl[21-:5] == id_ex_in_ctrl[31-:5]) || (id_ex_out_ctrl[21-:5] == id_ex_in_ctrl[26-:5])) && (id_ex_out_ctrl[21-:5] != 0)) begin
					load_pc = 1'b0;
					pipeline_load(1'b0, 1'b1, 1'b1, 1'b1);
					pipeline_flush(1'b0, 1'b1, 1'b0, 1'b0);
					continue_i_cache = 1'b0;
				end
			end
			if (id_ex_in_ctrl[48-:7] == 7'b1100111) begin
				if ((id_ex_out_ctrl[21-:5] == id_ex_in_ctrl[31-:5]) && (id_ex_out_ctrl[21-:5] != 0)) begin
					load_pc = 1'b0;
					pipeline_load(1'b0, 1'b1, 1'b1, 1'b1);
					pipeline_flush(1'b0, 1'b1, 1'b0, 1'b0);
					continue_i_cache = 1'b0;
				end
			end
		end
		if (ex_mem_out_ctrl[48-:7] == 7'b0000011) begin
			if (((((id_ex_in_ctrl[48-:7] == 7'b1100011) || ((id_ex_in_ctrl[48-:7] == 7'b0110011) && (sv2v_cast_3(id_ex_in_ctrl[41-:3]) == 3'b010))) || ((id_ex_in_ctrl[48-:7] == 7'b0110011) && (sv2v_cast_3(id_ex_in_ctrl[41-:3]) == 3'b011))) || ((id_ex_in_ctrl[48-:7] == 7'b0010011) && (sv2v_cast_3(id_ex_in_ctrl[41-:3]) == 3'b010))) || ((id_ex_in_ctrl[48-:7] == 7'b0010011) && (sv2v_cast_3(id_ex_in_ctrl[41-:3]) == 3'b011))) begin
				if (((ex_mem_out_ctrl[21-:5] == id_ex_in_ctrl[31-:5]) || (ex_mem_out_ctrl[21-:5] == id_ex_in_ctrl[26-:5])) && (ex_mem_out_ctrl[21-:5] != 0)) begin
					load_pc = 1'b0;
					pipeline_load(1'b0, 1'b1, 1'b1, 1'b1);
					pipeline_flush(1'b0, 1'b1, 1'b0, 1'b0);
					continue_i_cache = 1'b0;
				end
			end
			if (id_ex_in_ctrl[48-:7] == 7'b1100111) begin
				if ((ex_mem_out_ctrl[21-:5] == id_ex_in_ctrl[31-:5]) && (ex_mem_out_ctrl[21-:5] != 0)) begin
					load_pc = 1'b0;
					pipeline_load(1'b0, 1'b1, 1'b1, 1'b1);
					pipeline_flush(1'b0, 1'b1, 1'b0, 1'b0);
					continue_i_cache = 1'b0;
				end
			end
		end
		if (ex_mem_out_ctrl[48-:7] == 7'b0000011) begin
			if (((((id_ex_out_ctrl[48-:7] == 7'b0110011) && (sv2v_cast_3(id_ex_out_ctrl[41-:3]) != 3'b010)) || ((id_ex_out_ctrl[48-:7] == 7'b0110011) && (sv2v_cast_3(id_ex_out_ctrl[41-:3]) != 3'b011))) || ((id_ex_out_ctrl[48-:7] == 7'b0010011) && (sv2v_cast_3(id_ex_out_ctrl[41-:3]) != 3'b010))) || ((id_ex_out_ctrl[48-:7] == 7'b0010011) && (sv2v_cast_3(id_ex_out_ctrl[41-:3]) != 3'b011))) begin
				if (((ex_mem_out_ctrl[21-:5] == id_ex_out_ctrl[31-:5]) || (ex_mem_out_ctrl[21-:5] == id_ex_out_ctrl[26-:5])) && (ex_mem_out_ctrl[21-:5] != 0)) begin
					load_pc = 1'b0;
					pipeline_load(1'b0, 1'b0, 1'b1, 1'b1);
					pipeline_flush(1'b0, 1'b0, 1'b1, 1'b0);
					continue_i_cache = 1'b0;
				end
			end
			if (id_ex_out_ctrl[48-:7] == 7'b0100011) begin
				if ((ex_mem_out_ctrl[21-:5] == id_ex_out_ctrl[31-:5]) && (ex_mem_out_ctrl[21-:5] != 0)) begin
					load_pc = 1'b0;
					pipeline_load(1'b0, 1'b0, 1'b1, 1'b1);
					pipeline_flush(1'b0, 1'b0, 1'b1, 1'b0);
					continue_i_cache = 1'b0;
				end
			end
		end
		if (if_btb_read_hit == 1'b1) begin
			if (if_btb_out[1-:2] == 2'b00) begin
				if (if_br_pr == 1'b1)
					pc_MUX_sel = 3'b011;
				else
					pc_MUX_sel = 3'b000;
			end
			else if (if_btb_out[1-:2] == 2'b01)
				pc_MUX_sel = 3'b011;
			else if (if_btb_out[1-:2] == 2'b10)
				pc_MUX_sel = 3'b011;
		end
		else
			pc_MUX_sel = 3'b000;
		if (id_ex_in_ctrl[48-:7] == 7'b1100011) begin
			if ((id_btb_read_hit == 1'b1) && (id_br_pr == id_ex_in_br_en)) begin
				if (br_jal_wrong_target) begin
					if_id_reg_flush = 1'b1;
					if (id_ex_in_br_en == 1'b1)
						pc_MUX_sel = 3'b001;
					if (id_ex_in_br_en == 1'b0)
						pc_MUX_sel = 3'b100;
					btb_load = 1'b1;
				end
			end
			else if ((id_btb_read_hit == 1'b1) && (id_br_pr != id_ex_in_br_en)) begin
				if_id_reg_flush = 1'b1;
				if (id_ex_in_br_en == 1'b1)
					pc_MUX_sel = 3'b001;
				if (id_ex_in_br_en == 1'b0)
					pc_MUX_sel = 3'b100;
				if (br_jal_wrong_target)
					btb_load = 1'b1;
			end
			else if ((id_btb_read_hit == 1'b0) && (id_ex_in_br_en == 1'b1)) begin
				if_id_reg_flush = 1'b1;
				btb_load = 1'b1;
				pc_MUX_sel = 3'b001;
			end
		end
		else if (id_ex_in_ctrl[48-:7] == 7'b1101111) begin
			if (id_btb_read_hit == 1'b1) begin
				if (br_jal_wrong_target) begin
					if_id_reg_flush = 1'b1;
					pc_MUX_sel = 3'b001;
					btb_load = 1'b1;
				end
			end
			else if (id_btb_read_hit == 1'b0) begin
				if_id_reg_flush = 1'b1;
				btb_load = 1'b1;
				pc_MUX_sel = 3'b001;
			end
		end
		else if (id_ex_in_ctrl[48-:7] == 7'b1100111) begin
			if ((id_btb_read_hit == 1'b1) && (jalr_wrong_target == 1'b1)) begin
				if_id_reg_flush = 1'b1;
				btb_load = 1'b1;
				pc_MUX_sel = 3'b010;
			end
			if (id_btb_read_hit == 1'b0) begin
				if_id_reg_flush = 1'b1;
				btb_load = 1'b1;
				pc_MUX_sel = 3'b010;
			end
		end
		if ((id_ex_in_ctrl[48-:7] == 7'b1100011) && (if_id_reg_load == 1'b1)) begin
			ghr_load = 1'b1;
			bht_load = 1'b1;
		end
		if ((id_ex_in_ctrl[48-:7] == 7'b1100011) && (if_id_reg_load == 1'b1)) begin
			if (id_ex_in_br_en == 1'b1)
				increment_pht = 1'b1;
			else
				decrement_pht = 1'b1;
		end
		if ((id_ex_in_ctrl[48-:7] == 7'b1100011) && (if_id_reg_load == 1'b1)) begin
			if (id_ex_in_br_en == id_local_pr)
				local_c = 1'b1;
			if (id_ex_in_br_en == id_global_pr)
				global_c = 1'b1;
			if (local_c != global_c) begin
				if (local_c == 1'b1)
					decrement_tournament_pht = 1'b1;
				else if (global_c == 1'b1)
					increment_tournament_pht = 1'b1;
			end
		end
		if ((data_mem_resp == 1'b0) && ((ex_mem_out_ctrl[1] == 1'b1) || (ex_mem_out_ctrl[0] == 1'b1))) begin
			load_pc = 1'b0;
			pipeline_load(1'b0, 1'b0, 1'b0, 1'b0);
			global_stall = 1'b1;
			continue_i_cache = 1'b0;
		end
	end
	
endmodule
