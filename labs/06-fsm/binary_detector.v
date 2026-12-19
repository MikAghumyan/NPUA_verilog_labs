`timescale 1ns/1ps

module binary_detector(clk, res, in, out, st);
    input clk, res, in;
    output reg out;
    output reg [2:0] st;
    reg [2:0] nst;
    localparam S0 = 3'd0, S1 = 3'd1, S2 = 3'd2, S3 = 3'd3,
               S4 = 3'd4, S5 = 3'd5, S6 = 3'd6;

    always @(posedge clk or negedge res) begin
        if (res == 0)
            st <= S0;
        else
            st <= nst;
    end

    always @(*) begin
        case (st)
            S0: nst = in ? S0 : S1;
            S1: nst = in ? S2 : S1;
            S2: nst = in ? S3 : S1;
            S3: nst = in ? S4 : S1;
            S4: nst = in ? S0 : S5;
            S5: nst = in ? S2 : S6;
            S6: nst = in ? S2 : S1;
            default: nst = S0;
        endcase
        out = (st == S6 && in == 1);
    end
endmodule
