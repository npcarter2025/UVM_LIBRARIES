(* zebu_model *)
module zebu_force_async_en_gen(toggle, force_edge);
	input toggle;
	output force_edge;
	reg q_temp;
	wire uclk, pos_temp, neg_temp;

	always@ (posedge uclk) begin
		q_temp = toggle;
	end

	assign pos_temp = (~q_temp) & (toggle);
	assign neg_temp = (q_temp) & (~toggle);
	assign force_edge = pos_temp | neg_temp;
endmodule
