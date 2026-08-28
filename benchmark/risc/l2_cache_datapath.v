module l2_cache_datapath (
	clk,
	rst,
	mem_address,
	mem_byte_enable256,
	mem_wdata256,
	mem_rdata256,
	pmem_rdata,
	pmem_wdata,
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
	input wire [31:0] mem_byte_enable256;
	input wire [255:0] mem_wdata256;
	output wire [255:0] mem_rdata256;
	input wire [255:0] pmem_rdata;
	output wire [255:0] pmem_wdata;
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
	output wire d_array_0_dataout;
	output wire d_array_1_dataout;
	output wire d_array_2_dataout;
	output wire d_array_3_dataout;
	output wire [2:0] LRU_array_dataout;
	input wire v_array_0_load;
	input wire v_array_0_datain;
	input wire v_array_1_load;
	input wire v_array_1_datain;
	input wire v_array_2_load;
	input wire v_array_2_datain;
	input wire v_array_3_load;
	input wire v_array_3_datain;
	input wire d_array_0_load;
	input wire d_array_0_datain;
	input wire d_array_1_load;
	input wire d_array_1_datain;
	input wire d_array_2_load;
	input wire d_array_2_datain;
	input wire d_array_3_load;
	input wire d_array_3_datain;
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
	input wire [1:0] dataout_MUX_sel;
	input wire pmem_address_MUX_sel;
	reg [31:0] write_en_0_MUX_out;
	reg [31:0] write_en_1_MUX_out;
	reg [31:0] write_en_2_MUX_out;
	reg [31:0] write_en_3_MUX_out;
	reg [255:0] data_array_0_datain_MUX_out;
	reg [255:0] data_array_1_datain_MUX_out;
	reg [255:0] data_array_2_datain_MUX_out;
	reg [255:0] data_array_3_datain_MUX_out;
	wire [255:0] memory_buffer_register_out;
	wire [255:0] data_array_0_dataout;
	wire [255:0] data_array_1_dataout;
	wire [255:0] data_array_2_dataout;
	wire [255:0] data_array_3_dataout;
	reg [255:0] data_array_dataout_MUX_out;
	wire [s_tag - 1:0] tag_array_0_dataout;
	wire [s_tag - 1:0] tag_array_1_dataout;
	wire [s_tag - 1:0] tag_array_2_dataout;
	wire [s_tag - 1:0] tag_array_3_dataout;
	reg [s_tag - 1:0] tag_array_dataout_MUX_out;
	reg [31:0] pmem_address_MUX_out;
	assign memory_buffer_register_out = pmem_rdata;
	assign mem_rdata256 = data_array_dataout_MUX_out;
	assign pmem_wdata = data_array_dataout_MUX_out;
	assign pmem_address = pmem_address_MUX_out;
	l2_array #(
		.s_index(s_index),
		.width(1)
	) v_array[num_ways - 1:0](
		.clk({clk, clk, clk, clk}),
		.rst({rst, rst, rst, rst}),
		.read(4'b1111),
		.load({v_array_3_load, v_array_2_load, v_array_1_load, v_array_0_load}),
		.rindex({mem_address[7:5], mem_address[7:5], mem_address[7:5], mem_address[7:5]}),
		.windex({mem_address[7:5], mem_address[7:5], mem_address[7:5], mem_address[7:5]}),
		.datain({v_array_3_datain, v_array_2_datain, v_array_1_datain, v_array_0_datain}),
		.dataout({v_array_3_dataout, v_array_2_dataout, v_array_1_dataout, v_array_0_dataout})
	);
	l2_array #(
		.s_index(s_index),
		.width(1)
	) d_array[num_ways - 1:0](
		.clk({clk, clk, clk, clk}),
		.rst({rst, rst, rst, rst}),
		.read(4'b1111),
		.load({d_array_3_load, d_array_2_load, d_array_1_load, d_array_0_load}),
		.rindex({mem_address[7:5], mem_address[7:5], mem_address[7:5], mem_address[7:5]}),
		.windex({mem_address[7:5], mem_address[7:5], mem_address[7:5], mem_address[7:5]}),
		.datain({d_array_3_datain, d_array_2_datain, d_array_1_datain, d_array_0_datain}),
		.dataout({d_array_3_dataout, d_array_2_dataout, d_array_1_dataout, d_array_0_dataout})
	);
	l2_array #(
		.s_index(s_index),
		.width(s_tag)
	) tag_array[num_ways - 1:0](
		.clk({clk, clk, clk, clk}),
		.rst({rst, rst, rst, rst}),
		.read(4'b1111),
		.load({tag_array_3_load, tag_array_2_load, tag_array_1_load, tag_array_0_load}),
		.rindex({mem_address[7:5], mem_address[7:5], mem_address[7:5], mem_address[7:5]}),
		.windex({mem_address[7:5], mem_address[7:5], mem_address[7:5], mem_address[7:5]}),
		.datain({mem_address[31:8], mem_address[31:8], mem_address[31:8], mem_address[31:8]}),
		.dataout({tag_array_3_dataout, tag_array_2_dataout, tag_array_1_dataout, tag_array_0_dataout})
	);
	l2_array #(
		.s_index(s_index),
		.width(3)
	) LRU_array(
		.clk(clk),
		.rst(rst),
		.read(1'b1),
		.load(LRU_array_load),
		.rindex(mem_address[7:5]),
		.windex(mem_address[7:5]),
		.datain(LRU_array_datain),
		.dataout(LRU_array_dataout)
	);
	l2_data_array #(
		.s_offset(s_offset),
		.s_index(s_index)
	) data_array[num_ways - 1:0](
		.clk({clk, clk, clk, clk}),
		.read(4'b1111),
		.write_en({write_en_3_MUX_out, write_en_2_MUX_out, write_en_1_MUX_out, write_en_0_MUX_out}),
		.rindex({mem_address[7:5], mem_address[7:5], mem_address[7:5], mem_address[7:5]}),
		.windex({mem_address[7:5], mem_address[7:5], mem_address[7:5], mem_address[7:5]}),
		.datain({data_array_3_datain_MUX_out, data_array_2_datain_MUX_out, data_array_1_datain_MUX_out, data_array_0_datain_MUX_out}),
		.dataout({data_array_3_dataout, data_array_2_dataout, data_array_1_dataout, data_array_0_dataout})
	);
	always @(*) begin : WRITE_EN_0_MUX
		
		(* full_case, parallel_case *)
		case (write_en_0_MUX_sel)
			2'b00: write_en_0_MUX_out = 1'sb0;
			2'b01: write_en_0_MUX_out = mem_byte_enable256;
			2'b10: write_en_0_MUX_out = 1'sb1;
			default: begin
				$display("%0d: %s:  %0t: Illegal MUX Select", 246, "D:\\software\\sv2v-Windows\\sv2v-Windows\\orig_files\\l2_cache\\l2_cache_datapath.sv", $time);
				write_en_0_MUX_out = 1'sb0;
			end
		endcase
	end
	always @(*) begin : WRITE_EN_1_MUX
		
		(* full_case, parallel_case *)
		case (write_en_1_MUX_sel)
			2'b00: write_en_1_MUX_out = 1'sb0;
			2'b01: write_en_1_MUX_out = mem_byte_enable256;
			2'b10: write_en_1_MUX_out = 1'sb1;
			default: begin
				$display("%0d: %s:  %0t: Illegal MUX Select", 262, "D:\\software\\sv2v-Windows\\sv2v-Windows\\orig_files\\l2_cache\\l2_cache_datapath.sv", $time);
				write_en_1_MUX_out = 1'sb0;
			end
		endcase
	end
	always @(*) begin : WRITE_EN_2_MUX
		
		(* full_case, parallel_case *)
		case (write_en_2_MUX_sel)
			2'b00: write_en_2_MUX_out = 1'sb0;
			2'b01: write_en_2_MUX_out = mem_byte_enable256;
			2'b10: write_en_2_MUX_out = 1'sb1;
			default: begin
				$display("%0d: %s:  %0t: Illegal MUX Select", 278, "D:\\software\\sv2v-Windows\\sv2v-Windows\\orig_files\\l2_cache\\l2_cache_datapath.sv", $time);
				write_en_2_MUX_out = 1'sb0;
			end
		endcase
	end
	always @(*) begin : WRITE_EN_3_MUX
		
		(* full_case, parallel_case *)
		case (write_en_3_MUX_sel)
			2'b00: write_en_3_MUX_out = 1'sb0;
			2'b01: write_en_3_MUX_out = mem_byte_enable256;
			2'b10: write_en_3_MUX_out = 1'sb1;
			default: begin
				$display("%0d: %s:  %0t: Illegal MUX Select", 294, "D:\\software\\sv2v-Windows\\sv2v-Windows\\orig_files\\l2_cache\\l2_cache_datapath.sv", $time);
				write_en_3_MUX_out = 1'sb0;
			end
		endcase
	end
	always @(*) begin : data_array_0_datain_MUX
		
		(* full_case, parallel_case *)
		case (data_array_0_datain_MUX_sel)
			2'b00: data_array_0_datain_MUX_out = 1'sb0;
			2'b01: data_array_0_datain_MUX_out = mem_wdata256;
			2'b10: data_array_0_datain_MUX_out = memory_buffer_register_out;
			default: begin
				$display("%0d: %s:  %0t: Illegal MUX Select", 311, "D:\\software\\sv2v-Windows\\sv2v-Windows\\orig_files\\l2_cache\\l2_cache_datapath.sv", $time);
				data_array_0_datain_MUX_out = 1'sb0;
			end
		endcase
	end
	always @(*) begin : data_array_1_datain_MUX
		
		(* full_case, parallel_case *)
		case (data_array_1_datain_MUX_sel)
			2'b00: data_array_1_datain_MUX_out = 1'sb0;
			2'b01: data_array_1_datain_MUX_out = mem_wdata256;
			2'b10: data_array_1_datain_MUX_out = memory_buffer_register_out;
			default: begin
				$display("%0d: %s:  %0t: Illegal MUX Select", 327, "D:\\software\\sv2v-Windows\\sv2v-Windows\\orig_files\\l2_cache\\l2_cache_datapath.sv", $time);
				data_array_1_datain_MUX_out = 1'sb0;
			end
		endcase
	end
	always @(*) begin : data_array_2_datain_MUX
		
		(* full_case, parallel_case *)
		case (data_array_2_datain_MUX_sel)
			2'b00: data_array_2_datain_MUX_out = 1'sb0;
			2'b01: data_array_2_datain_MUX_out = mem_wdata256;
			2'b10: data_array_2_datain_MUX_out = memory_buffer_register_out;
			default: begin
				$display("%0d: %s:  %0t: Illegal MUX Select", 343, "D:\\software\\sv2v-Windows\\sv2v-Windows\\orig_files\\l2_cache\\l2_cache_datapath.sv", $time);
				data_array_2_datain_MUX_out = 1'sb0;
			end
		endcase
	end
	always @(*) begin : data_array_3_datain_MUX
		
		(* full_case, parallel_case *)
		case (data_array_3_datain_MUX_sel)
			2'b00: data_array_3_datain_MUX_out = 1'sb0;
			2'b01: data_array_3_datain_MUX_out = mem_wdata256;
			2'b10: data_array_3_datain_MUX_out = memory_buffer_register_out;
			default: begin
				$display("%0d: %s:  %0t: Illegal MUX Select", 359, "D:\\software\\sv2v-Windows\\sv2v-Windows\\orig_files\\l2_cache\\l2_cache_datapath.sv", $time);
				data_array_3_datain_MUX_out = 1'sb0;
			end
		endcase
	end
	always @(*) begin : DATA_ARRAY_DATAOUT_MUX
		
		(* full_case, parallel_case *)
		case (dataout_MUX_sel)
			2'b00: data_array_dataout_MUX_out = data_array_0_dataout;
			2'b01: data_array_dataout_MUX_out = data_array_1_dataout;
			2'b10: data_array_dataout_MUX_out = data_array_2_dataout;
			2'b11: data_array_dataout_MUX_out = data_array_3_dataout;
			default: begin
				$display("%0d: %s:  %0t: Illegal MUX Select", 377, "D:\\software\\sv2v-Windows\\sv2v-Windows\\orig_files\\l2_cache\\l2_cache_datapath.sv", $time);
				data_array_dataout_MUX_out = 1'sb0;
			end
		endcase
	end
	always @(*) begin : TAG_ARRAY_DATAOUT_MUX
		
		(* full_case, parallel_case *)
		case (dataout_MUX_sel)
			2'b00: tag_array_dataout_MUX_out = tag_array_0_dataout;
			2'b01: tag_array_dataout_MUX_out = tag_array_1_dataout;
			2'b10: tag_array_dataout_MUX_out = tag_array_2_dataout;
			2'b11: tag_array_dataout_MUX_out = tag_array_3_dataout;
			default: begin
				$display("%0d: %s:  %0t: Illegal MUX Select", 394, "D:\\software\\sv2v-Windows\\sv2v-Windows\\orig_files\\l2_cache\\l2_cache_datapath.sv", $time);
				tag_array_dataout_MUX_out = 1'sb0;
			end
		endcase
	end
	always @(*) begin : PMEM_ADDRESS_MUX
		
		(* full_case, parallel_case *)
		case (pmem_address_MUX_sel)
			1'b0: pmem_address_MUX_out = {mem_address[31:5], 5'b00000};
			1'b1: pmem_address_MUX_out = {tag_array_dataout_MUX_out, mem_address[7:5], 5'b00000};
			default: begin
				$display("%0d: %s:  %0t: Illegal MUX Select", 409, "D:\\software\\sv2v-Windows\\sv2v-Windows\\orig_files\\l2_cache\\l2_cache_datapath.sv", $time);
				pmem_address_MUX_out = 1'sb0;
			end
		endcase
	end
	always @(*) begin : HIT_MISS_DETERMINATION
		
		hit = 1'b0;
		way_0_hit = 1'b0;
		way_1_hit = 1'b0;
		way_2_hit = 1'b0;
		way_3_hit = 1'b0;
		if (tag_array_0_dataout == mem_address[31:8]) begin
			if (v_array_0_dataout == 1'b1)
				way_0_hit = 1'b1;
		end
		if (tag_array_1_dataout == mem_address[31:8]) begin
			if (v_array_1_dataout == 1'b1)
				way_1_hit = 1'b1;
		end
		if (tag_array_2_dataout == mem_address[31:8]) begin
			if (v_array_2_dataout == 1'b1)
				way_2_hit = 1'b1;
		end
		if (tag_array_3_dataout == mem_address[31:8]) begin
			if (v_array_3_dataout == 1'b1)
				way_3_hit = 1'b1;
		end
		if ((((way_0_hit == 1'b1) || (way_1_hit == 1'b1)) || (way_2_hit == 1'b1)) || (way_3_hit == 1'b1))
			hit = 1'b1;
	end
	
endmodule
