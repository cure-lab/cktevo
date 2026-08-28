module p_line_adapter (
	mem_wdata_line,
	mem_rdata_line,
	mem_wdata,
	mem_rdata,
	mem_byte_enable,
	mem_byte_enable_line,
	address
);
	output wire [255:0] mem_wdata_line;
	input wire [255:0] mem_rdata_line;
	input wire [31:0] mem_wdata;
	output wire [31:0] mem_rdata;
	input wire [3:0] mem_byte_enable;
	output wire [31:0] mem_byte_enable_line;
	input wire [31:0] address;
	assign mem_wdata_line = {8 {mem_wdata}};
	assign mem_rdata = mem_rdata_line[32 * address[4:2]+:32];
	assign mem_byte_enable_line = {28'h0000000, mem_byte_enable} << (address[4:2] * 4);
endmodule
