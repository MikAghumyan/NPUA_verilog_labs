`timescale 1ns/1ps

module sr_ff(
    input clk,
    input rst,
    input s,
    input r,
    output reg q
);
    always @(posedge clk or posedge rst) begin
        if (rst)
            q <= 1'b0;
        else if (s && !r)
            q <= 1'b1;
        else if (!s && r)
            q <= 1'b0;
    end
endmodule
