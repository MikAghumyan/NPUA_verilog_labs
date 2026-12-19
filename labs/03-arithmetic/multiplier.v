`timescale 1ns/1ps

module multiplier(a, b, mul, clock, result, ready);
    parameter n = 6;

    input [n-1:0] a, b;
    input mul, clock;
    output reg [2*n-1:0] result;
    output reg ready;

    reg [n:0] rc;
    reg [n-1:0] ra, rb;

    always @(posedge mul) begin
        ra = a;
        rb = b;
        rc = 0;
        ready = 0;

        repeat (n) begin
            @(posedge clock);
            if (rb[0])
                rc = rc + ra;

            rb = {rc[0], rb[n-1:1]};
            rc = rc >> 1;
        end

        result = {rc[n-1:0], rb};
        ready = 1;
    end
endmodule
