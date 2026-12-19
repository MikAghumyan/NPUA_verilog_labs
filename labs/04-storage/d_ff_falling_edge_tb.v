`timescale 1ns/1ps

module d_ff_falling_edge_tb;
    reg clk = 0;
    reg s_n, r_n, d;
    wire q, q_n;

    d_ff_falling_edge dut(clk, s_n, r_n, d, q, q_n);

    always #5 clk = ~clk;

    task check(input expected);
        begin
            #1;
            if ({q, q_n} !== {expected, ~expected})
                $fatal(1, "Expected q=%b, got q=%b q_n=%b", expected, q, q_n);
        end
    endtask

    initial begin
        if ($test$plusargs("waves")) begin
            $dumpfile("d_ff_falling_edge.vcd");
            $dumpvars(0, d_ff_falling_edge_tb);
        end

        s_n = 0;
        r_n = 1;
        d = 1;
        check(0);
        s_n = 1;
        @(posedge clk);
        check(0);
        @(negedge clk);
        check(1);
        d = 0;
        @(negedge clk);
        check(0);
        r_n = 0;
        check(1);
        s_n = 0;
        check(1'bx);
        $display("PASS d_ff_falling_edge");
        $finish(0);
    end
endmodule
