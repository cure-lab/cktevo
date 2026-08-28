module p_i_cache (
	clk,
	rst,
	pmem_resp,
	pmem_rdata,
	pmem_address,
	pmem_wdata,
	pmem_read,
	pmem_write,
	mem_read,
	mem_write,
	mem_byte_enable_cpu,
	mem_address,
	mem_wdata_cpu,
	if_id_reg_load,
	mem_resp,
	mem_rdata_cpu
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
	input wire pmem_resp;
	input wire [255:0] pmem_rdata;
	output wire [31:0] pmem_address;
	output wire [255:0] pmem_wdata;
	output wire pmem_read;
	output wire pmem_write;
	input wire mem_read;
	input wire mem_write;
	input wire [3:0] mem_byte_enable_cpu;
	input wire [31:0] mem_address;
	input wire [31:0] mem_wdata_cpu;
	input wire if_id_reg_load;
	output wire mem_resp;
	output wire [31:0] mem_rdata_cpu;
	assign pmem_write = 1'b0;
	assign pmem_wdata = 1'sb0;
	wire [255:0] mem_wdata;
	wire [255:0] mem_rdata;
	wire [31:0] mem_byte_enable;
	wire v_array_0_dataout;
	wire v_array_1_dataout;
	wire v_array_2_dataout;
	wire v_array_3_dataout;
	wire v_array_0_load;
	wire v_array_0_datain;
	wire v_array_1_load;
	wire v_array_1_datain;
	wire v_array_2_load;
	wire v_array_2_datain;
	wire v_array_3_load;
	wire v_array_3_datain;
	wire tag_array_0_load;
	wire tag_array_1_load;
	wire tag_array_2_load;
	wire tag_array_3_load;
	wire LRU_array_load;
	wire [2:0] LRU_array_datain;
	wire load_i_cache_reg;
	wire read_array_flag;
	wire [31:0] cache_pipeline_in;
	wire [31:0] cache_pipeline_out;
	wire [263:0] cache_pipeline_data;
	wire [1:0] write_en_0_MUX_sel;
	wire [1:0] write_en_1_MUX_sel;
	wire [1:0] write_en_2_MUX_sel;
	wire [1:0] write_en_3_MUX_sel;
	wire [1:0] data_array_0_datain_MUX_sel;
	wire [1:0] data_array_1_datain_MUX_sel;
	wire [1:0] data_array_2_datain_MUX_sel;
	wire [1:0] data_array_3_datain_MUX_sel;
	wire address_mux_sel;
	reg [31:0] address_MUX_out;
	p_i_cache_control control(
		.clk(clk),
		.rst(rst),
		.mem_read(mem_read),
		.mem_resp(mem_resp),
		.pmem_resp(pmem_resp),
		.pmem_read(pmem_read),
		.v_array_0_dataout(v_array_0_dataout),
		.v_array_1_dataout(v_array_1_dataout),
		.v_array_2_dataout(v_array_2_dataout),
		.v_array_3_dataout(v_array_3_dataout),
		.cache_pipeline_data(cache_pipeline_data),
		.v_array_0_load(v_array_0_load),
		.v_array_0_datain(v_array_0_datain),
		.v_array_1_load(v_array_1_load),
		.v_array_1_datain(v_array_1_datain),
		.v_array_2_load(v_array_2_load),
		.v_array_2_datain(v_array_2_datain),
		.v_array_3_load(v_array_3_load),
		.v_array_3_datain(v_array_3_datain),
		.tag_array_0_load(tag_array_0_load),
		.tag_array_1_load(tag_array_1_load),
		.tag_array_2_load(tag_array_2_load),
		.tag_array_3_load(tag_array_3_load),
		.LRU_array_load(LRU_array_load),
		.LRU_array_datain(LRU_array_datain),
		.write_en_0_MUX_sel(write_en_0_MUX_sel),
		.write_en_1_MUX_sel(write_en_1_MUX_sel),
		.write_en_2_MUX_sel(write_en_2_MUX_sel),
		.write_en_3_MUX_sel(write_en_3_MUX_sel),
		.data_array_0_datain_MUX_sel(data_array_0_datain_MUX_sel),
		.data_array_1_datain_MUX_sel(data_array_1_datain_MUX_sel),
		.data_array_2_datain_MUX_sel(data_array_2_datain_MUX_sel),
		.data_array_3_datain_MUX_sel(data_array_3_datain_MUX_sel),
		.load_i_cache_reg(load_i_cache_reg),
		.if_id_reg_load(if_id_reg_load),
		.read_array_flag(read_array_flag),
		.address_mux_sel(address_mux_sel)
	);
	assign cache_pipeline_in[31-:32] = mem_address;
	p_i_cache_metadata_check check(
		.clk(clk),
		.rst(rst),
		.mem_address(address_MUX_out),
		.pmem_rdata(pmem_rdata),
		.pmem_address(pmem_address),
		.hit(cache_pipeline_data[3]),
		.way_0_hit(cache_pipeline_data[7]),
		.way_1_hit(cache_pipeline_data[6]),
		.way_2_hit(cache_pipeline_data[5]),
		.way_3_hit(cache_pipeline_data[4]),
		.v_array_0_dataout(v_array_0_dataout),
		.v_array_1_dataout(v_array_1_dataout),
		.v_array_2_dataout(v_array_2_dataout),
		.v_array_3_dataout(v_array_3_dataout),
		.LRU_array_dataout(cache_pipeline_data[2-:3]),
		.v_array_0_load(v_array_0_load),
		.v_array_0_datain(v_array_0_datain),
		.v_array_1_load(v_array_1_load),
		.v_array_1_datain(v_array_1_datain),
		.v_array_2_load(v_array_2_load),
		.v_array_2_datain(v_array_2_datain),
		.v_array_3_load(v_array_3_load),
		.v_array_3_datain(v_array_3_datain),
		.tag_array_0_load(tag_array_0_load),
		.tag_array_1_load(tag_array_1_load),
		.tag_array_2_load(tag_array_2_load),
		.tag_array_3_load(tag_array_3_load),
		.LRU_array_load(LRU_array_load),
		.LRU_array_datain(LRU_array_datain),
		.write_en_0_MUX_sel(write_en_0_MUX_sel),
		.write_en_1_MUX_sel(write_en_1_MUX_sel),
		.write_en_2_MUX_sel(write_en_2_MUX_sel),
		.write_en_3_MUX_sel(write_en_3_MUX_sel),
		.data_array_0_datain_MUX_sel(data_array_0_datain_MUX_sel),
		.data_array_1_datain_MUX_sel(data_array_1_datain_MUX_sel),
		.data_array_2_datain_MUX_sel(data_array_2_datain_MUX_sel),
		.data_array_3_datain_MUX_sel(data_array_3_datain_MUX_sel),
		.prev_address(cache_pipeline_out[31-:32]),
		.read_array_flag(read_array_flag),
		.dataout(cache_pipeline_data[263-:256])
	);
	always @(*) begin : ADDRESSMUX
		
		address_MUX_out = mem_address;
		(* full_case, parallel_case *)
		case (address_mux_sel)
			1'b0: address_MUX_out = mem_address;
			1'b1: address_MUX_out = cache_pipeline_out[31-:32];
		endcase
	end
	p_i_cache_reg pipeline_reg(
		.clk(clk),
		.rst(rst),
		.load(load_i_cache_reg),
		.in(cache_pipeline_in),
		.out(cache_pipeline_out)
	);
	assign mem_rdata = cache_pipeline_data[263-:256];
	p_line_adapter bus(
		.mem_wdata_line(mem_wdata),
		.mem_rdata_line(mem_rdata),
		.mem_wdata(mem_wdata_cpu),
		.mem_rdata(mem_rdata_cpu),
		.mem_byte_enable(mem_byte_enable_cpu),
		.mem_byte_enable_line(mem_byte_enable),
		.address(cache_pipeline_out[31-:32])
	);
	
endmodule
