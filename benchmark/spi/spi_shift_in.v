`include "spi_defines.v"
`include "timescale.v"

module spi_shift_in (clk, rst, go,
                  pos_edge, neg_edge, rx_negedge, 
                  tip, last, p_out, s_clk, s_in);

 	parameter Tp = 1;

	input                          clk;          // system clock
	input                          rst;          // reset
//	input [`SPI_ADC_CHAR_LEN_BITS-1:0] len;          // data len in bits (minus one)
	input                          go;           // start stansfer
	input                          pos_edge;     // recognize posedge of sclk
	input                          neg_edge;     // recognize negedge of sclk
	input                          rx_negedge;   // s_in is sampled on negative edge 
	output                         tip;          // transfer in progress
	output                         last;         // last bit
	output     [`SPI_ADC_CHAR-1:0] p_out;        // parallel out
	input						s_clk;			// serial clk
	input                          s_in;         // serial in
                                            
	reg                            tip;
                           
	reg     [`SPI_ADC_CHAR_LEN_BITS:0] cnt;          // data bit count
	reg        [`SPI_ADC_CHAR-1:0] data;         // shift register
	wire    [`SPI_ADC_CHAR_LEN_BITS:0] rx_bit_pos;   // next bit position
	wire                           rx_clk;       // rx clock enable
	wire [`SPI_ADC_CHAR_LEN_BITS-1:0] len;          // data len in bits (minus one)

	assign len = 'h20; //Fix LEN since that won't be changing, unless you only want to sample one channel
	assign p_out = data;

	//LSB last
	assign rx_bit_pos =	(rx_negedge ? cnt : cnt - {{`SPI_ADC_CHAR_LEN_BITS{1'b0}},1'b1});

	assign last = !(|cnt);

	assign rx_clk = (rx_negedge ? neg_edge : pos_edge) && (!last || s_clk);

	// Character bit counter
	always @(posedge clk or posedge rst)
	begin
		if(rst)
			cnt <= #Tp {`SPI_ADC_CHAR_LEN_BITS+1{1'b0}};
		else
		begin
			if(tip)
				cnt <= #Tp pos_edge ? (cnt - {{`SPI_ADC_CHAR_LEN_BITS{1'b0}}, 1'b1}) : cnt;
			else
				cnt <= #Tp !(|len) ? {1'b1, {`SPI_ADC_CHAR_LEN_BITS{1'b0}}} : {1'b0, len};
		end
	end
  
	// Transfer in progress
	always @(posedge clk or posedge rst)
	begin
		if(rst)
			tip <= #Tp 1'b0;
		else if(go && ~tip)
			tip <= #Tp 1'b1;
		else if(tip && last && pos_edge)
			tip <= #Tp 1'b0;
	end

	// Receiving bits from the line
	always @(posedge clk or posedge rst)
	begin
		if (rst)
			data   <= #Tp {`SPI_ADC_CHAR{1'b0}};
		else if (tip)
			data[rx_bit_pos[`SPI_ADC_CHAR_LEN_BITS-1:0]] <= #Tp rx_clk ? s_in : data[rx_bit_pos[`SPI_ADC_CHAR_LEN_BITS-1:0]];
	end

endmodule

