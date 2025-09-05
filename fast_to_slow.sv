module fast_to_slow #(parameter N = 12) (input fastclk, slowclk, input [(N-1):0] async_in, 
																					 output reg [(N-1):0] sync_out);
	
	reg [(N-1):0] rega, regb, regc;
	reg clkffa, clkffb;
	logic invertfastclk;
	wire clken;
	
	assign invertfastclk = ~(fastclk);
	assign clken = clkffb;
	assign sync_out = regc;
	
	//fast clock seq logic - synchronize it with slow clk
	always_ff @(posedge fastclk) begin
		rega <= async_in;
		if(clken) regb <= rega;
	end
	
	always_ff @(posedge invertfastclk) begin
		clkffa <= slowclk;
		clkffb <= clkffa;
	end
	
	//slow clock seq logic - output at slow clock rate
	always_ff @(posedge slowclk) begin
		regc <= regb;
	end

endmodule 