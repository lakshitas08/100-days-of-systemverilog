`timescale 1ns/1ps

module testbenchday6_decoder2x4;
    logic       en;
    logic [1:0] in;
    logic [3:0] y;

    day6_decoder2x4 dut (
        .en (en),
        .in (in),
        .y  (y)
    );

    initial begin
        // Disabled check
        en = 1'b0; in = 2'b10; #10;
        $display("t=%0t: en=%b in=%b -> y=%b", $time, en, in, y);

        // Enabled across all 4 input combinations
        en = 1'b1;
        in = 2'b00; #10;
        $display("t=%0t: en=%b in=%b -> y=%b", $time, en, in, y);

        in = 2'b01; #10;
        $display("t=%0t: en=%b in=%b -> y=%b", $time, en, in, y);

        in = 2'b10; #10;
        $display("t=%0t: en=%b in=%b -> y=%b", $time, en, in, y);

        in = 2'b11; #10;
        $display("t=%0t: en=%b in=%b -> y=%b", $time, en, in, y);

        // Disable mid-sequence
        en = 1'b0; in = 2'b11; #10;
        $display("t=%0t: en=%b in=%b -> y=%b", $time, en, in, y);

        $finish;
    end
endmodule
