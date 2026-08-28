module ewb (
	clk,
	rst,
	data_i,
	addr_i,
	valid_i,
	full_o,
	tag_check,
	tag_i,
	hit_o,
	read_o,
	empty_o,
	data_o,
	addr_o,
	yumi_i,
	write_ewb_i,
	replace_i
);
	
	parameter width = 256;
	parameter index = 3;
	parameter tag = 24;
	parameter cap = 8;
	input wire clk;
	input wire rst;
	input wire [width - 1:0] data_i;
	input wire [31:0] addr_i;
	input wire valid_i;
	output wire full_o;
	input wire tag_check;
	input wire [26:0] tag_i;
	output reg hit_o;
	output reg [width - 1:0] read_o;
	output wire empty_o;
	output wire [width - 1:0] data_o;
	output wire [31:0] addr_o;
	input wire yumi_i;
	input wire write_ewb_i;
	input wire [width - 1:0] replace_i;
	reg [width - 1:0] queue_data [0:cap - 1];
	reg [31:0] queue_addr [0:cap - 1];
	reg queue_valid [0:cap - 1];
	reg [index - 1:0] read_ptr;
	reg [index - 1:0] write_ptr;
	wire [index - 1:0] read_ptr_next;
	wire [index - 1:0] write_ptr_next;
	reg [index:0] queue_counter;
	assign write_ptr_next = ({29'b00000000000000000000000000000, write_ptr} == (cap - 1) ? {index {1'sb0}} : write_ptr + 3'b001);
	assign read_ptr_next = ({29'b00000000000000000000000000000, read_ptr} == (cap - 1) ? {index {1'sb0}} : read_ptr + 3'b001);
	wire enqueue;
	wire dequeue;
	assign full_o = ({28'b0000000000000000000000000000, queue_counter} == cap ? 1'b1 : 1'b0);
	assign empty_o = (queue_counter == {(index >= 0 ? index + 1 : 1 - index) {1'sb0}} ? 1'b1 : 1'b0);
	assign enqueue = (valid_i == 1'b1) && (full_o == 1'b0);
	assign dequeue = (yumi_i == 1'b1) && (empty_o == 1'b0);
	always @(posedge clk)
		if (rst) begin
			read_ptr <= 1'sb0;
			write_ptr <= 1'sb0;
			queue_counter <= 1'sb0;
			begin : sv2v_autoblock_1
				reg signed [31:0] i;
				for (i = 0; i < cap; i = i + 1)
					begin
						queue_data[i] <= 1'sb0;
						queue_addr[i] <= 1'sb0;
						queue_valid[i] <= 1'sb0;
					end
			end
		end
		else begin
			case ({enqueue, dequeue})
				2'b01: begin : dequeue_case
					queue_valid[read_ptr] <= 1'b0;
					read_ptr <= read_ptr_next;
					queue_counter <= queue_counter - 4'b0001;
				end
				2'b10: begin : enqueue_case
					queue_data[write_ptr] <= data_i;
					queue_addr[write_ptr] <= addr_i;
					queue_valid[write_ptr] <= 1'b1;
					write_ptr <= write_ptr_next;
					queue_counter <= queue_counter + 4'b0001;
				end
				default:
					;
			endcase
			if (queue_addr[0][31:5] == tag_i) begin
				if (write_ewb_i == 1'b1) begin
					queue_data[0] <= replace_i;
					queue_valid[0] <= 1'b1;
				end
			end
			else if (queue_addr[1][31:5] == tag_i) begin
				if (write_ewb_i == 1'b1) begin
					queue_data[1] <= replace_i;
					queue_valid[1] <= 1'b1;
				end
			end
			else if (queue_addr[2][31:5] == tag_i) begin
				if (write_ewb_i == 1'b1) begin
					queue_data[2] <= replace_i;
					queue_valid[2] <= 1'b1;
				end
			end
			else if (queue_addr[3][31:5] == tag_i) begin
				if (write_ewb_i == 1'b1) begin
					queue_data[3] <= replace_i;
					queue_valid[3] <= 1'b1;
				end
			end
			else if (queue_addr[4][31:5] == tag_i) begin
				if (write_ewb_i == 1'b1) begin
					queue_data[4] <= replace_i;
					queue_valid[4] <= 1'b1;
				end
			end
			else if (queue_addr[5][31:5] == tag_i) begin
				if (write_ewb_i == 1'b1) begin
					queue_data[5] <= replace_i;
					queue_valid[5] <= 1'b1;
				end
			end
			else if (queue_addr[6][31:5] == tag_i) begin
				if (write_ewb_i == 1'b1) begin
					queue_data[6] <= replace_i;
					queue_valid[6] <= 1'b1;
				end
			end
			else if (queue_addr[7][31:5] == tag_i) begin
				if (write_ewb_i == 1'b1) begin
					queue_data[7] <= replace_i;
					queue_valid[7] <= 1'b1;
				end
			end
		end
	always @(*) begin
		
		hit_o = 1'b0;
		read_o = 1'sb0;
		if ((queue_addr[0][31:5] == tag_i) && (queue_valid[0] == 1'b1)) begin
			read_o = queue_data[0];
			hit_o = 1'b1;
		end
		else if ((queue_addr[1][31:5] == tag_i) && (queue_valid[1] == 1'b1)) begin
			read_o = queue_data[1];
			hit_o = 1'b1;
		end
		else if ((queue_addr[2][31:5] == tag_i) && (queue_valid[2] == 1'b1)) begin
			read_o = queue_data[2];
			hit_o = 1'b1;
		end
		else if ((queue_addr[3][31:5] == tag_i) && (queue_valid[3] == 1'b1)) begin
			read_o = queue_data[3];
			hit_o = 1'b1;
		end
		else if ((queue_addr[4][31:5] == tag_i) && (queue_valid[4] == 1'b1)) begin
			read_o = queue_data[4];
			hit_o = 1'b1;
		end
		else if ((queue_addr[5][31:5] == tag_i) && (queue_valid[5] == 1'b1)) begin
			read_o = queue_data[5];
			hit_o = 1'b1;
		end
		else if ((queue_addr[6][31:5] == tag_i) && (queue_valid[6] == 1'b1)) begin
			read_o = queue_data[6];
			hit_o = 1'b1;
		end
		else if ((queue_addr[7][31:5] == tag_i) && (queue_valid[7] == 1'b1)) begin
			read_o = queue_data[7];
			hit_o = 1'b1;
		end
	end
	assign data_o = queue_data[read_ptr];
	assign addr_o = queue_addr[read_ptr];
	
endmodule
