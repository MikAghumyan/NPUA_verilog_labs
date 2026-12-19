`timescale 1ns/1ps

module state_counter_dff_tb;
    reg clk = 0;
    reg rst_n;
    wire [2:0] state;

    state_counter_dff dut(clk, rst_n, state);

    always #5 clk = ~clk;

    task check(input [2:0] expected);
        begin
            @(posedge clk);
            #1;
            if (state !== expected) $fatal(1, "Expected state %d, got %d", expected, state);
        end
    endtask

    initial begin
        if ($test$plusargs("waves")) begin
            $dumpfile("state_counter_dff.vcd");
            $dumpvars(0, state_counter_dff_tb);
        end

        rst_n = 0;
        #1;
        if (state !== 0) $fatal(1, "Reset failed");
        rst_n = 1;
        check(3);
        check(1);
        check(6);
        check(2);
        check(4);
        check(5);
        check(7);
        check(0);
        $display("PASS state_counter_dff");
        $finish(0);
    end
endmodule
