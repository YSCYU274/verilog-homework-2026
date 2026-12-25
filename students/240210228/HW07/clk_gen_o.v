module clk_gen_o(zkb, zq, clk_in, restart, clk);
	input [7:0] zkb;
	input [8:0] zq;
	input clk_in, restart;
	output clk;
	reg [8:0] count;
	wire [15:0] t_high;
	initial count = 9'd0;
	assign t_high = (zq * zkb) / 16'd100;
	always @(posedge clk_in)
	begin
		if (restart || count >= zq - 1'b1)
			count <= 9'd0;
		else
			count <= count + 1'b1;
	end
	assign clk = (count < t_high);
endmodule
