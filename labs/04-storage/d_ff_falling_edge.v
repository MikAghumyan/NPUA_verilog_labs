`timescale 1ns/1ps

module d_ff_falling_edge(
    input wire clk, s_n, r_n, d,
    output reg q,
    output wire q_n
);
    assign q_n = ~q;

    always @(negedge clk or negedge s_n or negedge r_n) begin
        // Original lab convention: r_n presets Q and s_n clears Q.
        case ({r_n, s_n})
            2'b01: q <= 1'b1;
            2'b10: q <= 1'b0;
            2'b11: q <= d;
            default: q <= 1'bx;
        endcase
    end
endmodule
