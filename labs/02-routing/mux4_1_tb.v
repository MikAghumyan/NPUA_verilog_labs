`timescale 1ns/1ps

module mux4_1_tb;
    reg [3:0] in;
    reg [1:0] a;
    wire y;
    integer i;

    mux4_1 dut(in, a, y);

    initial begin
        if ($test$plusargs("waves")) begin
            $dumpfile("mux4_1.vcd");
            $dumpvars(0, mux4_1_tb);
        end

        for (i = 0; i < 64; i = i + 1) begin
            {a, in} = i[5:0];
            #1;
            if (y !== ((in >> a) & 1'b1))
                $fatal(1, "Failed at input %b", {a, in});
        end
        $display("PASS mux4_1");
        $finish(0);
    end
endmodule
