`timescale 1ns/1ps

module full_adder1(input n1, n2, Cn,
                  output reg sum, carry);
    always @(*)
        case ({n1, n2, Cn})
            3'b000: {sum, carry} = 2'b00;
            3'b001: {sum, carry} = 2'b10;
            3'b010: {sum, carry} = 2'b10;
            3'b011: {sum, carry} = 2'b01;
            3'b100: {sum, carry} = 2'b10;
            3'b101: {sum, carry} = 2'b01;
            3'b110: {sum, carry} = 2'b01;
            3'b111: {sum, carry} = 2'b11;
            default: {sum, carry} = 2'b00;
        endcase
endmodule

module adder_4bit(
    input [3:0] A,
    input [3:0] B,
    input Cin,
    output [3:0] sum,
    output Cout
);
    wire t1, t2, t3;
    full_adder1 f1(A[0], B[0], Cin, sum[0], t1);
    full_adder1 f2(A[1], B[1], t1, sum[1], t2);
    full_adder1 f3(A[2], B[2], t2, sum[2], t3);
    full_adder1 f4(A[3], B[3], t3, sum[3], Cout);
endmodule
