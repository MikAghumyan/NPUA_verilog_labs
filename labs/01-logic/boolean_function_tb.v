`timescale 1ns/1ps

module boolean_function_tb;
    reg x1, x2, x3, x4;
    wire gates, behavioral, dataflow;
    integer i;

    f1 structural_dut(x1, x2, x3, x4, gates);
    f1_behavioral behavioral_dut(x1, x2, x3, x4, behavioral);
    f1_dataflow dataflow_dut(x1, x2, x3, x4, dataflow);

    initial begin
        if ($test$plusargs("waves")) begin
            $dumpfile("boolean_function.vcd");
            $dumpvars(0, boolean_function_tb);
        end

        for (i = 0; i < 16; i = i + 1) begin
            {x1, x2, x3, x4} = i[3:0];
            #1;
            if (gates !== dataflow)
                $fatal(1, "Gate/dataflow mismatch at %d", i);
            case (i)
                3, 5, 10: if (behavioral !== 1'bx)
                    $fatal(1, "Expected a don't-care at %d", i);
                default: if (behavioral !== gates)
                    $fatal(1, "Truth table mismatch at %d", i);
            endcase
        end
        $display("PASS boolean_function");
        $finish(0);
    end
endmodule
