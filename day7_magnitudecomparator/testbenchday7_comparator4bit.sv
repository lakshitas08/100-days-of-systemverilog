`timescale 1ns/1ps

module testbenchday7_comparator4bit;
    localparam int WIDTH = 4;

    logic [WIDTH-1:0] a;
    logic [WIDTH-1:0] b;
    logic             gt;
    logic             lt;
    logic             eq;

    day7_comparator4bit #(.WIDTH(WIDTH)) dut (
        .a  (a),
        .b  (b),
        .gt (gt),
        .lt (lt),
        .eq (eq)
    );

    initial begin
        // Equal values: 5 == 5
        a = 4'd5; b = 4'd5; #10;
        $display("t=%0t: a=%0d (%b) b=%0d (%b) -> gt=%b lt=%b eq=%b",
                 $time, a, a, b, b, gt, lt, eq);

        // Greater than: 9 > 4
        a = 4'd9; b = 4'd4; #10;
        $display("t=%0t: a=%0d (%b) b=%0d (%b) -> gt=%b lt=%b eq=%b",
                 $time, a, a, b, b, gt, lt, eq);

        // Less than: 2 < 11
        a = 4'd2; b = 4'd11; #10;
        $display("t=%0t: a=%0d (%b) b=%0d (%b) -> gt=%b lt=%b eq=%b",
                 $time, a, a, b, b, gt, lt, eq);

        // Boundary low: 0 == 0
        a = 4'd0; b = 4'd0; #10;
        $display("t=%0t: a=%0d (%b) b=%0d (%b) -> gt=%b lt=%b eq=%b",
                 $time, a, a, b, b, gt, lt, eq);

        // Boundary high: 15 > 14
        a = 4'd15; b = 4'd14; #10;
        $display("t=%0t: a=%0d (%b) b=%0d (%b) -> gt=%b lt=%b eq=%b",
                 $time, a, a, b, b, gt, lt, eq);

        // Boundary inversion: 14 < 15
        a = 4'd14; b = 4'd15; #10;
        $display("t=%0t: a=%0d (%b) b=%0d (%b) -> gt=%b lt=%b eq=%b",
                 $time, a, a, b, b, gt, lt, eq);

        $finish;
    end
endmodule
