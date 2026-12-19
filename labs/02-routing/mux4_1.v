`timescale 1ns/1ps

module mux4_1(
    input [3:0] in,
    input [1:0] a,
    output y
);
    assign y = in[a];
endmodule
