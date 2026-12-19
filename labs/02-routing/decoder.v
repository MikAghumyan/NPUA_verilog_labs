`timescale 1ns/1ps

module decoder(
    input [2:0] Ain,
    output [7:0] Yout,
    input En
);
    assign Yout = En ? (8'b00000001 << Ain) : 8'd0;
endmodule
