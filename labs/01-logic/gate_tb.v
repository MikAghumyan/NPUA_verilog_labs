`timescale 1ns/1ps

module gate_tb;
    reg x1, x2;
    wire y;
    integer i;

    gate dut(x1, x2, y);

    initial begin
        if ($test$plusargs("waves")) begin
            $dumpfile("gate.vcd");
            $dumpvars(0, gate_tb);
        end

        for (i = 0; i < 4; i = i + 1) begin
            {x1, x2} = i[1:0];
            #1;
            if (y !== (!x1 || x2))
                $fatal(1, "Failed at input %b", {x1, x2});
        end
        $display("PASS gate");
        $finish(0);
    end
endmodule
