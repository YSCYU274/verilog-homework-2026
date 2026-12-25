`timescale 1ns/1ps
// clk_gen_o.v  方波发生器
// zkb: 占空比，单位为百分比
// zq : 周期，单位为输入时钟个数（本实验输入为 500Hz）
// zq=500 时周期 1 秒（1Hz），zq=250 时周期 0.5 秒（2Hz）
module clk_gen_o(zkb, zq, clk_in, restart, clk);
	input [7:0] zkb;
	input [8:0] zq;
	input clk_in;
	input restart;		// 高电平时计数清零，输出从高电平重新开始
	output clk;
	reg [8:0] count;
	wire [15:0] t_high;

	initial
		count = 9'd0;

	assign t_high = (zq * zkb) / 16'd100;

	always @(posedge clk_in)
	begin
		if(restart || count >= zq - 1'b1)
			count <= 9'd0;
		else
			count <= count + 1'b1;
	end

	assign clk = (count < t_high);
endmodule
