
module tff(t,clk,clr,q,qcom);

	input t,clk,clr;
	output reg q,qcom;
	
	always @(posedge clk or negedge clr) begin
		if (clr == 0) begin
			q <= 0;
			qcom <= 1;
		end else if (t==0) begin
			q <= q;
			qcom <= qcom;
		end else if (t==1) begin
			q <= ~q;
			qcom <= ~qcom;
		end
	end
endmodule
		