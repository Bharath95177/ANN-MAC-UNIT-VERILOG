`timescale 1ns / 1ps
`include "ann_mac."
module ann_mac_tb;

reg clk;
reg reset;
reg en;
reg [7:0] A;
reg [7:0] B;

wire [15:0] acc;
wire [7:0] y;

// Design Under Test
ann_mac uut (
    .clk(clk),
    .reset(reset),
    .en(en),
    .A(A),
    .B(B),
    .acc(acc),
    .y(y)
);

// Clock generation
initial begin
    clk = 1'b0;
    forever #5 clk = ~clk;
end

// Test inputs
initial begin

    // Initial values
    reset = 1'b1;
    en = 1'b0;
    A = 8'd0;
    B = 8'd0;

    // Reset
    #20;
    reset = 1'b0;

    // Test 1: 5 x 3
    #10;
    A = 8'd5;
    B = 8'd3;
    en = 1'b1;

    #10;
    en = 1'b0;

    // Test 2: 4 x 2
    #10;
    A = 8'd4;
    B = 8'd2;
    en = 1'b1;

    #10;
    en = 1'b0;

    // Test 3: 10 x 5
    #10;
    A = 8'd10;
    B = 8'd5;
    en = 1'b1;

    #10;
    en = 1'b0;

    // Reset accumulator
    #10;
    reset = 1'b1;

    #10;
    reset = 1'b0;

    // Test 4: 2 x 3
    #10;
    A = 8'd2;
    B = 8'd3;
    en = 1'b1;

    #10;
    en = 1'b0;

    #20;
    $finish;

end

// Monitor
initial begin
    $monitor("TIME=%0t | A=%d | B=%d | EN=%b | ACC=%d | Y=%d",
             $time, A, B, en, acc, y);
end

endmodule