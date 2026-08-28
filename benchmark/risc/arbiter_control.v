module arbiter_control (
	clk,
	rst,
	i_pmem_resp,
	i_pmem_read,
	d_pmem_resp,
	d_pmem_read,
	d_pmem_write,
	a_pmem_resp,
	a_pmem_read,
	a_pmem_write,
	arbiter_address_MUX_sel
);
	
	input clk;
	input rst;
	output reg i_pmem_resp;
	input wire i_pmem_read;
	output reg d_pmem_resp;
	input wire d_pmem_read;
	input wire d_pmem_write;
	input wire a_pmem_resp;
	output reg a_pmem_read;
	output reg a_pmem_write;
	output reg arbiter_address_MUX_sel;
	reg [31:0] state;
	reg [31:0] next_state;
	task set_defaults;
		begin
			i_pmem_resp = 1'b0;
			d_pmem_resp = 1'b0;
			a_pmem_write = 1'b0;
			a_pmem_read = 1'b0;
			arbiter_address_MUX_sel = 1'b0;
		end
	endtask
	always @(*) begin : state_actions
		
		set_defaults;
		case (state)
			32'd0:
				;
			32'd1: begin
				arbiter_address_MUX_sel = 1'b0;
				if (d_pmem_read)
					a_pmem_read = 1'b1;
				else if (d_pmem_write)
					a_pmem_write = 1'b1;
				d_pmem_resp = a_pmem_resp;
			end
			32'd2: begin
				arbiter_address_MUX_sel = 1'b1;
				a_pmem_read = 1'b1;
				i_pmem_resp = a_pmem_resp;
			end
		endcase
	end
	always @(*) begin : next_state_logic
		
		next_state = state;
		case (state)
			32'd0:
				if (d_pmem_read || d_pmem_write)
					next_state = 32'd1;
				else if (i_pmem_read)
					next_state = 32'd2;
			32'd1:
				if (a_pmem_resp)
					next_state = 32'd0;
			32'd2:
				if (a_pmem_resp)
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
