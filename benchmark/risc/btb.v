module btb (
	clk,
	rst,
	read_address,
	write_address,
	load,
	in,
	out,
	read_hit
);
	
	parameter s_index = 3;
	input wire clk;
	input wire rst;
	input wire [31:0] read_address;
	input wire [31:0] write_address;
	input wire load;
	input wire [33:0] in;
	output reg [33:0] out;
	output reg read_hit;
	localparam s_tag = (32 - s_index) - 2;
	reg read_way_0_hit;
	reg read_way_1_hit;
	reg read_way_2_hit;
	reg read_way_3_hit;
	reg tag_array_0_load;
	reg tag_array_1_load;
	reg tag_array_2_load;
	reg tag_array_3_load;
	reg [s_tag - 1:0] tag_array_0_datain;
	reg [s_tag - 1:0] tag_array_1_datain;
	reg [s_tag - 1:0] tag_array_2_datain;
	reg [s_tag - 1:0] tag_array_3_datain;
	wire [s_tag - 1:0] tag_array_0_dataout;
	wire [s_tag - 1:0] tag_array_1_dataout;
	wire [s_tag - 1:0] tag_array_2_dataout;
	wire [s_tag - 1:0] tag_array_3_dataout;
	reg data_array_0_load;
	reg data_array_1_load;
	reg data_array_2_load;
	reg data_array_3_load;
	reg [33:0] data_array_0_datain;
	reg [33:0] data_array_1_datain;
	reg [33:0] data_array_2_datain;
	reg [33:0] data_array_3_datain;
	wire [33:0] data_array_0_dataout;
	wire [33:0] data_array_1_dataout;
	wire [33:0] data_array_2_dataout;
	wire [33:0] data_array_3_dataout;
	reg v_array_0_load;
	reg v_array_1_load;
	reg v_array_2_load;
	reg v_array_3_load;
	reg v_array_0_datain;
	reg v_array_1_datain;
	reg v_array_2_datain;
	reg v_array_3_datain;
	wire v_array_0_dataout;
	wire v_array_1_dataout;
	wire v_array_2_dataout;
	wire v_array_3_dataout;
	reg LRU_array_load;
	reg [2:0] LRU_array_datain_read_hit;
	reg [2:0] LRU_array_datain_write_miss;
	reg LRU_array_load_read_hit;
	reg LRU_array_load_write_miss;
	reg [2:0] LRU_array_datain;
	wire [2:0] LRU_array_dataout;
	btb_array #(
		.s_index(s_index),
		.width(s_tag)
	) tag_array_0(
		.clk(clk),
		.rst(rst),
		.load(tag_array_0_load),
		.rindex(read_address[s_index + 1:2]),
		.windex(write_address[s_index + 1:2]),
		.in(tag_array_0_datain),
		.out(tag_array_0_dataout)
	);
	btb_array #(
		.s_index(s_index),
		.width(s_tag)
	) tag_array_1(
		.clk(clk),
		.rst(rst),
		.load(tag_array_1_load),
		.rindex(read_address[s_index + 1:2]),
		.windex(write_address[s_index + 1:2]),
		.in(tag_array_1_datain),
		.out(tag_array_1_dataout)
	);
	btb_array #(
		.s_index(s_index),
		.width(s_tag)
	) tag_array_2(
		.clk(clk),
		.rst(rst),
		.load(tag_array_2_load),
		.rindex(read_address[s_index + 1:2]),
		.windex(write_address[s_index + 1:2]),
		.in(tag_array_2_datain),
		.out(tag_array_2_dataout)
	);
	btb_array #(
		.s_index(s_index),
		.width(s_tag)
	) tag_array_3(
		.clk(clk),
		.rst(rst),
		.load(tag_array_3_load),
		.rindex(read_address[s_index + 1:2]),
		.windex(write_address[s_index + 1:2]),
		.in(tag_array_3_datain),
		.out(tag_array_3_dataout)
	);
	btb_array #(
		.s_index(s_index),
		.width(34)
	) data_array_0(
		.clk(clk),
		.rst(rst),
		.load(data_array_0_load),
		.rindex(read_address[s_index + 1:2]),
		.windex(write_address[s_index + 1:2]),
		.in(data_array_0_datain),
		.out(data_array_0_dataout)
	);
	btb_array #(
		.s_index(s_index),
		.width(34)
	) data_array_1(
		.clk(clk),
		.rst(rst),
		.load(data_array_1_load),
		.rindex(read_address[s_index + 1:2]),
		.windex(write_address[s_index + 1:2]),
		.in(data_array_1_datain),
		.out(data_array_1_dataout)
	);
	btb_array #(
		.s_index(s_index),
		.width(34)
	) data_array_2(
		.clk(clk),
		.rst(rst),
		.load(data_array_2_load),
		.rindex(read_address[s_index + 1:2]),
		.windex(write_address[s_index + 1:2]),
		.in(data_array_2_datain),
		.out(data_array_2_dataout)
	);
	btb_array #(
		.s_index(s_index),
		.width(34)
	) data_array_3(
		.clk(clk),
		.rst(rst),
		.load(data_array_3_load),
		.rindex(read_address[s_index + 1:2]),
		.windex(write_address[s_index + 1:2]),
		.in(data_array_3_datain),
		.out(data_array_3_dataout)
	);
	btb_array #(
		.s_index(s_index),
		.width(1)
	) v_array_0(
		.clk(clk),
		.rst(rst),
		.load(v_array_0_load),
		.rindex(read_address[s_index + 1:2]),
		.windex(write_address[s_index + 1:2]),
		.in(v_array_0_datain),
		.out(v_array_0_dataout)
	);
	btb_array #(
		.s_index(s_index),
		.width(1)
	) v_array_1(
		.clk(clk),
		.rst(rst),
		.load(v_array_1_load),
		.rindex(read_address[s_index + 1:2]),
		.windex(write_address[s_index + 1:2]),
		.in(v_array_1_datain),
		.out(v_array_1_dataout)
	);
	btb_array #(
		.s_index(s_index),
		.width(1)
	) v_array_2(
		.clk(clk),
		.rst(rst),
		.load(v_array_2_load),
		.rindex(read_address[s_index + 1:2]),
		.windex(write_address[s_index + 1:2]),
		.in(v_array_2_datain),
		.out(v_array_2_dataout)
	);
	btb_array #(
		.s_index(s_index),
		.width(1)
	) v_array_3(
		.clk(clk),
		.rst(rst),
		.load(v_array_3_load),
		.rindex(read_address[s_index + 1:2]),
		.windex(write_address[s_index + 1:2]),
		.in(v_array_3_datain),
		.out(v_array_3_dataout)
	);
	btb_array #(
		.s_index(s_index),
		.width(3)
	) LRU_array(
		.clk(clk),
		.rst(rst),
		.load(LRU_array_load),
		.rindex(read_address[s_index + 1:2]),
		.windex(write_address[s_index + 1:2]),
		.in(LRU_array_datain),
		.out(LRU_array_dataout)
	);
	task allocate_way;
		input reg [1:0] way_idx;
		input reg [s_tag - 1:0] new_tag;
		input reg [33:0] data_in;
		if (way_idx == 2'b00) begin
			tag_array_0_datain = new_tag;
			tag_array_0_load = 1'b1;
			data_array_0_datain = data_in;
			data_array_0_load = 1'b1;
			v_array_0_datain = 1'b1;
			v_array_0_load = 1'b1;
		end
		else if (way_idx == 2'b01) begin
			tag_array_1_datain = new_tag;
			tag_array_1_load = 1'b1;
			data_array_1_datain = data_in;
			data_array_1_load = 1'b1;
			v_array_1_datain = 1'b1;
			v_array_1_load = 1'b1;
		end
		else if (way_idx == 2'b10) begin
			tag_array_2_datain = new_tag;
			tag_array_2_load = 1'b1;
			data_array_2_datain = data_in;
			data_array_2_load = 1'b1;
			v_array_2_datain = 1'b1;
			v_array_2_load = 1'b1;
		end
		else if (way_idx == 2'b11) begin
			tag_array_3_datain = new_tag;
			tag_array_3_load = 1'b1;
			data_array_3_datain = data_in;
			data_array_3_load = 1'b1;
			v_array_3_datain = 1'b1;
			v_array_3_load = 1'b1;
		end
	endtask
	task set_defaults_read;
		begin
			read_way_0_hit = 1'b0;
			read_way_1_hit = 1'b0;
			read_way_2_hit = 1'b0;
			read_way_3_hit = 1'b0;
			read_hit = 1'b0;
			out = 1'sb0;
			LRU_array_datain_read_hit = 1'sb0;
			LRU_array_load_read_hit = 1'b0;
		end
	endtask
	task set_defaults_write;
		begin
			tag_array_0_load = 1'b0;
			tag_array_1_load = 1'b0;
			tag_array_2_load = 1'b0;
			tag_array_3_load = 1'b0;
			tag_array_0_datain = 1'sb0;
			tag_array_1_datain = 1'sb0;
			tag_array_2_datain = 1'sb0;
			tag_array_3_datain = 1'sb0;
			data_array_0_load = 1'b0;
			data_array_1_load = 1'b0;
			data_array_2_load = 1'b0;
			data_array_3_load = 1'b0;
			data_array_0_datain = 1'sb0;
			data_array_1_datain = 1'sb0;
			data_array_2_datain = 1'sb0;
			data_array_3_datain = 1'sb0;
			v_array_0_load = 1'b0;
			v_array_1_load = 1'b0;
			v_array_2_load = 1'b0;
			v_array_3_load = 1'b0;
			v_array_0_datain = 1'sb0;
			v_array_1_datain = 1'sb0;
			v_array_2_datain = 1'sb0;
			v_array_3_datain = 1'sb0;
			LRU_array_datain_write_miss = 1'sb0;
			LRU_array_load_write_miss = 1'b0;
		end
	endtask
	always @(*) begin : READ_HIT_MISS_DETERMINATION
		
		set_defaults_read;
		if (tag_array_0_dataout == read_address[31:s_index + 2]) begin
			if (v_array_0_dataout == 1'b1) begin
				read_way_0_hit = 1'b1;
				out = data_array_0_dataout;
				LRU_array_datain_read_hit = {2'b00, LRU_array_dataout[0]};
				LRU_array_load_read_hit = 1'b1;
			end
		end
		else if (tag_array_1_dataout == read_address[31:s_index + 2]) begin
			if (v_array_1_dataout == 1'b1) begin
				read_way_1_hit = 1'b1;
				out = data_array_1_dataout;
				LRU_array_datain_read_hit = {2'b01, LRU_array_dataout[0]};
				LRU_array_load_read_hit = 1'b1;
			end
		end
		else if (tag_array_2_dataout == read_address[31:s_index + 2]) begin
			if (v_array_2_dataout == 1'b1) begin
				read_way_2_hit = 1'b1;
				out = data_array_2_dataout;
				LRU_array_datain_read_hit = {1'b1, LRU_array_dataout[1], 1'b0};
				LRU_array_load_read_hit = 1'b1;
			end
		end
		else if (tag_array_3_dataout == read_address[31:s_index + 2]) begin
			if (v_array_3_dataout == 1'b1) begin
				read_way_3_hit = 1'b1;
				out = data_array_3_dataout;
				LRU_array_datain_read_hit = {1'b1, LRU_array_dataout[1], 1'b1};
				LRU_array_load_read_hit = 1'b1;
			end
		end
		if (((read_way_0_hit || read_way_1_hit) || read_way_2_hit) || read_way_3_hit)
			read_hit = 1'b1;
	end
	always @(*) begin : WRITE_HIT_MISS_DETERMINATION
		
		set_defaults_write;
		if (load) begin
			if ((tag_array_0_dataout == write_address[31:s_index + 2]) && (v_array_0_dataout == 1'b1)) begin
				data_array_0_datain = in;
				data_array_0_load = 1'b1;
			end
			else if ((tag_array_1_dataout == write_address[31:s_index + 2]) && (v_array_1_dataout == 1'b1)) begin
				data_array_1_datain = in;
				data_array_1_load = 1'b1;
			end
			else if ((tag_array_2_dataout == write_address[31:s_index + 2]) && (v_array_2_dataout == 1'b1)) begin
				data_array_2_datain = in;
				data_array_2_load = 1'b1;
			end
			else if ((tag_array_3_dataout == write_address[31:s_index + 2]) && (v_array_3_dataout == 1'b1)) begin
				data_array_3_datain = in;
				data_array_3_load = 1'b1;
			end
			else if (v_array_0_dataout == 1'b0) begin
				allocate_way(2'b00, write_address[31:s_index + 2], in);
				LRU_array_datain_write_miss = {2'b00, LRU_array_dataout[0]};
				LRU_array_load_write_miss = 1'b1;
			end
			else if (v_array_1_dataout == 1'b0) begin
				allocate_way(2'b01, write_address[31:s_index + 2], in);
				LRU_array_datain_write_miss = {2'b01, LRU_array_dataout[0]};
				LRU_array_load_write_miss = 1'b1;
			end
			else if (v_array_2_dataout == 1'b0) begin
				allocate_way(2'b10, write_address[31:s_index + 2], in);
				LRU_array_datain_write_miss = {1'b1, LRU_array_dataout[1], 1'b0};
				LRU_array_load_write_miss = 1'b1;
			end
			else if (v_array_3_dataout == 1'b0) begin
				allocate_way(2'b11, write_address[31:s_index + 2], in);
				LRU_array_datain_write_miss = {1'b1, LRU_array_dataout[1], 1'b1};
				LRU_array_load_write_miss = 1'b1;
			end
			else if (LRU_array_dataout[2] == 1'b0) begin
				if (LRU_array_dataout[0] == 1'b0) begin
					allocate_way(2'b11, write_address[31:s_index + 2], in);
					LRU_array_datain_write_miss = {1'b1, LRU_array_dataout[1], 1'b1};
					LRU_array_load_write_miss = 1'b1;
				end
				else begin
					allocate_way(2'b10, write_address[31:s_index + 2], in);
					LRU_array_datain_write_miss = {1'b1, LRU_array_dataout[1], 1'b0};
					LRU_array_load_write_miss = 1'b1;
				end
			end
			else if (LRU_array_dataout[1] == 1'b0) begin
				allocate_way(2'b01, write_address[31:s_index + 2], in);
				LRU_array_datain_write_miss = {2'b01, LRU_array_dataout[0]};
				LRU_array_load_write_miss = 1'b1;
			end
			else begin
				allocate_way(2'b00, write_address[31:s_index + 2], in);
				LRU_array_datain_write_miss = {2'b00, LRU_array_dataout[0]};
				LRU_array_load_write_miss = 1'b1;
			end
		end
	end
	always @(*) begin
		
		if (read_hit) begin
			LRU_array_datain = LRU_array_datain_read_hit;
			LRU_array_load = LRU_array_load_read_hit;
		end
		else begin
			LRU_array_datain = LRU_array_datain_write_miss;
			LRU_array_load = LRU_array_load_write_miss;
		end
	end
	
endmodule
