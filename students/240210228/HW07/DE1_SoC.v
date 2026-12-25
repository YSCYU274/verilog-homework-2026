module DE1_SoC(CLOCK_500Hz, KEY_N, LEDR, HEX0_N);
	input CLOCK_500Hz;
	input [3:0] KEY_N;
	output [9:0] LEDR;
	output [6:0] HEX0_N;
	reg [3:0] key_buf;
	wire press, cout, clk_1hz, clk_2hz;
	wire [9:0] q;
	wire a, b, c, d, e, f, g;
	initial key_buf = 4'b0000;
	always @(posedge CLOCK_500Hz)
		key_buf <= {key_buf[2:0], ~KEY_N[0]};
	assign press = (key_buf == 4'b0111);
	cd4017 u_cd4017(CLOCK_500Hz, q[3], ~press, cout, q);
	cd4511 u_cd4511(q[1], q[2], 1'b0, 1'b0, a, b, c, d, e, f, g);
	clk_gen_o u_clk_1hz(8'd50, 9'd500, CLOCK_500Hz, press, clk_1hz);
	clk_gen_o u_clk_2hz(8'd50, 9'd250, CLOCK_500Hz, press, clk_2hz);
	assign HEX0_N = ~{g, f, e, d, c, b, a};
	assign LEDR = {9'b0, (q[1] & clk_1hz) | (q[2] & clk_2hz)};
endmodule
