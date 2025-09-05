module slow_to_fast #(parameter N = 12) (input slowclk, fastclk, input [(N-1):0] async_in, output reg [(N-1):0] sync_out);
	
	reg [(N-1):0] rega, regb, regc;
	reg clkffa, clkffb;
	logic invertfastclk;
	wire clken;
	
	assign sync_out = regc;
	assign invertfastclk = ~(fastclk);
	assign clken = clkffb;
	
	//sequential logic for data ffs
	always_ff @(posedge slowclk) begin
		rega <= async_in;
	end
	
	always_ff @(posedge fastclk) begin
		regc <= regb;
		if(clken) regb <= rega;
	end
	
	//sequential logic for clock enable
	always_ff @(posedge invertfastclk) begin
		clkffa <= slowclk;
		clkffb <= clkffa;
	end

endmodule 