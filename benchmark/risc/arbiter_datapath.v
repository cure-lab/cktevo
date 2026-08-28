module arbiter_datapath (
	i_pmem_address,
	i_pmem_rdata,
	d_pmem_address,
	d_pmem_wdata,
	d_pmem_rdata,
	a_pmem_address,
	a_pmem_wdata,
	a_pmem_rdata,
	arbiter_address_MUX_sel
);
	
	input wire [31:0] i_pmem_address;
	output wire [255:0] i_pmem_rdata;
	input wire [31:0] d_pmem_address;
	input wire [255:0] d_pmem_wdata;
	output wire [255:0] d_pmem_rdata;
	output reg [31:0] a_pmem_address;
	output wire [255:0] a_pmem_wdata;
	input wire [255:0] a_pmem_rdata;
	input wire arbiter_address_MUX_sel;
	assign a_pmem_wdata = d_pmem_wdata;
	assign i_pmem_rdata = a_pmem_rdata;
	assign d_pmem_rdata = a_pmem_rdata;
	always @(*) begin : ARBITERADDRESSMUX
		
		a_pmem_address = 1'sb0;
		(* full_case, parallel_case *)
		case (arbiter_address_MUX_sel)
			1'b0: a_pmem_address = d_pmem_address;
			1'b1: a_pmem_address = i_pmem_address;
			default:
				;
		endcase
	end
	
endmodule
