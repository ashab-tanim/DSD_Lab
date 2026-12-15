module mod10counter(clk, rst, q);
	input clk, rst;
	output [3:0] q;
	reg t = 1;
	wire clr, mod10_clr;
	wire [3:0] qbar;

	nand #1 (mod10_clr, q[3], q[1]);
	and(clr, rst, mod10_clr);

	tff t1(t, clk,     clr, q[0], qbar[0]);
	tff t2(t, qbar[0], clr, q[1], qbar[1]);
	tff t3(t, qbar[1], clr, q[2], qbar[2]);
	tff t4(t, qbar[2], clr, q[3], qbar[3]);
endmodule