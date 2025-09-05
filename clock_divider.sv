module clock_divider(input inCLK, input reset, input [31:0]div_clk_count ,output outclk);
    
    logic [31:0] count = 32'b0;

    always_ff @(posedge inCLK) begin
    count <= count + 32'd1;

        if(~reset)begin     //generating no clock if reset is low
            count <= 32'd0;
            outclk <= 1'b0;
        end

        else if(count >= (div_clk_count - 1))begin  //generating a square wave when counter value meets specified clock division count
            count <= 32'd0;
            outclk <= ~outclk;
        end
    end
endmodule: clock_divider