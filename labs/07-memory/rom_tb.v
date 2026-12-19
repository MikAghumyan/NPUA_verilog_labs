`timescale 1ns/1ps

module rom_tb;
    reg [4:0] addr;
    wire [7:0] data;
    integer i;

    rom dut(addr, data);

    initial begin
        if ($test$plusargs("waves")) begin
            $dumpfile("rom.vcd");
            $dumpvars(0, rom_tb);
        end

        for (i = 0; i < 32; i = i + 1) begin
            addr = i[4:0];
            #1;
            if (data !== (8'hA0 + addr))
                $fatal(1, "Failed at input %b", addr);
        end
        $display("PASS rom");
        $finish(0);
    end
endmodule
