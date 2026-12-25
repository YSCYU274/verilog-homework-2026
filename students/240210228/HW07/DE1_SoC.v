`timescale 1ns/1ps
// DE1_SoC.v  HW07 顶层
// 上电数码管显示 0，LED 不亮
// 按一下 KEY0 显示 1，LED 以 1Hz 闪烁
// 再按一下显示 2，LED 以 2Hz 闪烁，再按一下回到 0
module DE1_SoC(CLOCK_500Hz, KEY_N, LEDR, HEX0_N);
	input CLOCK_500Hz;
	input [3:0] KEY_N;		// 按键，低电平有效，只用 KEY0
	output [9:0] LEDR;		// 只用 LEDR0
	output [6:0] HEX0_N;		// 数码管，低电平点亮
	reg [3:0] key_buf;
	wire press;
	wire cout;
	wire [9:0] q;
	wire clk_1hz;
	wire clk_2hz;
	wire a, b, c, d, e, f, g;

	initial
		key_buf = 4'b0000;

	// 每 2ms 采样一次按键，连续采样到按下才产生一次 press 脉冲
	// 按住不放也只算一次，松开后才能再次触发
	always @(posedge CLOCK_500Hz)
		key_buf <= {key_buf[2:0], ~KEY_N[0]};
	assign press = (key_buf == 4'b0111);

	// cd4017 计数：平时 inhibit 为高电平禁止计数，按键时放行一次
	// 计到 Q3 时立即复位，状态在 Q0、Q1、Q2 之间循环
	cd4017 u_cd4017(CLOCK_500Hz, q[3], ~press, cout, q);

	// Q1、Q2 分别对应 BCD 码的最低位和次低位，显示 0、1、2
	cd4511 u_cd4511(q[1], q[2], 1'b0, 1'b0, a, b, c, d, e, f, g);
	assign HEX0_N = ~{g, f, e, d, c, b, a};

	// 占空比 50%，周期分别为 500 个和 250 个 500Hz 时钟
	// 按键时 restart 清零，LED 从亮开始闪
	clk_gen_o u_clk_1hz(8'd50, 9'd500, CLOCK_500Hz, press, clk_1hz);
	clk_gen_o u_clk_2hz(8'd50, 9'd250, CLOCK_500Hz, press, clk_2hz);

	// 显示 0 时 LED 不亮，显示 1 时 1Hz 闪烁，显示 2 时 2Hz 闪烁
	assign LEDR = {9'b000000000, (q[1] & clk_1hz) | (q[2] & clk_2hz)};
endmodule
