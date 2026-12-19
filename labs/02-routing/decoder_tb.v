`timescale 1ns/1ps

module decoder_tb;
    reg [2:0] addr;
    reg en;
    wire [7:0] out;
    reg [7:0] expected;
    integer i;

    decoder dut(addr, out, en);

    initial begin
        if ($test$plusargs("waves")) begin
            $dumpfile("decoder.vcd");
            $dumpvars(0, decoder_tb);
        end

        for (i = 0; i < 16; i = i + 1) begin
            {en, addr} = i[3:0];
            #1;
            expected = 0;
            expected[addr] = en;
            if (out !== expected)
                $fatal(1, "Failed at input %b", {en, addr});
        end
        $display("PASS decoder");
        $finish(0);
    end
endmodule
