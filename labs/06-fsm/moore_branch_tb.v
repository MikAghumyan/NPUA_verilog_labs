`timescale 1ns/1ps

module moore_branch_tb;
    reg clk = 0;
    reg reset, x;
    wire [2:0] state;
    wire out;

    moore_branch dut(clk, reset, x, state, out);

    always #5 clk = ~clk;

    task check(input value, input [2:0] expected);
        begin
            x = value;
            @(posedge clk);
            #1;
            if (state !== expected) $fatal(1, "Expected state %d, got %d", expected, state);
            if (out !== (expected == 0)) $fatal(1, "Wrong output in state %d", state);
        end
    endtask

    initial begin
        if ($test$plusargs("waves")) begin
            $dumpfile("moore_branch.vcd");
            $dumpvars(0, moore_branch_tb);
        end

        reset = 0;
        #1;
        if (state !== 0) $fatal(1, "Reset failed");
        reset = 1;
        check(0, 7);
        check(0, 6);
        check(0, 2);
        check(0, 5);
        check(0, 4);
        check(0, 3);
        check(0, 1);
        check(0, 0);
        check(1, 6);
        check(1, 7);
        check(1, 2);
        check(1, 4);
        check(1, 5);
        check(1, 3);
        check(1, 1);
        check(1, 0);
        $display("PASS moore_branch");
        $finish(0);
    end
endmodule
