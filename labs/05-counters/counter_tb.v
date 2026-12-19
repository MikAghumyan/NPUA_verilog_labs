`timescale 1ns/1ps

module counter_tb;
    reg clk = 0;
    reg rst;
    wire [3:0] count;
    integer i;

    counter dut(clk, rst, count);

    always #5 clk = ~clk;

    initial begin
        if ($test$plusargs("waves")) begin
            $dumpfile("counter.vcd");
            $dumpvars(0, counter_tb);
        end

        rst = 1;
        #1 rst = 0;
        for (i = 1; i <= 18; i = i + 1) begin
            @(posedge clk);
            #1;
            if (count !== i[3:0]) $fatal(1, "Cycle %0d: got %d", i, count);
        end
        rst = 1;
        #1;
        if (count !== 0) $fatal(1, "Asynchronous reset failed");
        $display("PASS counter");
        $finish(0);
    end
endmodule
