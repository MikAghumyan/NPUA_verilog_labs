`timescale 1ns/1ps

// One-hot encoder, not a priority encoder.
module encoder(
    input [7:0] Ain,
    output reg [2:0] Yout,
    input En
);
    always @(*) begin
        if (!En)
            Yout = 3'd0;
        else begin
            case (Ain)
                8'b00000001: Yout = 3'd0;
                8'b00000010: Yout = 3'd1;
                8'b00000100: Yout = 3'd2;
                8'b00001000: Yout = 3'd3;
                8'b00010000: Yout = 3'd4;
                8'b00100000: Yout = 3'd5;
                8'b01000000: Yout = 3'd6;
                8'b10000000: Yout = 3'd7;
                default: Yout = 3'd0;
            endcase
        end
    end
endmodule
