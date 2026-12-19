`timescale 1ns/1ps

module moore_cycle(clk, reset, st, out);
    input clk, reset;
    output reg [2:0] st;
    output reg out;
    reg [2:0] nst;

    localparam S0 = 3'd0, S1 = 3'd1, S2 = 3'd2, S3 = 3'd3,
               S4 = 3'd4, S5 = 3'd5, S6 = 3'd6, S7 = 3'd7;

    always @(posedge clk or posedge reset) begin
        if (reset)
            st <= S0;
        else
            st <= nst;
    end

    always @(*) begin
        case (st)
            S0: nst = S1;
            S1: nst = S5;
            S5: nst = S7;
            S7: nst = S4;
            S4: nst = S2;
            S2: nst = S3;
            S3: nst = S6;
            S6: nst = S0;
            default: nst = S0;
        endcase

        out = (st == S3);
    end
endmodule
