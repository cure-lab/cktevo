module p_i_cache_metadata_check (
	clk,
	rst,
	mem_address,
	prev_address,
	pmem_rdata,
	pmem_address,
	hit,
	way_0_hit,
	way_1_hit,
	way_2_hit,
	way_3_hit,
	v_array_0_dataout,
	v_array_1_dataout,
	v_array_2_dataout,
	v_array_3_dataout,
	LRU_array_dataout,
	dataout,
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
	read_array_flag
);
	
	parameter s_offset = 5;
	parameter s_index = 3;
	parameter s_tag = (32 - s_offset) - s_index;
	parameter s_mask = 2 ** s_offset;
	parameter s_line = 8 * s_mask;
	parameter num_sets = 2 ** s_index;
	parameter num_ways = 4;
	input clk;
	input rst;
	input wire [31:0] mem_address;
	input wire [31:0] prev_address;
	input wire [255:0] pmem_rdata;
	output wire [31:0] pmem_address;
	output reg hit;
	output reg way_0_hit;
	output reg way_1_hit;
	output reg way_2_hit;
	output reg way_3_hit;
	output wire v_array_0_dataout;
	output wire v_array_1_dataout;
	output wire v_array_2_dataout;
	output wire v_array_3_dataout;
	output wire [2:0] LRU_array_dataout;
	output reg [255:0] dataout;
	input wire v_array_0_load;
	input wire v_array_0_datain;
	input wire v_array_1_load;
	input wire v_array_1_datain;
	input wire v_array_2_load;
	input wire v_array_2_datain;
	input wire v_array_3_load;
	input wire v_array_3_datain;
	input wire tag_array_0_load;
	input wire tag_array_1_load;
	input wire tag_array_2_load;
	input wire tag_array_3_load;
	input wire LRU_array_load;
	input wire [2:0] LRU_array_datain;
	input wire [1:0] write_en_0_MUX_sel;
	input wire [1:0] write_en_1_MUX_sel;
	input wire [1:0] write_en_2_MUX_sel;
	input wire [1:0] write_en_3_MUX_sel;
	input wire [1:0] data_array_0_datain_MUX_sel;
	input wire [1:0] data_array_1_datain_MUX_sel;
	input wire [1:0] data_array_2_datain_MUX_sel;
	input wire [1:0] data_array_3_datain_MUX_sel;
	input wire read_array_flag;
	wire [255:0] data_array_0_dataout;
	wire [255:0] data_array_1_dataout;
	wire [255:0] data_array_2_dataout;
	wire [255:0] data_array_3_dataout;
	reg [255:0] data_array_0_datain_MUX_out;
	reg [255:0] data_array_1_datain_MUX_out;
	reg [255:0] data_array_2_datain_MUX_out;
	reg [255:0] data_array_3_datain_MUX_out;
	reg [31:0] write_en_0_MUX_out;
	reg [31:0] write_en_1_MUX_out;
	reg [31:0] write_en_2_MUX_out;
	reg [31:0] write_en_3_MUX_out;
	wire [s_tag - 1:0] tag_array_0_dataout;
	wire [s_tag - 1:0] tag_array_1_dataout;
	wire [s_tag - 1:0] tag_array_2_dataout;
	wire [s_tag - 1:0] tag_array_3_dataout;
	assign pmem_address = {mem_address[31:5], 5'b00000};
	l2_array #(
		.s_index(s_index),
		.width(1)
	) v_array[num_ways - 1:0](
		.clk({clk, clk, clk, clk}),
		.rst({rst, rst, rst, rst}),
		.read({read_array_flag, read_array_flag, read_array_flag, read_array_flag}),
		.load({v_array_3_load, v_array_2_load, v_array_1_load, v_array_0_load}),
		.rindex({mem_address[7:5], mem_address[7:5], mem_address[7:5], mem_address[7:5]}),
		.windex({mem_address[7:5], mem_address[7:5], mem_address[7:5], mem_address[7:5]}),
		.datain({v_array_3_datain, v_array_2_datain, v_array_1_datain, v_array_0_datain}),
		.dataout({v_array_3_dataout, v_array_2_dataout, v_array_1_dataout, v_array_0_dataout})
	);
	l2_array #(
		.s_index(s_index),
		.width(s_tag)
	) tag_array[num_ways - 1:0](
		.clk({clk, clk, clk, clk}),
		.rst({rst, rst, rst, rst}),
		.read({read_array_flag, read_array_flag, read_array_flag, read_array_flag}),
		.load({tag_array_3_load, tag_array_2_load, tag_array_1_load, tag_array_0_load}),
		.rindex({mem_address[7:5], mem_address[7:5], mem_address[7:5], mem_address[7:5]}),
		.windex({mem_address[7:5], mem_address[7:5], mem_address[7:5], mem_address[7:5]}),
		.datain({mem_address[31:8], mem_address[31:8], mem_address[31:8], mem_address[31:8]}),
		.dataout({tag_array_3_dataout, tag_array_2_dataout, tag_array_1_dataout, tag_array_0_dataout})
	);
	l2_data_array #(
		.s_offset(s_offset),
		.s_index(s_index)
	) data_array[num_ways - 1:0](
		.clk({clk, clk, clk, clk}),
		.read({read_array_flag, read_array_flag, read_array_flag, read_array_flag}),
		.write_en({write_en_3_MUX_out, write_en_2_MUX_out, write_en_1_MUX_out, write_en_0_MUX_out}),
		.rindex({mem_address[7:5], mem_address[7:5], mem_address[7:5], mem_address[7:5]}),
		.windex({mem_address[7:5], mem_address[7:5], mem_address[7:5], mem_address[7:5]}),
		.datain({data_array_3_datain_MUX_out, data_array_2_datain_MUX_out, data_array_1_datain_MUX_out, data_array_0_datain_MUX_out}),
		.dataout({data_array_3_dataout, data_array_2_dataout, data_array_1_dataout, data_array_0_dataout})
	);
	l2_array #(
		.s_index(s_index),
		.width(3)
	) LRU_array(
		.clk(clk),
		.rst(rst),
		.read(read_array_flag),
		.load(LRU_array_load),
		.rindex(mem_address[7:5]),
		.windex(mem_address[7:5]),
		.datain(LRU_array_datain),
		.dataout(LRU_array_dataout)
	);
	always @(*) begin : WRITE_EN_0_MUX
		
		(* full_case, parallel_case *)
		case (write_en_0_MUX_sel)
			2'b00: write_en_0_MUX_out = 1'sb0;
			2'b10: write_en_0_MUX_out = 1'sb1;
			default: begin
				$display("%0d: %s:  %0t: Illegal MUX Select", 157, "D:\\software\\sv2v-Windows\\sv2v-Windows\\orig_files\\pipeline_i_cache\\p_i_cache_metadata_check.sv", $time);
				write_en_0_MUX_out = 1'sb0;
			end
		endcase
	end
	always @(*) begin : WRITE_EN_1_MUX
		
		(* full_case, parallel_case *)
		case (write_en_1_MUX_sel)
			2'b00: write_en_1_MUX_out = 1'sb0;
			2'b10: write_en_1_MUX_out = 1'sb1;
			default: begin
				$display("%0d: %s:  %0t: Illegal MUX Select", 172, "D:\\software\\sv2v-Windows\\sv2v-Windows\\orig_files\\pipeline_i_cache\\p_i_cache_metadata_check.sv", $time);
				write_en_1_MUX_out = 1'sb0;
			end
		endcase
	end
	always @(*) begin : WRITE_EN_2_MUX
		
		(* full_case, parallel_case *)
		case (write_en_2_MUX_sel)
			2'b00: write_en_2_MUX_out = 1'sb0;
			2'b10: write_en_2_MUX_out = 1'sb1;
			default: begin
				$display("%0d: %s:  %0t: Illegal MUX Select", 187, "D:\\software\\sv2v-Windows\\sv2v-Windows\\orig_files\\pipeline_i_cache\\p_i_cache_metadata_check.sv", $time);
				write_en_2_MUX_out = 1'sb0;
			end
		endcase
	end
	always @(*) begin : WRITE_EN_3_MUX
		
		(* full_case, parallel_case *)
		case (write_en_3_MUX_sel)
			2'b00: write_en_3_MUX_out = 1'sb0;
			2'b10: write_en_3_MUX_out = 1'sb1;
			default: begin
				$display("%0d: %s:  %0t: Illegal MUX Select", 202, "D:\\software\\sv2v-Windows\\sv2v-Windows\\orig_files\\pipeline_i_cache\\p_i_cache_metadata_check.sv", $time);
				write_en_3_MUX_out = 1'sb0;
			end
		endcase
	end
	always @(*) begin : data_array_0_datain_MUX
		
		(* full_case, parallel_case *)
		case (data_array_0_datain_MUX_sel)
			2'b00: data_array_0_datain_MUX_out = 1'sb0;
			2'b10: data_array_0_datain_MUX_out = pmem_rdata;
			default: begin
				$display("%0d: %s:  %0t: Illegal MUX Select", 218, "D:\\software\\sv2v-Windows\\sv2v-Windows\\orig_files\\pipeline_i_cache\\p_i_cache_metadata_check.sv", $time);
				data_array_0_datain_MUX_out = 1'sb0;
			end
		endcase
	end
	always @(*) begin : data_array_1_datain_MUX
		
		(* full_case, parallel_case *)
		case (data_array_1_datain_MUX_sel)
			2'b00: data_array_1_datain_MUX_out = 1'sb0;
			2'b10: data_array_1_datain_MUX_out = pmem_rdata;
			default: begin
				$display("%0d: %s:  %0t: Illegal MUX Select", 233, "D:\\software\\sv2v-Windows\\sv2v-Windows\\orig_files\\pipeline_i_cache\\p_i_cache_metadata_check.sv", $time);
				data_array_1_datain_MUX_out = 1'sb0;
			end
		endcase
	end
	always @(*) begin : data_array_2_datain_MUX
		
		(* full_case, parallel_case *)
		case (data_array_2_datain_MUX_sel)
			2'b00: data_array_2_datain_MUX_out = 1'sb0;
			2'b10: data_array_2_datain_MUX_out = pmem_rdata;
			default: begin
				$display("%0d: %s:  %0t: Illegal MUX Select", 248, "D:\\software\\sv2v-Windows\\sv2v-Windows\\orig_files\\pipeline_i_cache\\p_i_cache_metadata_check.sv", $time);
				data_array_2_datain_MUX_out = 1'sb0;
			end
		endcase
	end
	always @(*) begin : data_array_3_datain_MUX
		
		(* full_case, parallel_case *)
		case (data_array_3_datain_MUX_sel)
			2'b00: data_array_3_datain_MUX_out = 1'sb0;
			2'b10: data_array_3_datain_MUX_out = pmem_rdata;
			default: begin
				$display("%0d: %s:  %0t: Illegal MUX Select", 263, "D:\\software\\sv2v-Windows\\sv2v-Windows\\orig_files\\pipeline_i_cache\\p_i_cache_metadata_check.sv", $time);
				data_array_3_datain_MUX_out = 1'sb0;
			end
		endcase
	end
	always @(*) begin : HIT_MISS_DETERMINATION
		
		dataout = 1'sb0;
		hit = 1'b0;
		way_0_hit = 1'b0;
		way_1_hit = 1'b0;
		way_2_hit = 1'b0;
		way_3_hit = 1'b0;
		if (tag_array_0_dataout == prev_address[31:8]) begin
			if (v_array_0_dataout == 1'b1) begin
				way_0_hit = 1'b1;
				dataout = data_array_0_dataout;
			end
		end
		if (tag_array_1_dataout == prev_address[31:8]) begin
			if (v_array_1_dataout == 1'b1) begin
				way_1_hit = 1'b1;
				dataout = data_array_1_dataout;
			end
		end
		if (tag_array_2_dataout == prev_address[31:8]) begin
			if (v_array_2_dataout == 1'b1) begin
				way_2_hit = 1'b1;
				dataout = data_array_2_dataout;
			end
		end
		if (tag_array_3_dataout == prev_address[31:8]) begin
			if (v_array_3_dataout == 1'b1) begin
				way_3_hit = 1'b1;
				dataout = data_array_3_dataout;
			end
		end
		if ((((way_0_hit == 1'b1) || (way_1_hit == 1'b1)) || (way_2_hit == 1'b1)) || (way_3_hit == 1'b1))
			hit = 1'b1;
	end
	
endmodule
