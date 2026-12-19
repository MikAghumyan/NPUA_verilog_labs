`timescale 1ns/1ps

module gate (
    input  wire x1,
    input  wire x2,
    output wire y
);
    wire a, b;

    not (b, x1);
    and (a, x1, x2);
    or  (y, a, b);
endmodule
