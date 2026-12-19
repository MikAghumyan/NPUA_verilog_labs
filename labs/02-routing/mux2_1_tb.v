`timescale 1ns/1ps

module mux2_1_tb;
    reg in0, in1, a;
    wire y;
    integer i;

    mux2_1 dut(in0, in1, a, y);

    initial begin
        if ($test$plusargs("waves")) begin
            $dumpfile("mux2_1.vcd");
            $dumpvars(0, mux2_1_tb);
        end

        for (i = 0; i < 8; i = i + 1) begin
            {a, in1, in0} = i[2:0];
            #1;
            if (y !== ((~a & in0) | (a & in1)))
                $fatal(1, "Failed at input %b", {a, in1, in0});
        end
        $display("PASS mux2_1");
        $finish(0);
    end
endmodule
