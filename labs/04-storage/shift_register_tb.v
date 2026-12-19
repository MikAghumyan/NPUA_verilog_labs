`timescale 1ns/1ps

module shift_register_tb;
    reg clk = 0;
    reg reset, load, en, serial_in;
    reg [3:0] data;
    wire [3:0] q;

    shift_register dut(serial_in, data, load, clk, en, reset, q);

    always #5 clk = ~clk;

    task check(input parallel_load, enable, bit_in, input [3:0] expected);
        begin
            load = parallel_load;
            en = enable;
            serial_in = bit_in;
            @(posedge clk);
            #1;
            if (q !== expected) $fatal(1, "Expected %b, got %b", expected, q);
        end
    endtask

    initial begin
        if ($test$plusargs("waves")) begin
            $dumpfile("shift_register.vcd");
            $dumpvars(0, shift_register_tb);
        end

        reset = 0;
        data = 4'b0100;
        #1;
        if (q !== 0) $fatal(1, "Reset failed");
        reset = 1;
        check(1, 1, 0, 4'b0100);  // Parallel load takes priority.
        check(0, 1, 1, 4'b1010);
        check(0, 1, 1, 4'b1101);
        check(0, 0, 0, 4'b1101);
        check(0, 1, 0, 4'b0110);
        $display("PASS shift_register");
        $finish(0);
    end
endmodule
