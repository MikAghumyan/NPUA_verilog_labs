`timescale 1ns/1ps

module counter_ones #(parameter n = 32) (
    input [n-1:0] A,
    output reg [$clog2(n+1)-1:0] count
);
    integer i;

    always @(*) begin
        count = 0;
        for (i = 0; i < n; i = i + 1)
            count = count + A[i];
    end
endmodule
