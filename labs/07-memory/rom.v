`timescale 1ns/1ps

// The 32 entries are consecutive bytes from A0 through BF.
module rom(
    input [4:0] addr,
    output [7:0] Dout
);
    assign Dout = {3'b101, addr};
endmodule
