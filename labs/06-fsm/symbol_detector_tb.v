`timescale 1ns/1ps

module symbol_detector_tb;
    reg clk = 0;
    reg reset;
    reg [1:0] in;
    wire [1:0] out;
    wire [2:0] state, next_state;
    localparam A = 2'd0, B = 2'd1, C = 2'd2;

    symbol_detector dut(clk, reset, in, out, state, next_state);

    always #5 clk = ~clk;

    task check(input [1:0] symbol, expected);
        begin
            in = symbol;
            #1;  // Check Mealy output before the rising edge.
            if (out !== expected)
                $fatal(1, "State %d, symbol %d: expected %d, got %d", state, in, expected, out);
            @(negedge clk);
        end
    endtask

    initial begin
        if ($test$plusargs("waves")) begin
            $dumpfile("symbol_detector.vcd");
            $dumpvars(0, symbol_detector_tb);
        end

        reset = 0;
        in = A;
        @(negedge clk);
        reset = 1;
        check(A, 0);
        check(C, 0);
        check(C, 0);
        check(A, 0);
        check(B, 0);
        check(A, 1);  // ACCABA
        check(B, 0);
        check(C, 2);  // ABC, reusing the last A
        check(A, 0);
        check(C, 0);
        check(C, 0);
        check(A, 0);
        check(B, 0);
        if (state !== 5) $fatal(1, "Expected ACCAB prefix");
        check(C, 2);  // ACCABC
        check(3, 0);
        $display("PASS symbol_detector");
        $finish(0);
    end
endmodule
