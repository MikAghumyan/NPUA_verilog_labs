`timescale 1ns/1ps

module moore_branch(clk, reset, x, st, out);
    input clk, reset, x;
    output reg [2:0] st;
    output reg out;
    reg [2:0] nst;
    localparam S0 = 3'd0, S1 = 3'd1, S2 = 3'd2, S3 = 3'd3,
               S4 = 3'd4, S5 = 3'd5, S6 = 3'd6, S7 = 3'd7;
    always @(posedge clk or negedge reset) begin
        if (!reset)
            st <= S0;
        else
            st <= nst;
    end

    always @(*) begin
        case (st)
            S0: nst = x ? S6 : S7;
            S1: nst = S0;
            S2: nst = x ? S4 : S5;
            S3: nst = S1;
            S4: nst = x ? S5 : S3;
            S5: nst = x ? S3 : S4;
            S6: nst = x ? S7 : S2;
            S7: nst = x ? S2 : S6;
            default: nst = S0;
        endcase
        out = (st == S0);
    end
endmodule
