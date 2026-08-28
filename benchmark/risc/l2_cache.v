module l2_cache (
	clk,
	rst,
	mem_address,
	mem_rdata256,
	mem_wdata256,
	mem_read,
	mem_write,
	mem_resp,
	pmem_address,
	pmem_rdata,
	pmem_wdata,
	pmem_read,
	pmem_write,
	pmem_resp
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
	output reg [255:0] mem_rdata256;
	input wire [255:0] mem_wdata256;
	input wire mem_read;
	input wire mem_write;
	output wire mem_resp;
	output reg [31:0] pmem_address;
	input wire [255:0] pmem_rdata;
	output wire [255:0] pmem_wdata;
	output wire pmem_read;
	output wire pmem_write;
	input wire pmem_resp;
	wire [31:0] mem_byte_enable256;
	assign mem_byte_enable256 = 1'sb1;
	wire hit;
	wire way_0_hit;
	wire way_1_hit;
	wire way_2_hit;
	wire way_3_hit;
	wire v_array_0_dataout;
	wire v_array_1_dataout;
	wire v_array_2_dataout;
	wire v_array_3_dataout;
	wire d_array_0_dataout;
	wire d_array_1_dataout;
	wire d_array_2_dataout;
	wire d_array_3_dataout;
	wire [2:0] LRU_array_dataout;
	wire v_array_0_load;
	wire v_array_0_datain;
	wire v_array_1_load;
	wire v_array_1_datain;
	wire v_array_2_load;
	wire v_array_2_datain;
	wire v_array_3_load;
	wire v_array_3_datain;
	wire d_array_0_load;
	wire d_array_0_datain;
	wire d_array_1_load;
	wire d_array_1_datain;
	wire d_array_2_load;
	wire d_array_2_datain;
	wire d_array_3_load;
	wire d_array_3_datain;
	wire tag_array_0_load;
	wire tag_array_1_load;
	wire tag_array_2_load;
	wire tag_array_3_load;
	wire [31:0] datapath_pmem_address;
	wire [31:0] ewb_pmem_address;
	wire LRU_array_load;
	wire [2:0] LRU_array_datain;
	wire memory_buffer_register_load;
	wire [1:0] write_en_0_MUX_sel;
	wire [1:0] write_en_1_MUX_sel;
	wire [1:0] write_en_2_MUX_sel;
	wire [1:0] write_en_3_MUX_sel;
	wire [1:0] data_array_0_datain_MUX_sel;
	wire [1:0] data_array_1_datain_MUX_sel;
	wire [1:0] data_array_2_datain_MUX_sel;
	wire [1:0] data_array_3_datain_MUX_sel;
	wire [1:0] dataout_MUX_sel;
	wire pmem_address_MUX_sel;
	wire load_ewb;
	wire wb_ewb;
	wire tag_check;
	wire ewb_hit;
	wire ewb_full;
	wire [255:0] ewb_dataout;
	wire [255:0] datapath_dataout;
	wire ewb_empty;
	ewb ewb(
		.clk(clk),
		.rst(rst),
		.data_i(datapath_dataout),
		.addr_i(datapath_pmem_address),
		.tag_check(tag_check),
		.tag_i(mem_address[31:5]),
		.hit_o(ewb_hit),
		.read_o(ewb_dataout),
		.empty_o(ewb_empty),
		.valid_i(load_ewb),
		.data_o(pmem_wdata),
		.addr_o(ewb_pmem_address),
		.yumi_i(wb_ewb),
		.write_ewb_i(mem_write),
		.replace_i(mem_wdata256),
		.full_o(ewb_full)
	);
	always @(*) begin
		
		mem_rdata256 = datapath_dataout;
		if (hit == 1'b1)
			mem_rdata256 = datapath_dataout;
		else if (ewb_hit == 1'b1)
			mem_rdata256 = ewb_dataout;
	end
	always @(*) begin
		
		pmem_address = datapath_pmem_address;
		if (pmem_write == 1'b1)
			pmem_address = ewb_pmem_address;
	end
	l2_cache_control control(
		.clk(clk),
		.rst(rst),
		.mem_read(mem_read),
		.mem_write(mem_write),
		.mem_resp(mem_resp),
		.pmem_resp(pmem_resp),
		.pmem_read(pmem_read),
		.pmem_write(pmem_write),
		.tag_check(tag_check),
		.load_ewb(load_ewb),
		.wb_ewb(wb_ewb),
		.ewb_hit(ewb_hit),
		.ewb_empty(ewb_empty),
		.ewb_full(ewb_full),
		.hit(hit),
		.way_0_hit(way_0_hit),
		.way_1_hit(way_1_hit),
		.way_2_hit(way_2_hit),
		.way_3_hit(way_3_hit),
		.v_array_0_dataout(v_array_0_dataout),
		.v_array_1_dataout(v_array_1_dataout),
		.v_array_2_dataout(v_array_2_dataout),
		.v_array_3_dataout(v_array_3_dataout),
		.d_array_0_dataout(d_array_0_dataout),
		.d_array_1_dataout(d_array_1_dataout),
		.d_array_2_dataout(d_array_2_dataout),
		.d_array_3_dataout(d_array_3_dataout),
		.LRU_array_dataout(LRU_array_dataout),
		.v_array_0_load(v_array_0_load),
		.v_array_0_datain(v_array_0_datain),
		.v_array_1_load(v_array_1_load),
		.v_array_1_datain(v_array_1_datain),
		.v_array_2_load(v_array_2_load),
		.v_array_2_datain(v_array_2_datain),
		.v_array_3_load(v_array_3_load),
		.v_array_3_datain(v_array_3_datain),
		.d_array_0_load(d_array_0_load),
		.d_array_0_datain(d_array_0_datain),
		.d_array_1_load(d_array_1_load),
		.d_array_1_datain(d_array_1_datain),
		.d_array_2_load(d_array_2_load),
		.d_array_2_datain(d_array_2_datain),
		.d_array_3_load(d_array_3_load),
		.d_array_3_datain(d_array_3_datain),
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
		.dataout_MUX_sel(dataout_MUX_sel),
		.pmem_address_MUX_sel(pmem_address_MUX_sel)
	);
	l2_cache_datapath datapath(
		.mem_rdata256(datapath_dataout),
		.pmem_wdata(),
		.pmem_address(datapath_pmem_address),
		.clk(clk),
		.rst(rst),
		.mem_address(mem_address),
		.mem_byte_enable256(mem_byte_enable256),
		.mem_wdata256(mem_wdata256),
		.pmem_rdata(pmem_rdata),
		.hit(hit),
		.way_0_hit(way_0_hit),
		.way_1_hit(way_1_hit),
		.way_2_hit(way_2_hit),
		.way_3_hit(way_3_hit),
		.v_array_0_dataout(v_array_0_dataout),
		.v_array_1_dataout(v_array_1_dataout),
		.v_array_2_dataout(v_array_2_dataout),
		.v_array_3_dataout(v_array_3_dataout),
		.d_array_0_dataout(d_array_0_dataout),
		.d_array_1_dataout(d_array_1_dataout),
		.d_array_2_dataout(d_array_2_dataout),
		.d_array_3_dataout(d_array_3_dataout),
		.LRU_array_dataout(LRU_array_dataout),
		.v_array_0_load(v_array_0_load),
		.v_array_0_datain(v_array_0_datain),
		.v_array_1_load(v_array_1_load),
		.v_array_1_datain(v_array_1_datain),
		.v_array_2_load(v_array_2_load),
		.v_array_2_datain(v_array_2_datain),
		.v_array_3_load(v_array_3_load),
		.v_array_3_datain(v_array_3_datain),
		.d_array_0_load(d_array_0_load),
		.d_array_0_datain(d_array_0_datain),
		.d_array_1_load(d_array_1_load),
		.d_array_1_datain(d_array_1_datain),
		.d_array_2_load(d_array_2_load),
		.d_array_2_datain(d_array_2_datain),
		.d_array_3_load(d_array_3_load),
		.d_array_3_datain(d_array_3_datain),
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
		.dataout_MUX_sel(dataout_MUX_sel),
		.pmem_address_MUX_sel(pmem_address_MUX_sel)
	);
	
endmodule
