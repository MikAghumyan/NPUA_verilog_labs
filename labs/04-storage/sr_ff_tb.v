`timescale 1ns/1ps

module sr_ff_tb;
    reg clk = 0;
    reg rst, s, r;
    wire q;

    sr_ff dut(clk, rst, s, r, q);

    always #5 clk = ~clk;

    task check(input set_bit, reset_bit, expected);
        begin
            s = set_bit;
            r = reset_bit;
            @(posedge clk);
            #1;
            if (q !== expected) $fatal(1, "Expected q=%b, got %b", expected, q);
        end
    endtask

    initial begin
        if ($test$plusargs("waves")) begin
            $dumpfile("sr_ff.vcd");
            $dumpvars(0, sr_ff_tb);
        end

        rst = 1;
        #1;
        if (q !== 0) $fatal(1, "Reset failed");
        rst = 0;
        check(1, 0, 1);
        check(0, 0, 1);
        check(1, 1, 1);  // This model holds when both inputs are high.
        check(0, 1, 0);
        check(1, 0, 1);
        rst = 1;
        #1;
        if (q !== 0) $fatal(1, "Asynchronous reset failed");
        $display("PASS sr_ff");
        $finish(0);
    end
endmodule
