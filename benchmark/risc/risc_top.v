module risc_top (
	clk,
	rst,
	pmem_resp,
	pmem_read,
	pmem_write,
	pmem_address,
	pmem_rdata,
	pmem_wdata
);
	input clk;
	input rst;
	input pmem_resp;
	output wire pmem_read;
	output wire pmem_write;
	output wire [31:0] pmem_address;
	input [63:0] pmem_rdata;
	output wire [63:0] pmem_wdata;
	wire instr_mem_resp;
	wire [31:0] instr_mem_rdata;
	wire data_mem_resp;
	wire [31:0] data_mem_rdata;
	wire instr_read;
	wire [31:0] instr_mem_address;
	wire data_read;
	wire data_write;
	wire [3:0] data_mbe;
	wire [31:0] data_mem_address;
	wire [31:0] data_mem_wdata;
	wire continue_i_cache;
	cpu cpu(
		.clk(clk),
		.rst(rst),
		.instr_read(instr_read),
		.instr_mem_address(instr_mem_address),
		.instr_mem_rdata(instr_mem_rdata),
		.instr_mem_resp(instr_mem_resp),
		.continue_i_cache(continue_i_cache),
		.data_read(data_read),
		.data_write(data_write),
		.data_mem_address(data_mem_address),
		.data_mem_rdata(data_mem_rdata),
		.data_mbe(data_mbe),
		.data_mem_wdata(data_mem_wdata),
		.data_mem_resp(data_mem_resp)
	);
	cache_sys cache_sys(
		.clk(clk),
		.rst(rst),
		.pmem_read(pmem_read),
		.pmem_write(pmem_write),
		.pmem_address(pmem_address),
		.pmem_wdata(pmem_wdata),
		.pmem_rdata(pmem_rdata),
		.pmem_resp(pmem_resp),
		.instr_read(instr_read),
		.instr_mem_address(instr_mem_address),
		.instr_mem_rdata(instr_mem_rdata),
		.instr_mem_resp(instr_mem_resp),
		.if_id_reg_load(continue_i_cache),
		.data_read(data_read),
		.data_write(data_write),
		.data_mem_address(data_mem_address),
		.data_mbe(data_mbe),
		.data_mem_wdata(data_mem_wdata),
		.data_mem_rdata(data_mem_rdata),
		.data_mem_resp(data_mem_resp)
	);
endmodule
