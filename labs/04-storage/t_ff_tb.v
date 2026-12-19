`timescale 1ns/1ps

module t_ff_tb;
    reg clk = 0;
    reg rst, t;
    wire q;

    t_ff dut(clk, rst, t, q);

    always #5 clk = ~clk;

    task check(input toggle, expected);
        begin
            t = toggle;
            @(posedge clk);
            #1;
            if (q !== expected) $fatal(1, "Expected q=%b, got %b", expected, q);
        end
    endtask

    initial begin
        if ($test$plusargs("waves")) begin
            $dumpfile("t_ff.vcd");
            $dumpvars(0, t_ff_tb);
        end

        rst = 1;
        #1;
        if (q !== 0) $fatal(1, "Reset failed");
        rst = 0;
        check(1, 1);
        check(0, 1);
        check(1, 0);
        check(1, 1);
        rst = 1;
        #1;
        if (q !== 0) $fatal(1, "Asynchronous reset failed");
        $display("PASS t_ff");
        $finish(0);
    end
endmodule
