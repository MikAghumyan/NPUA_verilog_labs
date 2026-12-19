`timescale 1ns/1ps

module shift_register(
    input Rin,
    input [3:0] data,
    input load, clk, en, reset,
    output reg [3:0] q
);
    always @(posedge clk or negedge reset) begin
        if (!reset)
            q <= 4'd0;
        else if (load)
            q <= data;
        else if (en)
            q <= {Rin, q[3:1]};
    end
endmodule
