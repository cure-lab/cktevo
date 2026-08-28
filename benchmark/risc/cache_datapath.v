module cache_datapath (
	clk,
	rst,
	mem_byte_enable,
	mem_address,
	mem_wdata,
	mem_rdata,
	pmem_rdata,
	pmem_wdata,
	pmem_address,
	tag_load,
	valid_load,
	dirty_load,
	dirty_in,
	dirty_out,
	hit,
	writing
);
	
	input clk;
	input rst;
	input wire [31:0] mem_byte_enable;
	input wire [31:0] mem_address;
	input wire [255:0] mem_wdata;
	output reg [255:0] mem_rdata;
	input wire [255:0] pmem_rdata;
	output reg [255:0] pmem_wdata;
	output reg [31:0] pmem_address;
	input wire tag_load;
	input wire valid_load;
	input wire dirty_load;
	input wire dirty_in;
	output wire dirty_out;
	output reg hit;
	input wire [1:0] writing;
	reg [255:0] line_in;
	wire [255:0] line_out;
	reg [23:0] address_tag;
	wire [23:0] tag_out;
	reg [2:0] index;
	reg [31:0] mask;
	wire valid_out;
	always @(*) begin
		
		address_tag = mem_address[31:8];
		index = mem_address[7:5];
		hit = valid_out && (tag_out == address_tag);
		pmem_address = (dirty_out ? {tag_out, mem_address[7:0]} : mem_address);
		mem_rdata = line_out;
		pmem_wdata = line_out;
		case (writing)
			2'b00: begin
				mask = 32'hffffffff;
				line_in = pmem_rdata;
			end
			2'b01: begin
				mask = mem_byte_enable;
				line_in = mem_wdata;
			end
			default: begin
				mask = 32'b00000000000000000000000000000000;
				line_in = mem_wdata;
			end
		endcase
	end
	data_array DM_cache(
		.clk(clk),
		.rst(rst),
		.write_en(mask),
		.rindex(index),
		.windex(index),
		.datain(line_in),
		.dataout(line_out)
	);
	array #(.width(24)) tag(
		.clk(clk),
		.rst(rst),
		.load(tag_load),
		.rindex(index),
		.windex(index),
		.datain(address_tag),
		.dataout(tag_out)
	);
	array #(.width(1)) valid(
		.clk(clk),
		.rst(rst),
		.load(valid_load),
		.rindex(index),
		.windex(index),
		.datain(1'b1),
		.dataout(valid_out)
	);
	array #(.width(1)) dirty(
		.clk(clk),
		.rst(rst),
		.load(dirty_load),
		.rindex(index),
		.windex(index),
		.datain(dirty_in),
		.dataout(dirty_out)
	);
	
endmodule
