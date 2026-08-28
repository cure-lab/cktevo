module cache (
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
	mem_resp,
	mem_rdata_cpu
);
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
	output wire mem_resp;
	output wire [31:0] mem_rdata_cpu;
	wire tag_load;
	wire valid_load;
	wire dirty_load;
	wire dirty_in;
	wire dirty_out;
	wire hit;
	wire [1:0] writing;
	wire [255:0] mem_wdata;
	wire [255:0] mem_rdata;
	wire [31:0] mem_byte_enable;
	cache_control control(
		.clk(clk),
		.rst(rst),
		.mem_read(mem_read),
		.mem_write(mem_write),
		.mem_resp(mem_resp),
		.pmem_resp(pmem_resp),
		.pmem_read(pmem_read),
		.pmem_write(pmem_write),
		.tag_load(tag_load),
		.valid_load(valid_load),
		.dirty_load(dirty_load),
		.dirty_in(dirty_in),
		.dirty_out(dirty_out),
		.hit(hit),
		.writing(writing)
	);
	cache_datapath datapath(
		.clk(clk),
		.rst(rst),
		.mem_byte_enable(mem_byte_enable),
		.mem_address(mem_address),
		.mem_wdata(mem_wdata),
		.mem_rdata(mem_rdata),
		.pmem_rdata(pmem_rdata),
		.pmem_wdata(pmem_wdata),
		.pmem_address(pmem_address),
		.tag_load(tag_load),
		.valid_load(valid_load),
		.dirty_load(dirty_load),
		.dirty_in(dirty_in),
		.dirty_out(dirty_out),
		.hit(hit),
		.writing(writing)
	);
	line_adapter bus(
		.mem_wdata_line(mem_wdata),
		.mem_rdata_line(mem_rdata),
		.mem_wdata(mem_wdata_cpu),
		.mem_rdata(mem_rdata_cpu),
		.mem_byte_enable(mem_byte_enable_cpu),
		.mem_byte_enable_line(mem_byte_enable),
		.address(mem_address)
	);
endmodule
