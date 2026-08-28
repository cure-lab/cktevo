module cacheline_adaptor (
	clk,
	reset_n,
	line_i,
	line_o,
	address_i,
	read_i,
	write_i,
	resp_o,
	burst_i,
	burst_o,
	address_o,
	read_o,
	write_o,
	resp_i
);
	
	input clk;
	input reset_n;
	input wire [255:0] line_i;
	output reg [255:0] line_o;
	input wire [31:0] address_i;
	input read_i;
	input write_i;
	output reg resp_o;
	input wire [63:0] burst_i;
	output reg [63:0] burst_o;
	output wire [31:0] address_o;
	output reg read_o;
	output reg write_o;
	input resp_i;
	reg [255:0] buffer;
	reg [2:0] read_pos;
	assign address_o = address_i;
	reg [31:0] state;
	reg [31:0] next_state;
	always @(*) begin
		
		next_state = state;
		case (state)
			32'd0: begin
				if ((read_i == 1'b1) && (write_i == 1'b0))
					next_state = 32'd1;
				if ((read_i == 1'b0) && (write_i == 1'b1))
					next_state = 32'd7;
			end
			32'd1:
				if (resp_i == 1'b1)
					next_state = 32'd2;
			32'd2: next_state = 32'd3;
			32'd3: next_state = 32'd4;
			32'd4: next_state = 32'd6;
			32'd6: next_state = 32'd0;
			32'd7:
				if (resp_i == 1'b1)
					next_state = 32'd8;
			32'd8: next_state = 32'd9;
			32'd9: next_state = 32'd10;
			32'd10: next_state = 32'd12;
			32'd12: next_state = 32'd0;
		endcase
	end
	always @(*) begin
		
		case (state)
			32'd0: begin
				line_o = 1'sb0;
				resp_o = 1'b0;
				burst_o = 1'sb0;
				read_o = 1'b0;
				write_o = 1'b0;
				read_pos = 3'b111;
			end
			32'd1: begin
				line_o = 1'sb0;
				resp_o = 1'b0;
				burst_o = 1'sb0;
				read_o = 1'b1;
				write_o = 1'b0;
				read_pos = 3'b111;
			end
			32'd2: begin
				line_o = 1'sb0;
				resp_o = 1'b0;
				burst_o = 1'sb0;
				read_o = 1'b1;
				write_o = 1'b0;
				read_pos = 3'b000;
			end
			32'd3: begin
				line_o = 1'sb0;
				resp_o = 1'b0;
				burst_o = 1'sb0;
				read_o = 1'b1;
				write_o = 1'b0;
				read_pos = 3'b001;
			end
			32'd4: begin
				line_o = 1'sb0;
				resp_o = 1'b0;
				burst_o = 1'sb0;
				read_o = 1'b1;
				write_o = 1'b0;
				read_pos = 3'b010;
			end
			32'd6: begin
				line_o = buffer;
				resp_o = 1'b1;
				burst_o = 1'sb0;
				read_o = 1'b0;
				write_o = 1'b0;
				read_pos = 3'b111;
			end
			32'd7: begin
				line_o = 1'sb0;
				resp_o = 1'b0;
				burst_o = buffer[63:0];
				read_o = 1'b0;
				write_o = 1'b1;
				read_pos = 3'b111;
			end
			32'd8: begin
				line_o = 1'sb0;
				resp_o = 1'b0;
				burst_o = buffer[127:64];
				read_o = 1'b0;
				write_o = 1'b1;
				read_pos = 3'b111;
			end
			32'd9: begin
				line_o = 1'sb0;
				resp_o = 1'b0;
				burst_o = buffer[191:128];
				read_o = 1'b0;
				write_o = 1'b1;
				read_pos = 3'b111;
			end
			32'd10: begin
				line_o = 1'sb0;
				resp_o = 1'b0;
				burst_o = buffer[255:192];
				read_o = 1'b0;
				write_o = 1'b1;
				read_pos = 3'b111;
			end
			32'd12: begin
				line_o = 1'sb0;
				resp_o = 1'b1;
				burst_o = 1'sb0;
				read_o = 1'b0;
				write_o = 1'b0;
				read_pos = 3'b111;
			end
		endcase
	end
	always @(posedge clk)
		if (~reset_n) begin
			buffer <= 1'sb0;
			state <= 32'd0;
		end
		else begin
			state <= next_state;
			if ((state == 32'd1) && (resp_i == 1'b1))
				buffer[63:0] <= burst_i;
			else if (read_pos == 3'b000)
				buffer[127:64] <= burst_i;
			else if (read_pos == 3'b001)
				buffer[191:128] <= burst_i;
			else if (read_pos == 3'b010)
				buffer[255:192] <= burst_i;
			else if (state == 32'd7)
				buffer <= line_i;
		end
	
endmodule
