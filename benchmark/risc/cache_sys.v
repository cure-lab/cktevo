module cache_sys (
	clk,
	rst,
	pmem_read,
	pmem_write,
	pmem_address,
	pmem_wdata,
	pmem_rdata,
	pmem_resp,
	instr_read,
	instr_mem_address,
	instr_mem_rdata,
	instr_mem_resp,
	if_id_reg_load,
	data_read,
	data_write,
	data_mem_address,
	data_mbe,
	data_mem_wdata,
	data_mem_rdata,
	data_mem_resp
);
	input clk;
	input rst;
	output wire pmem_read;
	output wire pmem_write;
	output wire [31:0] pmem_address;
	output wire [63:0] pmem_wdata;
	input [63:0] pmem_rdata;
	input wire pmem_resp;
	input wire instr_read;
	input wire [31:0] instr_mem_address;
	output wire [31:0] instr_mem_rdata;
	output wire instr_mem_resp;
	input wire if_id_reg_load;
	input wire data_read;
	input wire data_write;
	input wire [31:0] data_mem_address;
	input wire [3:0] data_mbe;
	input wire [31:0] data_mem_wdata;
	output wire [31:0] data_mem_rdata;
	output wire data_mem_resp;
	wire [31:0] a_pmem_address;
	wire [31:0] cla_pmem_address;
	wire i_pmem_resp;
	wire [255:0] i_pmem_rdata;
	wire [31:0] i_pmem_address;
	wire i_pmem_read;
	wire d_pmem_resp;
	wire [255:0] d_pmem_rdata;
	wire [31:0] d_pmem_address;
	wire [255:0] d_pmem_wdata;
	wire d_pmem_read;
	wire d_pmem_write;
	wire arbiter_address_MUX_sel;
	wire a_pmem_resp;
	wire [255:0] a_pmem_rdata;
	wire [255:0] a_pmem_wdata;
	wire a_pmem_read;
	wire a_pmem_write;
	wire cla_pmem_resp;
	wire [255:0] cla_pmem_rdata;
	wire [255:0] cla_pmem_wdata;
	wire cla_pmem_read;
	wire cla_pmem_write;
	localparam rv32i_types_perf_counter_width = 32;
	wire [31:0] num_l2_request;
	wire num_l2_request_overflow;
	p_i_cache i_cache(
		.clk(clk),
		.rst(rst),
		.pmem_resp(i_pmem_resp),
		.pmem_rdata(i_pmem_rdata),
		.pmem_address(i_pmem_address),
		.pmem_wdata(),
		.pmem_read(i_pmem_read),
		.pmem_write(),
		.mem_read(instr_read),
		.mem_write(1'b0),
		.mem_byte_enable_cpu(4'b0000),
		.mem_address(instr_mem_address),
		.mem_wdata_cpu(32'b00000000000000000000000000000000),
		.mem_resp(instr_mem_resp),
		.mem_rdata_cpu(instr_mem_rdata),
		.if_id_reg_load(if_id_reg_load)
	);
	perf_counter #(.width(rv32i_types_perf_counter_width)) l2total(
		.clk(a_pmem_read || a_pmem_write),
		.rst(rst),
		.count(1'b1),
		.overflow(num_l2_request_overflow),
		.out(num_l2_request)
	);
	cache d_cache(
		.clk(clk),
		.rst(rst),
		.pmem_resp(d_pmem_resp),
		.pmem_rdata(d_pmem_rdata),
		.pmem_address(d_pmem_address),
		.pmem_wdata(d_pmem_wdata),
		.pmem_read(d_pmem_read),
		.pmem_write(d_pmem_write),
		.mem_read(data_read),
		.mem_write(data_write),
		.mem_byte_enable_cpu(data_mbe),
		.mem_address(data_mem_address),
		.mem_wdata_cpu(data_mem_wdata),
		.mem_resp(data_mem_resp),
		.mem_rdata_cpu(data_mem_rdata)
	);
	arbiter_datapath arbiter_datapath(
		.i_pmem_address(i_pmem_address),
		.i_pmem_rdata(i_pmem_rdata),
		.d_pmem_address(d_pmem_address),
		.d_pmem_wdata(d_pmem_wdata),
		.d_pmem_rdata(d_pmem_rdata),
		.a_pmem_address(a_pmem_address),
		.a_pmem_wdata(a_pmem_wdata),
		.a_pmem_rdata(a_pmem_rdata),
		.arbiter_address_MUX_sel(arbiter_address_MUX_sel)
	);
	arbiter_control arbiter_control(
		.clk(clk),
		.rst(rst),
		.i_pmem_resp(i_pmem_resp),
		.i_pmem_read(i_pmem_read),
		.d_pmem_resp(d_pmem_resp),
		.d_pmem_read(d_pmem_read),
		.d_pmem_write(d_pmem_write),
		.a_pmem_resp(a_pmem_resp),
		.a_pmem_read(a_pmem_read),
		.a_pmem_write(a_pmem_write),
		.arbiter_address_MUX_sel(arbiter_address_MUX_sel)
	);
	l2_cache l2_cache(
		.clk(clk),
		.rst(rst),
		.mem_address(a_pmem_address),
		.mem_rdata256(a_pmem_rdata),
		.mem_wdata256(a_pmem_wdata),
		.mem_read(a_pmem_read),
		.mem_write(a_pmem_write),
		.mem_resp(a_pmem_resp),
		.pmem_address(cla_pmem_address),
		.pmem_rdata(cla_pmem_rdata),
		.pmem_wdata(cla_pmem_wdata),
		.pmem_read(cla_pmem_read),
		.pmem_write(cla_pmem_write),
		.pmem_resp(cla_pmem_resp)
	);
	cacheline_adaptor cacheline_adaptor(
		.clk(clk),
		.reset_n(~rst),
		.line_i(cla_pmem_wdata),
		.line_o(cla_pmem_rdata),
		.address_i(cla_pmem_address),
		.read_i(cla_pmem_read),
		.write_i(cla_pmem_write),
		.resp_o(cla_pmem_resp),
		.burst_i(pmem_rdata),
		.burst_o(pmem_wdata),
		.address_o(pmem_address),
		.read_o(pmem_read),
		.write_o(pmem_write),
		.resp_i(pmem_resp)
	);
endmodule
