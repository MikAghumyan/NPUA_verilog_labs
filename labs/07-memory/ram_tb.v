`timescale 1ns/1ps

module ram_tb;
    reg clk = 0;
    reg we;
    reg [7:0] addr, data;
    wire [7:0] out;

    // Exercise the same memory logic with only 256 locations.
    ram #(.ADDR_WIDTH(8)) dut(clk, we, addr, data, out);

    always #5 clk = ~clk;

    task access_byte(input read_mode, input [7:0] address, value);
        begin
            we = read_mode;
            addr = address;
            data = read_mode ? 8'h00 : value;
            @(negedge clk);
            #1;
            if (read_mode && out !== value)
                $fatal(1, "Address %d: expected %h, got %h", addr, value, out);
        end
    endtask

    initial begin
        if ($test$plusargs("waves")) begin
            $dumpfile("ram.vcd");
            $dumpvars(0, ram_tb);
        end

        access_byte(0, 3, 8'hAB);
        access_byte(0, 255, 8'h42);
        access_byte(1, 3, 8'hAB);
        access_byte(0, 3, 8'h55);
        access_byte(1, 255, 8'h42);
        access_byte(1, 3, 8'h55);
        $display("PASS ram");
        $finish(0);
    end
endmodule
