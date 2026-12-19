`timescale 1ns/1ps

module adder_4bit_tb;
    reg [3:0] a, b;
    reg cin;
    wire [3:0] sum;
    wire cout;
    integer i;

    adder_4bit dut(a, b, cin, sum, cout);

    initial begin
        if ($test$plusargs("waves")) begin
            $dumpfile("adder_4bit.vcd");
            $dumpvars(0, adder_4bit_tb);
        end

        for (i = 0; i < 512; i = i + 1) begin
            {a, b, cin} = i[8:0];
            #1;
            if ({cout, sum} !== (a + b + cin))
                $fatal(1, "Failed at input %b", {a, b, cin});
        end
        $display("PASS adder_4bit");
        $finish(0);
    end
endmodule
