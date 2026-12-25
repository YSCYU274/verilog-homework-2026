`timescale 1ns/1ps
// cd4511.v  BCD 码转七段数码管显示译码器
module cd4511(A, B, C, D, a, b, c, d, e, f, g);
	input A, B, C, D;		// A 为最低位，D 为最高位，组成 4 位 BCD 码
	output reg a, b, c, d, e, f, g;	// 七段输出，高电平点亮对应段

	always @(A or B or C or D)
	begin
		case ({D, C, B, A})
			4'd0: {a, b, c, d, e, f, g} = 7'b1111110;
			4'd1: {a, b, c, d, e, f, g} = 7'b0110000;
			4'd2: {a, b, c, d, e, f, g} = 7'b1101101;
			4'd3: {a, b, c, d, e, f, g} = 7'b1111001;
			4'd4: {a, b, c, d, e, f, g} = 7'b0110011;
			4'd5: {a, b, c, d, e, f, g} = 7'b1011011;
			4'd6: {a, b, c, d, e, f, g} = 7'b1011111;
			4'd7: {a, b, c, d, e, f, g} = 7'b1110000;
			4'd8: {a, b, c, d, e, f, g} = 7'b1111111;
			4'd9: {a, b, c, d, e, f, g} = 7'b1111011;
			default: {a, b, c, d, e, f, g} = 7'b0000000;
		endcase
	end
endmodule
