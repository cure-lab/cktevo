module p_i_cache_control (
	clk,
	rst,
	mem_read,
	mem_resp,
	pmem_resp,
	pmem_read,
	v_array_0_dataout,
	v_array_1_dataout,
	v_array_2_dataout,
	v_array_3_dataout,
	cache_pipeline_data,
	if_id_reg_load,
	v_array_0_load,
	v_array_0_datain,
	v_array_1_load,
	v_array_1_datain,
	v_array_2_load,
	v_array_2_datain,
	v_array_3_load,
	v_array_3_datain,
	tag_array_0_load,
	tag_array_1_load,
	tag_array_2_load,
	tag_array_3_load,
	LRU_array_load,
	LRU_array_datain,
	write_en_0_MUX_sel,
	write_en_1_MUX_sel,
	write_en_2_MUX_sel,
	write_en_3_MUX_sel,
	data_array_0_datain_MUX_sel,
	data_array_1_datain_MUX_sel,
	data_array_2_datain_MUX_sel,
	data_array_3_datain_MUX_sel,
	load_i_cache_reg,
	read_array_flag,
	address_mux_sel
);
	
	input clk;
	input rst;
	input wire mem_read;
	output reg mem_resp;
	input wire pmem_resp;
	output reg pmem_read;
	input wire v_array_0_dataout;
	input wire v_array_1_dataout;
	input wire v_array_2_dataout;
	input wire v_array_3_dataout;
	input wire [263:0] cache_pipeline_data;
	input wire if_id_reg_load;
	output reg v_array_0_load;
	output reg v_array_0_datain;
	output reg v_array_1_load;
	output reg v_array_1_datain;
	output reg v_array_2_load;
	output reg v_array_2_datain;
	output reg v_array_3_load;
	output reg v_array_3_datain;
	output reg tag_array_0_load;
	output reg tag_array_1_load;
	output reg tag_array_2_load;
	output reg tag_array_3_load;
	output reg LRU_array_load;
	output reg [2:0] LRU_array_datain;
	output reg [1:0] write_en_0_MUX_sel;
	output reg [1:0] write_en_1_MUX_sel;
	output reg [1:0] write_en_2_MUX_sel;
	output reg [1:0] write_en_3_MUX_sel;
	output reg [1:0] data_array_0_datain_MUX_sel;
	output reg [1:0] data_array_1_datain_MUX_sel;
	output reg [1:0] data_array_2_datain_MUX_sel;
	output reg [1:0] data_array_3_datain_MUX_sel;
	output reg load_i_cache_reg;
	output reg read_array_flag;
	output reg address_mux_sel;
	reg num_l1_miss_count;
	wire num_l1_miss_overflow;
	localparam rv32i_types_perf_counter_width = 32;
	wire [31:0] num_l1_miss;
	reg num_l1_hit_count;
	wire num_l1_hit_overflow;
	wire [31:0] num_l1_hit;
	perf_counter #(.width(rv32i_types_perf_counter_width)) l1miss(
		.clk(clk),
		.rst(rst),
		.count(num_l1_miss_count),
		.overflow(num_l1_miss_overflow),
		.out(num_l1_miss)
	);
	perf_counter #(.width(rv32i_types_perf_counter_width)) l1hit(
		.clk(clk),
		.rst(rst),
		.count(num_l1_hit_count),
		.overflow(num_l1_hit_overflow),
		.out(num_l1_hit)
	);
	task set_defaults;
		begin
			mem_resp = 1'b0;
			pmem_read = 1'b0;
			v_array_0_load = 1'b0;
			v_array_0_datain = 1'b0;
			v_array_1_load = 1'b0;
			v_array_1_datain = 1'b0;
			v_array_2_load = 1'b0;
			v_array_2_datain = 1'b0;
			v_array_3_load = 1'b0;
			v_array_3_datain = 1'b0;
			tag_array_0_load = 1'b0;
			tag_array_1_load = 1'b0;
			tag_array_2_load = 1'b0;
			tag_array_3_load = 1'b0;
			LRU_array_load = 1'b0;
			LRU_array_datain = 3'b000;
			write_en_0_MUX_sel = 2'b00;
			write_en_1_MUX_sel = 2'b00;
			write_en_2_MUX_sel = 2'b00;
			write_en_3_MUX_sel = 2'b00;
			data_array_0_datain_MUX_sel = 2'b00;
			data_array_1_datain_MUX_sel = 2'b00;
			data_array_2_datain_MUX_sel = 2'b00;
			data_array_3_datain_MUX_sel = 2'b00;
			address_mux_sel = 1'b0;
			load_i_cache_reg = 1'b1;
			read_array_flag = 1'b1;
			num_l1_miss_count = 1'b0;
			num_l1_hit_count = 1'b0;
		end
	endtask
	reg [31:0] state;
	reg [31:0] next_state;
	always @(*) begin : state_actions
		
		set_defaults;
		case (state)
			32'd0:
				;
			32'd1: begin
				load_i_cache_reg = 1'b0;
				address_mux_sel = 1'b1;
				if (mem_read == 1'b1) begin
					if (cache_pipeline_data[3] == 1'b0) begin
						pmem_read = 1'b1;
						if (pmem_resp == 1'b1) begin
							num_l1_miss_count = 1'b1;
							if (v_array_0_dataout == 1'b0) begin
								tag_array_0_load = 1'b1;
								v_array_0_load = 1'b1;
								v_array_0_datain = 1'b1;
								write_en_0_MUX_sel = 2'b10;
								data_array_0_datain_MUX_sel = 2'b10;
							end
							else if (v_array_1_dataout == 1'b0) begin
								tag_array_1_load = 1'b1;
								v_array_1_load = 1'b1;
								v_array_1_datain = 1'b1;
								write_en_1_MUX_sel = 2'b10;
								data_array_1_datain_MUX_sel = 2'b10;
							end
							else if (v_array_2_dataout == 1'b0) begin
								tag_array_2_load = 1'b1;
								v_array_2_load = 1'b1;
								v_array_2_datain = 1'b1;
								write_en_2_MUX_sel = 2'b10;
								data_array_2_datain_MUX_sel = 2'b10;
							end
							else if (v_array_3_dataout == 1'b0) begin
								tag_array_3_load = 1'b1;
								v_array_3_load = 1'b1;
								v_array_3_datain = 1'b1;
								write_en_3_MUX_sel = 2'b10;
								data_array_3_datain_MUX_sel = 2'b10;
							end
							else if (cache_pipeline_data[2] == 1'b0) begin
								if (cache_pipeline_data[0] == 1'b0) begin
									tag_array_3_load = 1'b1;
									v_array_3_load = 1'b1;
									v_array_3_datain = 1'b1;
									write_en_3_MUX_sel = 2'b10;
									data_array_3_datain_MUX_sel = 2'b10;
								end
								else begin
									tag_array_2_load = 1'b1;
									v_array_2_load = 1'b1;
									v_array_2_datain = 1'b1;
									write_en_2_MUX_sel = 2'b10;
									data_array_2_datain_MUX_sel = 2'b10;
								end
							end
							else if (cache_pipeline_data[1] == 1'b0) begin
								tag_array_1_load = 1'b1;
								v_array_1_load = 1'b1;
								v_array_1_datain = 1'b1;
								write_en_1_MUX_sel = 2'b10;
								data_array_1_datain_MUX_sel = 2'b10;
							end
							else begin
								tag_array_0_load = 1'b1;
								v_array_0_load = 1'b1;
								v_array_0_datain = 1'b1;
								write_en_0_MUX_sel = 2'b10;
								data_array_0_datain_MUX_sel = 2'b10;
							end
						end
					end
				end
			end
			32'd2:
				if ((cache_pipeline_data[3] == 1'b1) && (if_id_reg_load == 1'b1)) begin
					address_mux_sel = 1'b0;
					num_l1_hit_count = 1'b1;
					mem_resp = 1'b1;
					LRU_array_load = 1'b1;
					if (cache_pipeline_data[7])
						LRU_array_datain = {2'b00, cache_pipeline_data[0]};
					else if (cache_pipeline_data[6])
						LRU_array_datain = {2'b01, cache_pipeline_data[0]};
					else if (cache_pipeline_data[5])
						LRU_array_datain = {1'b1, cache_pipeline_data[1], 1'b0};
					else if (cache_pipeline_data[4])
						LRU_array_datain = {1'b1, cache_pipeline_data[1], 1'b1};
				end
				else begin
					load_i_cache_reg = 1'b0;
					read_array_flag = 1'b0;
				end
		endcase
	end
	always @(*) begin : next_state_logic
		
		next_state = state;
		case (state)
			32'd0:
				if (mem_read && (cache_pipeline_data[3] == 1'b0))
					next_state = 32'd1;
			32'd1:
				if (pmem_resp == 1'b1)
					next_state = 32'd2;
			32'd2:
				if (cache_pipeline_data[3] == 1'b0)
					next_state = 32'd1;
		endcase
	end
	always @(posedge clk) begin : next_state_assignment
		if (rst)
			state <= 32'd0;
		else
			state <= next_state;
	end
	
endmodule
