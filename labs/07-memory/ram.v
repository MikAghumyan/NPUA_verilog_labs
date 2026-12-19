`timescale 1ns/1ps

// Falling-edge memory with active-low write enable.
module ram #(
    parameter ADDR_WIDTH = 28
) (
    input clk, we,
    input [ADDR_WIDTH-1:0] addr,
    input [7:0] Din,
    output reg [7:0] Dout
);
    reg [7:0] mem [0:(1 << ADDR_WIDTH)-1];

    always @(negedge clk) begin
        if (we)
            Dout <= mem[addr];
        else
            mem[addr] <= Din;
    end
endmodule
