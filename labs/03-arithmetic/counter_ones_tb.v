`timescale 1ns/1ps

module counter_ones_tb;
    reg [31:0] data;
    wire [5:0] count;
    integer i;

    counter_ones dut(data, count);

    initial begin
        if ($test$plusargs("waves")) begin
            $dumpfile("counter_ones.vcd");
            $dumpvars(0, counter_ones_tb);
        end

        data = 0;
        for (i = 0; i <= 32; i = i + 1) begin
            #1;
            if (count !== i[5:0])
                $fatal(1, "Expected %0d ones in %h, got %0d", i, data, count);
            data = {data[30:0], 1'b1};
        end
        data = 32'h8000_0001;
        #1;
        if (count !== 2) $fatal(1, "Expected both end bits to count");
        $display("PASS counter_ones");
        $finish(0);
    end
endmodule
