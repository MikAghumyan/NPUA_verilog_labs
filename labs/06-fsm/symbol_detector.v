`timescale 1ns/1ps

module symbol_detector(
    input clk, reset,
    input [1:0] in,
    output reg [1:0] out,
    output reg [2:0] state, next_state
);
    localparam S0 = 3'd0, S1 = 3'd1, S2 = 3'd2, S3 = 3'd3,
               S4 = 3'd4, S5 = 3'd5, S6 = 3'd6;
    localparam A = 2'b00, B = 2'b01, C = 2'b10;

    always @(posedge clk or negedge reset) begin
        if (!reset)
            state <= S0;
        else
            state <= next_state;
    end

    // S1..S6 represent A, AC, ACC, ACCA, ACCAB and AB.
    always @(*) begin
        next_state = S0;
        case (state)
            S0, S5, S6: if (in == A) next_state = S1;
            S1, S4: begin
                case (in)
                    A: next_state = S1;
                    B: next_state = (state == S4) ? S5 : S6;
                    C: next_state = S2;
                    default: next_state = S0;
                endcase
            end
            S2: begin
                if (in == A) next_state = S1;
                if (in == C) next_state = S3;
            end
            S3: if (in == A) next_state = S4;
            default: next_state = S0;
        endcase
    end

    always @(*) begin
        if (state == S5 && in == A)
            out = 2'd1;  // ACCABA
        else if ((state == S5 || state == S6) && in == C)
            out = 2'd2;  // ACCABC or ABC
        else
            out = 2'd0;
    end
endmodule
