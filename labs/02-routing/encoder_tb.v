`timescale 1ns/1ps

module encoder_tb;
    reg [7:0] in;
    reg en;
    wire [2:0] out;
    reg [2:0] expected;
    integer bit_index;
    integer i;

    encoder dut(in, out, en);

    initial begin
        if ($test$plusargs("waves")) begin
            $dumpfile("encoder.vcd");
            $dumpvars(0, encoder_tb);
        end

        for (i = 0; i < 512; i = i + 1) begin
            {en, in} = i[8:0];
            #1;
            expected = 0;
            for (bit_index = 0; bit_index < 8; bit_index = bit_index + 1)
                if (en && in == (8'd1 << bit_index))
                    expected = bit_index[2:0];
            if (out !== expected)
                $fatal(1, "Failed at input %b", {en, in});
        end
        $display("PASS encoder");
        $finish(0);
    end
endmodule
