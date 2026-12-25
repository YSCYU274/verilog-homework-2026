`timescale 1ns/1ps
// cd4017.v  十进制计数/分配器，Q0~Q9 依次输出高电平
module cd4017(clk, reset, inhibit, cout, q);
	input clk;		// 时钟，上升沿计数一次
	input reset;		// 高电平复位，回到 Q0
	input inhibit;		// 高电平禁止计数
	output cout;		// 进位输出，Q0~Q4 时为高电平
	output [9:0] q;		// 十个输出端，同一时刻只有一个为高电平
	reg [3:0] count;

	initial
		count = 4'd0;	// 上电从 Q0 开始

	always @(posedge clk or posedge reset)
	begin
		if(reset)
			count <= 4'd0;
		else if(!inhibit)
		begin
			if(count == 4'd9)
				count <= 4'd0;
			else
				count <= count + 1'b1;
		end
	end

	assign q = 10'b0000_0000_01 << count;
	assign cout = (count < 4'd5);
endmodule
