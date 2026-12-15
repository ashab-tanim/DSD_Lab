module tst(clk, rst, q);
	input clk, rst;
	output reg [3:0] q;

	always @(posedge clk or negedge rst) begin
		if (!rst)
			q <= 4'b0000;
		else if (q == 4'b1001)
			q <= 4'b0000;
		else
			q <= q + 4'b0001;
	end
endmodule
