module cpu (
	clk,
	rst,
	instr_read,
	instr_mem_address,
	instr_mem_rdata,
	instr_mem_resp,
	continue_i_cache,
	data_read,
	data_write,
	data_mem_address,
	data_mem_rdata,
	data_mbe,
	data_mem_wdata,
	data_mem_resp
);
	
	input clk;
	input rst;
	output wire instr_read;
	output wire [31:0] instr_mem_address;
	input wire [31:0] instr_mem_rdata;
	input wire instr_mem_resp;
	output wire continue_i_cache;
	output wire data_read;
	output wire data_write;
	output wire [31:0] data_mem_address;
	input wire [31:0] data_mem_rdata;
	output wire [3:0] data_mbe;
	output reg [31:0] data_mem_wdata;
	input wire data_mem_resp;
	wire load_pc;
	wire [2:0] pc_MUX_sel;
	wire [2:0] id_forward_A_MUX_sel;
	wire [2:0] id_forward_B_MUX_sel;
	wire [2:0] ex_forward_A_MUX_sel;
	wire [2:0] ex_forward_B_MUX_sel;
	wire wb_mem_forward_MUX_sel;
	wire tournament_MUX_sel;
	wire [31:0] reg_a_out;
	wire [31:0] reg_b_out;
	wire [31:0] alu_out;
	reg [31:0] pc_MUX_out;
	wire [31:0] ir_MUX_out;
	reg [31:0] id_forward_A_MUX_out;
	reg [31:0] id_forward_B_MUX_out;
	reg [31:0] target_address_MUX_out;
	reg [31:0] cmp_MUX_out;
	reg [31:0] ex_forward_A_MUX_out;
	reg [31:0] ex_forward_B_MUX_out;
	reg [31:0] alu_1_MUX_out;
	reg [31:0] alu_2_MUX_out;
	reg [31:0] wb_mem_forward_MUX_out;
	reg [31:0] regfile_MUX_out;
	wire if_id_reg_load;
	wire id_ex_reg_load;
	wire ex_mem_reg_load;
	wire mem_wb_reg_load;
	wire if_id_reg_flush;
	wire id_ex_reg_flush;
	wire ex_mem_reg_flush;
	wire mem_wb_reg_flush;
	localparam rv32i_types_history_depth = 8;
	reg [117:0] if_id_in;
	wire [241:0] id_ex_in;
	wire [277:0] ex_mem_in;
	wire [309:0] mem_wb_in;
	wire [117:0] if_id_out;
	wire [241:0] id_ex_out;
	wire [277:0] ex_mem_out;
	wire [309:0] mem_wb_out;
	wire ghr_load;
	wire [7:0] ghr_out;
	wire btb_load;
	reg [33:0] btb_datain;
	wire jalr_wrong_target;
	wire br_jal_wrong_target;
	wire increment_pht;
	wire decrement_pht;
	wire bht_load;
	wire [7:0] bht_out;
	wire increment_tournament_pht;
	wire decrement_tournament_pht;
	wire global_stall;
	reg num_ctrl_instr_wo_stall_count;
	reg num_correct_branch_predict_count;
	wire [31:0] debug_ID_PC;
	wire [31:0] debug_EX_PC;
	wire [31:0] debug_MEM_PC;
	wire [31:0] debug_WB_PC;
	wire [31:0] debug_ID_IR;
	wire [31:0] debug_EX_IR;
	wire [31:0] debug_MEM_IR;
	wire [31:0] debug_WB_IR;
	wire [31:0] debug_WB_target_address;
	wire debug_halt;
	localparam rv32i_types_perf_counter_width = 32;
	wire [31:0] num_control_flow_instr;
	wire num_control_flow_instr_overflow;
	wire [31:0] num_br_instr;
	wire num_br_instr_overflow;
	wire [31:0] num_ctrl_instr_wo_stall;
	wire num_ctrl_instr_wo_stall_overflow;
	wire [31:0] num_correct_branch_predict;
	wire num_correct_branch_predict_overflow;
	assign debug_ID_PC = if_id_out[117-:32];
	assign debug_EX_PC = id_ex_out[241-:32];
	assign debug_MEM_PC = ex_mem_out[277-:32];
	assign debug_WB_PC = mem_wb_out[309-:32];
	assign debug_ID_IR = if_id_out[85-:32];
	assign debug_EX_IR = id_ex_out[209-:32];
	assign debug_MEM_IR = ex_mem_out[245-:32];
	assign debug_WB_IR = mem_wb_out[277-:32];
	assign debug_WB_target_address = mem_wb_out[144-:32];
	function automatic [6:0] sv2v_cast_7;
		input reg [6:0] inp;
		sv2v_cast_7 = inp;
	endfunction
	assign debug_halt = (load_pc && (mem_wb_out[309-:32] == mem_wb_out[144-:32])) && (((sv2v_cast_7(mem_wb_out[112-:7]) == 7'b1100011) || (sv2v_cast_7(mem_wb_out[112-:7]) == 7'b1101111)) || (sv2v_cast_7(mem_wb_out[112-:7]) == 7'b1100111));
	wire [32:1] sv2v_tmp_PC_out;
	always @(*) if_id_in[117-:32] = sv2v_tmp_PC_out;
	pc_register PC(
		.clk(clk),
		.rst(rst),
		.load(load_pc),
		.in(pc_MUX_out),
		.out(sv2v_tmp_PC_out)
	);
	if_id_reg if_id_reg(
		.clk(clk),
		.rst(rst),
		.flush(if_id_reg_flush),
		.load(if_id_reg_load),
		.in(if_id_in),
		.out(if_id_out)
	);
	localparam rv32i_types_btb_s_index = 4;
	wire [34:1] sv2v_tmp_btb_out;
	always @(*) if_id_in[52-:34] = sv2v_tmp_btb_out;
	wire [1:1] sv2v_tmp_btb_read_hit;
	always @(*) if_id_in[53] = sv2v_tmp_btb_read_hit;
	btb #(.s_index(rv32i_types_btb_s_index)) btb(
		.clk(clk),
		.rst(rst),
		.read_address(if_id_in[117-:32]),
		.write_address(if_id_out[117-:32]),
		.load(btb_load),
		.in(btb_datain),
		.out(sv2v_tmp_btb_out),
		.read_hit(sv2v_tmp_btb_read_hit)
	);
	ghr #(.depth(rv32i_types_history_depth)) ghr(
		.clk(clk),
		.rst(rst),
		.load(ghr_load),
		.in(id_ex_in[81]),
		.out(ghr_out)
	);
	wire [1:1] sv2v_tmp_global_pht_out;
	always @(*) if_id_in[1] = sv2v_tmp_global_pht_out;
	pht #(.s_index(rv32i_types_history_depth)) global_pht(
		.clk(clk),
		.rst(rst),
		.increment(increment_pht),
		.decrement(decrement_pht),
		.rindex(ghr_out),
		.windex(if_id_out[10-:8]),
		.out(sv2v_tmp_global_pht_out)
	);
	localparam rv32i_types_bht_s_index = 8;
	bht #(
		.s_index(rv32i_types_bht_s_index),
		.depth(rv32i_types_history_depth)
	) bht(
		.clk(clk),
		.rst(rst),
		.load(bht_load),
		.rindex(if_id_in[95:88]),
		.windex(if_id_out[95:88]),
		.in(id_ex_in[81]),
		.out(bht_out)
	);
	wire [1:1] sv2v_tmp_local_pht_out;
	always @(*) if_id_in[2] = sv2v_tmp_local_pht_out;
	pht #(.s_index(rv32i_types_history_depth)) local_pht(
		.clk(clk),
		.rst(rst),
		.increment(increment_pht),
		.decrement(decrement_pht),
		.rindex(bht_out),
		.windex(if_id_out[18-:8]),
		.out(sv2v_tmp_local_pht_out)
	);
	localparam rv32i_types_tournament_pht_s_index = 8;
	pht #(.s_index(rv32i_types_tournament_pht_s_index)) tournament_pht(
		.clk(clk),
		.rst(rst),
		.increment(increment_tournament_pht),
		.decrement(decrement_tournament_pht),
		.rindex(if_id_in[95:88]),
		.windex(if_id_out[95:88]),
		.out(tournament_MUX_sel)
	);
	regfile regfile(
		.clk(clk),
		.rst(rst),
		.load(mem_wb_out[67]),
		.in(regfile_MUX_out),
		.src_a(if_id_out[73:69]),
		.src_b(if_id_out[78:74]),
		.dest(mem_wb_out[85-:5]),
		.reg_a(reg_a_out),
		.reg_b(reg_b_out)
	);
	immediate_gen immediate_gen(
		.ir(if_id_out[85-:32]),
		.imm(id_ex_in[113-:32])
	);
	
	cmp cmp(
		.cmpop(id_ex_in[13-:3]),
		.a(id_forward_A_MUX_out),
		.b(cmp_MUX_out),
		.f(id_ex_in[81])
	);
	id_ex_reg id_ex_reg(
		.clk(clk),
		.rst(rst),
		.flush(id_ex_reg_flush),
		.load(id_ex_reg_load),
		.in(id_ex_in),
		.out(id_ex_out)
	);
	alu alu(
		.aluop(id_ex_out[16-:3]),
		.a(alu_1_MUX_out),
		.b(alu_2_MUX_out),
		.f(alu_out)
	);
	mask_gen mask_gen(
		.alu_out(alu_out),
		.funct3(id_ex_out[41-:3]),
		.write_read_mask(ex_mem_in[149-:4])
	);
	ex_mem_reg ex_mem_reg(
		.clk(clk),
		.rst(rst),
		.flush(ex_mem_reg_flush),
		.load(ex_mem_reg_load),
		.in(ex_mem_in),
		.out(ex_mem_out)
	);
	mem_wb_reg mem_wb_reg(
		.clk(clk),
		.rst(rst),
		.flush(mem_wb_reg_flush),
		.load(mem_wb_reg_load),
		.in(mem_wb_in),
		.out(mem_wb_out)
	);
	stall_control_unit stall_control_unit(
		.instr_mem_resp(instr_mem_resp),
		.data_mem_resp(data_mem_resp),
		.if_btb_read_hit(if_id_in[53]),
		.if_btb_out(if_id_in[52-:34]),
		.if_br_pr(if_id_in[0]),
		.id_btb_read_hit(if_id_out[53]),
		.id_btb_out(if_id_out[52-:34]),
		.id_local_pr(if_id_out[2]),
		.id_global_pr(if_id_out[1]),
		.id_br_pr(if_id_out[0]),
		.br_jal_wrong_target(br_jal_wrong_target),
		.jalr_wrong_target(jalr_wrong_target),
		.id_ex_in_ctrl(id_ex_in[48-:49]),
		.id_ex_in_br_en(id_ex_in[81]),
		.id_ex_out_ctrl(id_ex_out[48-:49]),
		.ex_mem_out_ctrl(ex_mem_out[48-:49]),
		.mem_wb_out_ctrl(mem_wb_out[112-:49]),
		.load_pc(load_pc),
		.if_id_reg_load(if_id_reg_load),
		.id_ex_reg_load(id_ex_reg_load),
		.ex_mem_reg_load(ex_mem_reg_load),
		.mem_wb_reg_load(mem_wb_reg_load),
		.if_id_reg_flush(if_id_reg_flush),
		.id_ex_reg_flush(id_ex_reg_flush),
		.ex_mem_reg_flush(ex_mem_reg_flush),
		.mem_wb_reg_flush(mem_wb_reg_flush),
		.pc_MUX_sel(pc_MUX_sel),
		.btb_load(btb_load),
		.ghr_load(ghr_load),
		.bht_load(bht_load),
		.increment_pht(increment_pht),
		.decrement_pht(decrement_pht),
		.increment_tournament_pht(increment_tournament_pht),
		.decrement_tournament_pht(decrement_tournament_pht),
		.global_stall(global_stall),
		.continue_i_cache(continue_i_cache)
	);
	forward_control_unit forward_control_unit(
		.id_ex_in_ctrl(id_ex_in[48-:49]),
		.id_ex_out_ctrl(id_ex_out[48-:49]),
		.ex_mem_out_ctrl(ex_mem_out[48-:49]),
		.mem_wb_out_ctrl(mem_wb_out[112-:49]),
		.id_forward_A_MUX_sel(id_forward_A_MUX_sel),
		.id_forward_B_MUX_sel(id_forward_B_MUX_sel),
		.ex_forward_A_MUX_sel(ex_forward_A_MUX_sel),
		.ex_forward_B_MUX_sel(ex_forward_B_MUX_sel),
		.wb_mem_forward_MUX_sel(wb_mem_forward_MUX_sel)
	);
	perf_counter #(.width(rv32i_types_perf_counter_width)) pf0(
		.clk(clk),
		.rst(rst),
		.count(if_id_reg_load && (((id_ex_in[48-:7] == 7'b1100011) || (id_ex_in[48-:7] == 7'b1101111)) || (id_ex_in[48-:7] == 7'b1100111))),
		.overflow(num_control_flow_instr_overflow),
		.out(num_control_flow_instr)
	);
	perf_counter #(.width(rv32i_types_perf_counter_width)) pf3(
		.clk(clk),
		.rst(rst),
		.count(if_id_reg_load && (id_ex_in[48-:7] == 7'b1100011)),
		.overflow(num_br_instr_overflow),
		.out(num_br_instr)
	);
	perf_counter #(.width(rv32i_types_perf_counter_width)) pf1(
		.clk(clk),
		.rst(rst),
		.count(num_ctrl_instr_wo_stall_count),
		.overflow(num_ctrl_instr_wo_stall_overflow),
		.out(num_ctrl_instr_wo_stall)
	);
	perf_counter #(.width(rv32i_types_perf_counter_width)) pf2(
		.clk(clk),
		.rst(rst),
		.count(num_correct_branch_predict_count),
		.overflow(num_correct_branch_predict_overflow),
		.out(num_correct_branch_predict)
	);
	assign instr_read = 1'b1;
	assign instr_mem_address = (rst == 1'b1 ? 32'h00000060 : pc_MUX_out);
	wire [32:1] sv2v_tmp_33B96;
	assign sv2v_tmp_33B96 = instr_mem_rdata;
	always @(*) if_id_in[85-:32] = sv2v_tmp_33B96;
	assign data_read = ex_mem_out[1];
	assign data_write = ex_mem_out[0];
	assign data_mem_address = ex_mem_out[181-:32];
	assign mem_wb_in[213-:32] = data_mem_rdata;
	assign data_mbe = ex_mem_out[149-:4];
	wire [8:1] sv2v_tmp_BF750;
	assign sv2v_tmp_BF750 = ghr_out;
	always @(*) if_id_in[10-:8] = sv2v_tmp_BF750;
	wire [8:1] sv2v_tmp_4D558;
	assign sv2v_tmp_4D558 = bht_out;
	always @(*) if_id_in[18-:8] = sv2v_tmp_4D558;
	assign id_ex_in[241-:32] = if_id_out[117-:32];
	assign id_ex_in[177-:32] = id_forward_A_MUX_out;
	assign id_ex_in[145-:32] = id_forward_B_MUX_out;
	assign id_ex_in[209-:32] = if_id_out[85-:32];
	assign id_ex_in[80-:32] = target_address_MUX_out + id_ex_in[113-:32];
	assign ex_mem_in[277-:32] = id_ex_out[241-:32];
	assign ex_mem_in[213-:32] = alu_out;
	assign ex_mem_in[181-:32] = {alu_out[31:2], 2'b00};
	assign ex_mem_in[113] = id_ex_out[81];
	assign ex_mem_in[112-:32] = id_ex_out[113-:32];
	assign ex_mem_in[48-:49] = id_ex_out[48-:49];
	assign ex_mem_in[145-:32] = ex_forward_B_MUX_out;
	assign ex_mem_in[80-:32] = id_ex_out[80-:32];
	assign ex_mem_in[245-:32] = id_ex_out[209-:32];
	assign mem_wb_in[309-:32] = ex_mem_out[277-:32];
	assign mem_wb_in[245-:32] = ex_mem_out[213-:32];
	assign mem_wb_in[181-:4] = ex_mem_out[149-:4];
	assign mem_wb_in[177] = ex_mem_out[113];
	assign mem_wb_in[176-:32] = ex_mem_out[112-:32];
	assign mem_wb_in[112-:49] = ex_mem_out[48-:49];
	assign mem_wb_in[144-:32] = ex_mem_out[80-:32];
	assign mem_wb_in[277-:32] = ex_mem_out[245-:32];
	assign mem_wb_in[31-:32] = data_mem_wdata;
	assign mem_wb_in[63-:32] = ex_mem_out[181-:32];
	assign br_jal_wrong_target = id_ex_in[80-:32] != if_id_out[52-:32];
	assign jalr_wrong_target = {id_ex_in[80:50], 1'b0} != if_id_out[52-:32];
	always @(*) begin : LOGIC_NUM_CTRL_INSTR_WO_STALL
		
		num_ctrl_instr_wo_stall_count = 1'b0;
		if (if_id_reg_load) begin
			if (id_ex_in[48-:7] == 7'b1100011) begin
				if (((if_id_out[53] == 1'b1) && (id_ex_in[81] == if_id_out[0])) && (br_jal_wrong_target == 1'b0))
					num_ctrl_instr_wo_stall_count = 1'b1;
				if ((if_id_out[53] == 1'b0) && (id_ex_in[81] == 1'b0))
					num_ctrl_instr_wo_stall_count = 1'b1;
			end
			else if (id_ex_in[48-:7] == 7'b1101111) begin
				if ((if_id_out[53] == 1'b1) && (br_jal_wrong_target == 1'b0))
					num_ctrl_instr_wo_stall_count = 1'b1;
			end
			else if (id_ex_in[48-:7] == 7'b1100111) begin
				if ((if_id_out[53] == 1'b1) && (jalr_wrong_target == 1'b0))
					num_ctrl_instr_wo_stall_count = 1'b1;
			end
		end
	end
	always @(*) begin : LOGIC_NUM_CORRECT_BRANCH_PREDICT
		
		num_correct_branch_predict_count = 1'b0;
		if (if_id_reg_load) begin
			if (id_ex_in[48-:7] == 7'b1100011) begin
				if (id_ex_in[81] == if_id_out[0])
					num_correct_branch_predict_count = 1'b1;
			end
		end
	end
	always @(*) begin : PCMUX
		
		pc_MUX_out = 1'sb0;
		(* full_case, parallel_case *)
		case (pc_MUX_sel)
			3'b000: pc_MUX_out = if_id_in[117-:32] + 4;
			3'b001: pc_MUX_out = id_ex_in[80-:32];
			3'b010: pc_MUX_out = {id_ex_in[80:50], 1'b0};
			3'b011: pc_MUX_out = if_id_in[52-:32];
			3'b100: pc_MUX_out = if_id_out[117-:32] + 4;
			default:
				;
		endcase
	end
	always @(*) begin : BTBDATAINMUX
		
		btb_datain = 1'sb0;
		(* full_case, parallel_case *)
		case (id_ex_in[48-:7])
			7'b1100011: begin
				btb_datain[33-:32] = id_ex_in[80-:32];
				btb_datain[1-:2] = 2'b00;
			end
			7'b1101111: begin
				btb_datain[33-:32] = id_ex_in[80-:32];
				btb_datain[1-:2] = 2'b01;
			end
			7'b1100111: begin
				btb_datain[33-:32] = {id_ex_in[80:50], 1'b0};
				btb_datain[1-:2] = 2'b10;
			end
			default:
				;
		endcase
	end
	always @(*) begin : TOURNAMENTMUX
		
		if_id_in[0] = 1'sb0;
		(* full_case, parallel_case *)
		case (tournament_MUX_sel)
			1'b0: if_id_in[0] = if_id_in[2];
			1'b1: if_id_in[0] = if_id_in[1];
			default:
				;
		endcase
	end
	always @(*) begin : IDFORWARDAMUX
		
		id_forward_A_MUX_out = 1'sb0;
		(* full_case, parallel_case *)
		case (id_forward_A_MUX_sel)
			3'b000: id_forward_A_MUX_out = reg_a_out;
			3'b001: id_forward_A_MUX_out = {31'b0000000000000000000000000000000, id_ex_out[81]};
			3'b010: id_forward_A_MUX_out = id_ex_out[113-:32];
			3'b011: id_forward_A_MUX_out = ex_mem_out[277-:32] + 4;
			3'b100: id_forward_A_MUX_out = ex_mem_out[213-:32];
			3'b101: id_forward_A_MUX_out = ex_mem_out[112-:32];
			default:
				;
		endcase
	end
	always @(*) begin : IDFORWARDBMUX
		
		id_forward_B_MUX_out = 1'sb0;
		(* full_case, parallel_case *)
		case (id_forward_B_MUX_sel)
			3'b000: id_forward_B_MUX_out = reg_b_out;
			3'b001: id_forward_B_MUX_out = {31'b0000000000000000000000000000000, id_ex_out[81]};
			3'b010: id_forward_B_MUX_out = id_ex_out[113-:32];
			3'b011: id_forward_B_MUX_out = ex_mem_out[277-:32] + 4;
			3'b100: id_forward_B_MUX_out = ex_mem_out[213-:32];
			3'b101: id_forward_B_MUX_out = ex_mem_out[112-:32];
			default:
				;
		endcase
	end
	always @(*) begin : TARGETADDRESSMUX
		
		target_address_MUX_out = 1'sb0;
		(* full_case, parallel_case *)
		case (id_ex_in[4])
			1'b0: target_address_MUX_out = if_id_out[117-:32];
			1'b1: target_address_MUX_out = id_forward_A_MUX_out;
			default:
				;
		endcase
	end
	always @(*) begin : CMPMUX
		
		cmp_MUX_out = 1'sb0;
		(* full_case, parallel_case *)
		case (id_ex_in[10])
			1'b0: cmp_MUX_out = id_forward_B_MUX_out;
			1'b1: cmp_MUX_out = id_ex_in[113-:32];
			default:
				;
		endcase
	end
	always @(*) begin : EXFORWARDAMUX
		
		ex_forward_A_MUX_out = 1'sb0;
		(* full_case, parallel_case *)
		case (ex_forward_A_MUX_sel)
			3'b000: ex_forward_A_MUX_out = id_ex_out[177-:32];
			3'b001: ex_forward_A_MUX_out = ex_mem_out[213-:32];
			3'b010: ex_forward_A_MUX_out = ex_mem_out[112-:32];
			3'b011: ex_forward_A_MUX_out = regfile_MUX_out;
			3'b100: ex_forward_A_MUX_out = {31'b0000000000000000000000000000000, ex_mem_out[113]};
			default:
				;
		endcase
	end
	always @(*) begin : EXFORWARDBMUX
		
		ex_forward_B_MUX_out = 1'sb0;
		(* full_case, parallel_case *)
		case (ex_forward_B_MUX_sel)
			3'b000: ex_forward_B_MUX_out = id_ex_out[145-:32];
			3'b001: ex_forward_B_MUX_out = ex_mem_out[213-:32];
			3'b010: ex_forward_B_MUX_out = ex_mem_out[112-:32];
			3'b011: ex_forward_B_MUX_out = regfile_MUX_out;
			3'b100: ex_forward_B_MUX_out = {31'b0000000000000000000000000000000, ex_mem_out[113]};
			default:
				;
		endcase
	end
	always @(*) begin : ALU1MUX
		
		alu_1_MUX_out = 1'sb0;
		(* full_case, parallel_case *)
		case (id_ex_out[9])
			1'b0: alu_1_MUX_out = ex_forward_A_MUX_out;
			1'b1: alu_1_MUX_out = id_ex_out[241-:32];
			default:
				;
		endcase
	end
	always @(*) begin : ALU2MUX
		
		alu_2_MUX_out = 1'sb0;
		(* full_case, parallel_case *)
		case (id_ex_out[8])
			1'b0: alu_2_MUX_out = id_ex_out[113-:32];
			1'b1: alu_2_MUX_out = ex_forward_B_MUX_out;
			default:
				;
		endcase
	end
	always @(*) begin : WBMEMFORWARDMUX
		
		wb_mem_forward_MUX_out = 1'sb0;
		(* full_case, parallel_case *)
		case (wb_mem_forward_MUX_sel)
			1'b0: wb_mem_forward_MUX_out = ex_mem_out[145-:32];
			1'b1: wb_mem_forward_MUX_out = regfile_MUX_out;
			default:
				;
		endcase
	end
	always @(*) begin : MEMWDATAMUX
		
		data_mem_wdata = 1'sb0;
		(* full_case, parallel_case *)
		case (ex_mem_out[149-:4])
			4'b0001: data_mem_wdata = {24'b000000000000000000000000, wb_mem_forward_MUX_out[7:0]};
			4'b0010: data_mem_wdata = {16'b0000000000000000, wb_mem_forward_MUX_out[7:0], 8'b00000000};
			4'b0100: data_mem_wdata = {8'b00000000, wb_mem_forward_MUX_out[7:0], 16'b0000000000000000};
			4'b1000: data_mem_wdata = {wb_mem_forward_MUX_out[7:0], 24'b000000000000000000000000};
			4'b0011: data_mem_wdata = {16'b0000000000000000, wb_mem_forward_MUX_out[15:0]};
			4'b1100: data_mem_wdata = {wb_mem_forward_MUX_out[15:0], 16'b0000000000000000};
			4'b1111: data_mem_wdata = wb_mem_forward_MUX_out;
			default:
				;
		endcase
	end
	function automatic [2:0] sv2v_cast_3;
		input reg [2:0] inp;
		sv2v_cast_3 = inp;
	endfunction
	always @(*) begin : REGFILEMUX
		
		regfile_MUX_out = 1'sb0;
		(* full_case, parallel_case *)
		case (mem_wb_out[71-:3])
			3'b000: regfile_MUX_out = mem_wb_out[245-:32];
			3'b001: regfile_MUX_out = {{31 {1'b0}}, mem_wb_out[177]};
			3'b010: regfile_MUX_out = mem_wb_out[176-:32];
			3'b011:
				(* full_case, parallel_case *)
				case (sv2v_cast_3(mem_wb_out[105-:3]))
					3'b000:
						case (mem_wb_out[181-:4])
							4'b0001: regfile_MUX_out = {{24 {mem_wb_out[189]}}, mem_wb_out[189:182]};
							4'b0010: regfile_MUX_out = {{24 {mem_wb_out[197]}}, mem_wb_out[197:190]};
							4'b0100: regfile_MUX_out = {{24 {mem_wb_out[205]}}, mem_wb_out[205:198]};
							4'b1000: regfile_MUX_out = {{24 {mem_wb_out[213]}}, mem_wb_out[213:206]};
						endcase
					3'b100:
						case (mem_wb_out[181-:4])
							4'b0001: regfile_MUX_out = {24'b000000000000000000000000, mem_wb_out[189:182]};
							4'b0010: regfile_MUX_out = {24'b000000000000000000000000, mem_wb_out[197:190]};
							4'b0100: regfile_MUX_out = {24'b000000000000000000000000, mem_wb_out[205:198]};
							4'b1000: regfile_MUX_out = {24'b000000000000000000000000, mem_wb_out[213:206]};
						endcase
					3'b001:
						case (mem_wb_out[181-:4])
							4'b0011: regfile_MUX_out = {{16 {mem_wb_out[197]}}, mem_wb_out[197:182]};
							4'b1100: regfile_MUX_out = {{16 {mem_wb_out[213]}}, mem_wb_out[213:198]};
						endcase
					3'b101:
						case (mem_wb_out[181-:4])
							4'b0011: regfile_MUX_out = {16'b0000000000000000, mem_wb_out[197:182]};
							4'b1100: regfile_MUX_out = {16'b0000000000000000, mem_wb_out[213:198]};
						endcase
					3'b010: regfile_MUX_out = mem_wb_out[213-:32];
					default:
						;
				endcase
			3'b100: regfile_MUX_out = mem_wb_out[309-:32] + 4;
			default:
				;
		endcase
	end
	
endmodule
