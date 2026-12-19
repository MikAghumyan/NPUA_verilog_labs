`timescale 1ns/1ps

module alu(
    input [7:0] x,
    input [7:0] y,
    input [1:0] op,
    output reg [7:0] z
);

    always @(*) begin
        case (op)
            2'b00: z = x + y;
            2'b01: z = x - y;
            2'b10: z = x & y;
            2'b11: z = x | y;
            default: z = 8'd0;
        endcase
    end
endmodule
