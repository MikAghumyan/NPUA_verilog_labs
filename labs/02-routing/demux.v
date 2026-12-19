`timescale 1ns/1ps

module demux(
    input signal,
    input [1:0] addr,
    output [3:0] out
);
    assign out = signal ? (4'b0001 << addr) : 4'b0000;
endmodule
