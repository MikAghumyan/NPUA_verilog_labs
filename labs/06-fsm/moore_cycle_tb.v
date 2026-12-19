`timescale 1ns/1ps

module moore_cycle_tb;
    reg clk = 0;
    reg reset;
    wire [2:0] state;
    wire out;

    moore_cycle dut(clk, reset, state, out);

    always #5 clk = ~clk;

    task check(input [2:0] expected);
        begin
            @(posedge clk);
            #1;
            if (state !== expected) $fatal(1, "Expected state %d, got %d", expected, state);
            if (out !== (expected == 3)) $fatal(1, "Wrong output in state %d", state);
        end
    endtask

    initial begin
        if ($test$plusargs("waves")) begin
            $dumpfile("moore_cycle.vcd");
            $dumpvars(0, moore_cycle_tb);
        end

        reset = 1;
        #1;
        if (state !== 0) $fatal(1, "Reset failed");
        reset = 0;
        check(1);
        check(5);
        check(7);
        check(4);
        check(2);
        check(3);
        check(6);
        check(0);
        $display("PASS moore_cycle");
        $finish(0);
    end
endmodule
