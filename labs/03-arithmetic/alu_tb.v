`timescale 1ns/1ps

module alu_tb;
    reg [7:0] x, y;
    reg [1:0] op;
    wire [7:0] z;

    alu dut(x, y, op, z);

    task check(input [7:0] a, b, input [1:0] operation, input [7:0] expected);
        begin
            x = a;
            y = b;
            op = operation;
            #1;
            if (z !== expected)
                $fatal(1, "op=%b x=%h y=%h: got %h, expected %h", op, x, y, z, expected);
        end
    endtask

    initial begin
        if ($test$plusargs("waves")) begin
            $dumpfile("alu.vcd");
            $dumpvars(0, alu_tb);
        end

        check(1, 2, 0, 3);
        check(255, 1, 0, 0);  // Overflow wraps to eight bits.
        check(4, 3, 1, 1);
        check(6, 8, 1, 254);
        check(8'h5A, 8'h3C, 2, 8'h18);
        check(8'h5A, 8'h3C, 3, 8'h7E);
        $display("PASS alu");
        $finish(0);
    end
endmodule
