// Generates psuedo-random bit sequence
// sequence repeats after 31 values, m-sequence 2^5-1 = 31

module LFSR_5bit (
    clk,
    reset,
    lfsr
);
    input clk,reset;

    output logic [4:0] lfsr = 5'b00001;
    logic feedback;
    assign feedback = lfsr[0] ^ lfsr[2];

    always_ff @(posedge clk) begin
        if (reset) lfsr <= 5'b00001;
        
        else begin
            lfsr <= {feedback,lfsr[4:1]};
        end
    end

endmodule