`timescale 1ns/1ps

module binary_detector_tb;
    reg clk = 0;
    reg reset, in;
    wire out;
    wire [2:0] state;
    localparam [19:0] STREAM = 20'b01110011_1001_01110000;
    integer i;

    binary_detector dut(clk, reset, in, out, state);

    always #5 clk = ~clk;

    initial begin
        if ($test$plusargs("waves")) begin
            $dumpfile("binary_detector.vcd");
            $dumpvars(0, binary_detector_tb);
        end

        reset = 0;
        in = 1;
        @(negedge clk);
        reset = 1;
        // The first two matches share the trailing 01 of the first pattern.
        for (i = 19; i >= 0; i = i - 1) begin
            in = STREAM[i];
            #1;
            if (out !== (i == 13 || i == 8))
                $fatal(1, "Unexpected output %b at stream bit %0d", out, i);
            @(negedge clk);
        end
        $display("PASS binary_detector");
        $finish(0);
    end
endmodule
