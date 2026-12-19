`timescale 1ns/1ps

module demux_tb;
    reg signal;
    reg [1:0] addr;
    wire [3:0] out;
    reg [3:0] expected;
    integer i;

    demux dut(signal, addr, out);

    initial begin
        if ($test$plusargs("waves")) begin
            $dumpfile("demux.vcd");
            $dumpvars(0, demux_tb);
        end

        for (i = 0; i < 8; i = i + 1) begin
            {signal, addr} = i[2:0];
            #1;
            expected = 0;
            expected[addr] = signal;
            if (out !== expected)
                $fatal(1, "Failed at input %b", {signal, addr});
        end
        $display("PASS demux");
        $finish(0);
    end
endmodule
