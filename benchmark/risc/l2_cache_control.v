module l2_cache_control (
	clk,
	rst,
	mem_read,
	mem_write,
	mem_resp,
	pmem_resp,
	pmem_read,
	pmem_write,
	tag_check,
	load_ewb,
	wb_ewb,
	ewb_hit,
	ewb_empty,
	ewb_full,
	hit,
	way_0_hit,
	way_1_hit,
	way_2_hit,
	way_3_hit,
	v_array_0_dataout,
	v_array_1_dataout,
	v_array_2_dataout,
	v_array_3_dataout,
	d_array_0_dataout,
	d_array_1_dataout,
	d_array_2_dataout,
	d_array_3_dataout,
	LRU_array_dataout,
	v_array_0_load,
	v_array_0_datain,
	v_array_1_load,
	v_array_1_datain,
	v_array_2_load,
	v_array_2_datain,
	v_array_3_load,
	v_array_3_datain,
	d_array_0_load,
	d_array_0_datain,
	d_array_1_load,
	d_array_1_datain,
	d_array_2_load,
	d_array_2_datain,
	d_array_3_load,
	d_array_3_datain,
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
	dataout_MUX_sel,
	pmem_address_MUX_sel
);
	
	input clk;
	input rst;
	input wire mem_read;
	input wire mem_write;
	output reg mem_resp;
	input wire pmem_resp;
	output reg pmem_read;
	output reg pmem_write;
	output reg tag_check;
	output reg load_ewb;
	output reg wb_ewb;
	input wire ewb_hit;
	input wire ewb_empty;
	input wire ewb_full;
	input wire hit;
	input wire way_0_hit;
	input wire way_1_hit;
	input wire way_2_hit;
	input wire way_3_hit;
	input wire v_array_0_dataout;
	input wire v_array_1_dataout;
	input wire v_array_2_dataout;
	input wire v_array_3_dataout;
	input wire d_array_0_dataout;
	input wire d_array_1_dataout;
	input wire d_array_2_dataout;
	input wire d_array_3_dataout;
	input wire [2:0] LRU_array_dataout;
	output reg v_array_0_load;
	output reg v_array_0_datain;
	output reg v_array_1_load;
	output reg v_array_1_datain;
	output reg v_array_2_load;
	output reg v_array_2_datain;
	output reg v_array_3_load;
	output reg v_array_3_datain;
	output reg d_array_0_load;
	output reg d_array_0_datain;
	output reg d_array_1_load;
	output reg d_array_1_datain;
	output reg d_array_2_load;
	output reg d_array_2_datain;
	output reg d_array_3_load;
	output reg d_array_3_datain;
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
	output reg [1:0] dataout_MUX_sel;
	output reg pmem_address_MUX_sel;
	reg num_l2_miss_count;
	wire num_l2_miss_overflow;
	localparam rv32i_types_perf_counter_width = 32;
	wire [31:0] num_l2_miss;
	perf_counter #(.width(rv32i_types_perf_counter_width)) l2miss(
		.clk(clk),
		.rst(rst),
		.count(num_l2_miss_count),
		.overflow(num_l2_miss_overflow),
		.out(num_l2_miss)
	);
	reg [5:0] counter;
	reg [31:0] state;
	reg [31:0] next_state;
	task set_defaults;
		begin
			mem_resp = 1'b0;
			pmem_read = 1'b0;
			pmem_write = 1'b0;
			v_array_0_load = 1'b0;
			v_array_0_datain = 1'b0;
			v_array_1_load = 1'b0;
			v_array_1_datain = 1'b0;
			v_array_2_load = 1'b0;
			v_array_2_datain = 1'b0;
			v_array_3_load = 1'b0;
			v_array_3_datain = 1'b0;
			d_array_0_load = 1'b0;
			d_array_0_datain = 1'b0;
			d_array_1_load = 1'b0;
			d_array_1_datain = 1'b0;
			d_array_2_load = 1'b0;
			d_array_2_datain = 1'b0;
			d_array_3_load = 1'b0;
			d_array_3_datain = 1'b0;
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
			dataout_MUX_sel = 2'b00;
			pmem_address_MUX_sel = 1'b0;
			num_l2_miss_count = 1'b0;
			tag_check = 1'b1;
			load_ewb = 1'b0;
			wb_ewb = 1'b0;
		end
	endtask
	always @(*) begin : state_actions
		
		set_defaults;
		case (state)
			32'd0:
				if (ewb_empty == 1'b0)
					counter = counter - 6'b000001;
			32'd1: begin
				counter = 1'sb1;
				if (hit) begin
					mem_resp = 1'b1;
					LRU_array_load = 1'b1;
					if (way_0_hit)
						LRU_array_datain = {2'b00, LRU_array_dataout[0]};
					else if (way_1_hit)
						LRU_array_datain = {2'b01, LRU_array_dataout[0]};
					else if (way_2_hit)
						LRU_array_datain = {1'b1, LRU_array_dataout[1], 1'b0};
					else if (way_3_hit)
						LRU_array_datain = {1'b1, LRU_array_dataout[1], 1'b1};
				end
				else if (ewb_hit == 1'b1)
					mem_resp = 1'b1;
				else
					num_l2_miss_count = 1'b1;
				if (mem_read) begin
					if ((((way_0_hit == 1'b1) && (way_1_hit == 1'b0)) && (way_2_hit == 1'b0)) && (way_3_hit == 1'b0))
						dataout_MUX_sel = 2'b00;
					else if ((((way_0_hit == 1'b0) && (way_1_hit == 1'b1)) && (way_2_hit == 1'b0)) && (way_3_hit == 1'b0))
						dataout_MUX_sel = 2'b01;
					else if ((((way_0_hit == 1'b0) && (way_1_hit == 1'b0)) && (way_2_hit == 1'b1)) && (way_3_hit == 1'b0))
						dataout_MUX_sel = 2'b10;
					else if ((((way_0_hit == 1'b0) && (way_1_hit == 1'b0)) && (way_2_hit == 1'b0)) && (way_3_hit == 1'b1))
						dataout_MUX_sel = 2'b11;
				end
				else if (mem_write) begin
					if (hit && way_0_hit) begin
						write_en_0_MUX_sel = 2'b01;
						data_array_0_datain_MUX_sel = 2'b01;
						d_array_0_load = 1'b1;
						d_array_0_datain = 1'b1;
					end
					else if (hit && way_1_hit) begin
						write_en_1_MUX_sel = 2'b01;
						data_array_1_datain_MUX_sel = 2'b01;
						d_array_1_load = 1'b1;
						d_array_1_datain = 1'b1;
					end
					else if (hit && way_2_hit) begin
						write_en_2_MUX_sel = 2'b01;
						data_array_2_datain_MUX_sel = 2'b01;
						d_array_2_load = 1'b1;
						d_array_2_datain = 1'b1;
					end
					else if (hit && way_3_hit) begin
						write_en_3_MUX_sel = 2'b01;
						data_array_3_datain_MUX_sel = 2'b01;
						d_array_3_load = 1'b1;
						d_array_3_datain = 1'b1;
					end
				end
			end
			32'd2: begin
				pmem_read = 1'b1;
				pmem_address_MUX_sel = 1'b0;
				if (pmem_resp == 1'b1) begin
					if (v_array_0_dataout == 1'b0) begin
						tag_array_0_load = 1'b1;
						v_array_0_load = 1'b1;
						v_array_0_datain = 1'b1;
						d_array_0_load = 1'b1;
						d_array_0_datain = 1'b0;
						write_en_0_MUX_sel = 2'b10;
						data_array_0_datain_MUX_sel = 2'b10;
					end
					else if (v_array_1_dataout == 1'b0) begin
						tag_array_1_load = 1'b1;
						v_array_1_load = 1'b1;
						v_array_1_datain = 1'b1;
						d_array_1_load = 1'b1;
						d_array_1_datain = 1'b0;
						write_en_1_MUX_sel = 2'b10;
						data_array_1_datain_MUX_sel = 2'b10;
					end
					else if (v_array_2_dataout == 1'b0) begin
						tag_array_2_load = 1'b1;
						v_array_2_load = 1'b1;
						v_array_2_datain = 1'b1;
						d_array_2_load = 1'b1;
						d_array_2_datain = 1'b0;
						write_en_2_MUX_sel = 2'b10;
						data_array_2_datain_MUX_sel = 2'b10;
					end
					else if (v_array_3_dataout == 1'b0) begin
						tag_array_3_load = 1'b1;
						v_array_3_load = 1'b1;
						v_array_3_datain = 1'b1;
						d_array_3_load = 1'b1;
						d_array_3_datain = 1'b0;
						write_en_3_MUX_sel = 2'b10;
						data_array_3_datain_MUX_sel = 2'b10;
					end
					else if (LRU_array_dataout[2] == 1'b0) begin
						if (LRU_array_dataout[0] == 1'b0) begin
							tag_array_3_load = 1'b1;
							v_array_3_load = 1'b1;
							v_array_3_datain = 1'b1;
							d_array_3_load = 1'b1;
							d_array_3_datain = 1'b0;
							write_en_3_MUX_sel = 2'b10;
							data_array_3_datain_MUX_sel = 2'b10;
						end
						else begin
							tag_array_2_load = 1'b1;
							v_array_2_load = 1'b1;
							v_array_2_datain = 1'b1;
							d_array_2_load = 1'b1;
							d_array_2_datain = 1'b0;
							write_en_2_MUX_sel = 2'b10;
							data_array_2_datain_MUX_sel = 2'b10;
						end
					end
					else if (LRU_array_dataout[1] == 1'b0) begin
						tag_array_1_load = 1'b1;
						v_array_1_load = 1'b1;
						v_array_1_datain = 1'b1;
						d_array_1_load = 1'b1;
						d_array_1_datain = 1'b0;
						write_en_1_MUX_sel = 2'b10;
						data_array_1_datain_MUX_sel = 2'b10;
					end
					else begin
						tag_array_0_load = 1'b1;
						v_array_0_load = 1'b1;
						v_array_0_datain = 1'b1;
						d_array_0_load = 1'b1;
						d_array_0_datain = 1'b0;
						write_en_0_MUX_sel = 2'b10;
						data_array_0_datain_MUX_sel = 2'b10;
					end
				end
			end
			32'd3:
				if (LRU_array_dataout[2] == 1'b0) begin
					if (LRU_array_dataout[0] == 1'b0) begin
						load_ewb = 1'b1;
						dataout_MUX_sel = 2'b11;
						pmem_address_MUX_sel = 1'b1;
						v_array_3_load = 1'b1;
						v_array_3_datain = 1'b0;
					end
					else begin
						load_ewb = 1'b1;
						dataout_MUX_sel = 2'b10;
						pmem_address_MUX_sel = 1'b1;
						v_array_2_load = 1'b1;
						v_array_2_datain = 1'b0;
					end
				end
				else if (LRU_array_dataout[1] == 1'b0) begin
					load_ewb = 1'b1;
					dataout_MUX_sel = 2'b01;
					pmem_address_MUX_sel = 1'b1;
					v_array_1_load = 1'b1;
					v_array_1_datain = 1'b0;
				end
				else begin
					load_ewb = 1'b1;
					dataout_MUX_sel = 2'b00;
					pmem_address_MUX_sel = 1'b1;
					v_array_0_load = 1'b1;
					v_array_0_datain = 1'b0;
				end
			32'd4: begin
				counter = 1'sb1;
				if (pmem_resp == 1'b0)
					pmem_write = 1'b1;
				else
					wb_ewb = 1'b1;
			end
		endcase
	end
	always @(*) begin : next_state_logic
		
		next_state = state;
		case (state)
			32'd0:
				if (ewb_full == 1'b1)
					next_state = 32'd4;
				else if ((mem_read == 1'b1) || (mem_write == 1'b1))
					next_state = 32'd1;
				else if ((ewb_empty == 1'b0) && (counter == {6 {1'sb0}}))
					next_state = 32'd4;
			32'd1:
				if ((hit == 1'b1) || (ewb_hit == 1'b1))
					next_state = 32'd0;
				else if ((((v_array_0_dataout == 1'b0) || (v_array_1_dataout == 1'b0)) || (v_array_2_dataout == 1'b0)) || (v_array_3_dataout == 1'b0))
					next_state = 32'd2;
				else if (LRU_array_dataout[2] == 1'b0) begin
					if (LRU_array_dataout[0] == 1'b0) begin
						if (d_array_3_dataout == 1'b0)
							next_state = 32'd2;
						else
							next_state = 32'd3;
					end
					else if (d_array_2_dataout == 1'b0)
						next_state = 32'd2;
					else
						next_state = 32'd3;
				end
				else if (LRU_array_dataout[1] == 1'b0) begin
					if (d_array_1_dataout == 1'b0)
						next_state = 32'd2;
					else
						next_state = 32'd3;
				end
				else if (d_array_0_dataout == 1'b0)
					next_state = 32'd2;
				else
					next_state = 32'd3;
			32'd2:
				if (pmem_resp == 1'b1)
					next_state = 32'd1;
			32'd3: next_state = 32'd2;
			32'd4:
				if (pmem_resp == 1'b1) begin
					next_state = 32'd0;
					if ((mem_read == 1'b1) || (mem_write == 1'b1))
						next_state = 32'd1;
				end
		endcase
	end
	always @(posedge clk) begin : next_state_assignment
		if (rst)
			state <= 32'd0;
		else
			state <= next_state;
	end
	
endmodule
