`timescale 1ns/1ps

module f1(
    input x1,
    input x2,
    input x3,
    input x4,
    output y
);
    wire not_x1, not_x2, not_x3, not_x4;
    not (not_x1, x1);
    not (not_x2, x2);
    not (not_x3, x3);
    not (not_x4, x4);

    wire t1, t2, t3, t4, t5;
    and (t1, not_x1, not_x3, not_x4);
    and (t2, x2, not_x3, not_x4);
    and (t3, not_x1, x2, not_x4);
    and (t4, x1, not_x2, x4);
    and (t5, x1, x3, x4);

    or (y, t1, t2, t3, t4, t5);
endmodule

module f1_behavioral(
    input x1,
    input x2,
    input x3,
    input x4,
    output reg y
);
    always @(*) begin
        case ({x1, x2, x3, x4})
            4'b0000: y = 1;
            4'b0001: y = 0;
            4'b0010: y = 0;
            4'b0100: y = 1;
            4'b0110: y = 1;
            4'b0111: y = 0;
            4'b1000: y = 0;
            4'b1001: y = 1;
            4'b1011: y = 1;
            4'b1100: y = 1;
            4'b1101: y = 0;
            4'b1110: y = 0;
            4'b1111: y = 1;
            // Inputs 3, 5 and 10 are unspecified in the truth table.
            default: y = 1'bx;
        endcase
    end
endmodule

module f1_dataflow(
    input x1,
    input x2,
    input x3,
    input x4,
    output wire y
);
    assign y = (~x1 & ~x3 & ~x4) |
        ( x2 & ~x3 & ~x4) |
        (~x1 &  x2 & ~x4) |
        ( x1 & ~x2 &  x4) |
        ( x1 &  x3 &  x4);
endmodule
