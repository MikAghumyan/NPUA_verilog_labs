`timescale 1ns/1ps

module state_counter_dff (
    input  wire       clk,
    input  wire       rst_n,
    output reg  [2:0] q
);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            q <= 3'd0;
        end else begin
            case (q)
                3'd0: q <= 3'd3;
                3'd3: q <= 3'd1;
                3'd1: q <= 3'd6;
                3'd6: q <= 3'd2;
                3'd2: q <= 3'd4;
                3'd4: q <= 3'd5;
                3'd5: q <= 3'd7;
                3'd7: q <= 3'd0;
                default: q <= 3'd0;
            endcase
        end
    end
endmodule
