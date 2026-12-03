`timescale 1ns/1ps

module testbenchday1_operators;
    localparam int WIDTH = 4;

    logic [WIDTH-1:0] a, b;
    logic [WIDTH-1:0] y_and, y_or, y_xor, y_nand, y_nor, y_xnor;
    logic             red_and_a, red_or_a, red_xor_a;
    day1_operators #(.WIDTH(WIDTH)) dut (.*);
    initial begin
        a = 4'b1100;
        b = 4'b1010;
        #1;
        $display("T1 | a=%b b=%b | AND=%b XOR=%b | red_and=%b red_xor=%b",
                 a, b, y_and, y_xor, red_and_a, red_xor_a);
        a = 4'b1111;
        b = 4'b0101;
        #1;
        $display("T2 | a=%b b=%b | AND=%b XOR=%b | red_and=%b red_xor=%b",
                 a, b, y_and, y_xor, red_and_a, red_xor_a);
        a = 4'b1000;
        b = 4'b0011;
        #1;
        $display("T3 | a=%b b=%b | AND=%b XOR=%b | red_and=%b red_xor=%b",
                 a, b, y_and, y_xor, red_and_a, red_xor_a);
        a = 4'b10x1;
        b = 4'b0000;
        #1;
        $display("T4 | a=%b b=%b | AND=%b XOR=%b | red_and=%b red_xor=%b",
                 a, b, y_and, y_xor, red_and_a, red_xor_a);
        $finish;
    end
endmodule
