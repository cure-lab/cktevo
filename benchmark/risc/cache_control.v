module cache_control (
	clk,
	rst,
	mem_read,
	mem_write,
	mem_resp,
	pmem_resp,
	pmem_read,
	pmem_write,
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
	input wire mem_read;
	input wire mem_write;
	output reg mem_resp;
	input wire pmem_resp;
	output reg pmem_read;
	output reg pmem_write;
	output reg tag_load;
	output reg valid_load;
	output reg dirty_load;
	output reg dirty_in;
	input wire dirty_out;
	input wire hit;
	output reg [1:0] writing;
	reg [31:0] state;
	reg [31:0] next_state;
	always @(*) begin : state_actions
		
		tag_load = 1'b0;
		valid_load = 1'b0;
		dirty_load = 1'b0;
		dirty_in = 1'b0;
		writing = 2'b11;
		mem_resp = 1'b0;
		pmem_write = 1'b0;
		pmem_read = 1'b0;
		case (state)
			32'd0:
				if (mem_read || mem_write) begin
					if (hit) begin
						mem_resp = 1'b1;
						if (mem_write) begin
							dirty_load = 1'b1;
							dirty_in = 1'b1;
							writing = 2'b01;
						end
					end
					else if (dirty_out)
						pmem_write = 1'b1;
				end
			32'd1: begin
				pmem_read = 1'b1;
				writing = 2'b00;
				if (pmem_resp) begin
					tag_load = 1'b1;
					valid_load = 1'b1;
				end
				dirty_load = 1'b1;
				dirty_in = 1'b0;
			end
		endcase
	end
	always @(*) begin : next_state_logic
		
		next_state = state;
		case (state)
			32'd0:
				if ((mem_read || mem_write) && !hit) begin
					if (dirty_out) begin
						if (pmem_resp)
							next_state = 32'd1;
					end
					else
						next_state = 32'd1;
				end
			32'd1:
				if (pmem_resp)
					next_state = 32'd0;
		endcase
	end
	always @(posedge clk) begin : next_state_assignment
		if (rst)
			state <= 32'd0;
		else
			state <= next_state;
	end
	
endmodule
