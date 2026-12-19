`timescale 1ns/1ps

module multiplier_tb;
    reg clock = 0;
    reg mul = 0;
    reg [5:0] a, b;
    wire [11:0] result;
    wire ready;
    integer i;

    multiplier dut(a, b, mul, clock, result, ready);

    always #5 clock = ~clock;

    initial begin
        if ($test$plusargs("waves")) begin
            $dumpfile("multiplier.vcd");
            $dumpvars(0, multiplier_tb);
        end

        for (i = 0; i < 4096; i = i + 1) begin
            @(negedge clock);
            {a, b} = i[11:0];
            mul = 1;
            #1 mul = 0;
            if (ready !== 0) $fatal(1, "Expected busy after start");
            repeat (6) @(posedge clock);
            #1;
            if (ready !== 1 || result !== (a * b))
                $fatal(1, "%0d * %0d: got %0d, ready=%b", a, b, result, ready);
        end
        $display("PASS multiplier");
        $finish(0);
    end
endmodule
