`timescale 1ns/1ps

module testbenchday3_muxes;
    localparam int WIDTH = 8;

    // 2:1 mux signals
    logic [WIDTH-1:0] m2_a, m2_b, m2_y;
    logic             m2_sel;

    // 4:1 mux signals
    logic [WIDTH-1:0] m4_d0, m4_d1, m4_d2, m4_d3, m4_y;
    logic [1:0]       m4_sel;

    mux2to1 #(.WIDTH(WIDTH)) dut2 (
        .a(m2_a),
        .b(m2_b),
        .sel(m2_sel),
        .y(m2_y)
    );

    mux4to1 #(.WIDTH(WIDTH)) dut4 (
        .d0(m4_d0),
        .d1(m4_d1),
        .d2(m4_d2),
        .d3(m4_d3),
        .sel(m4_sel),
        .y(m4_y)
    );

    initial begin
        // --- Test 2:1 Mux ---
        m2_a = 8'h11; m2_b = 8'h22;

        m2_sel = 1'b0; #10;
        $display("MUX2 sel=0 -> y=%h", m2_y);

        m2_sel = 1'b1; #10;
        $display("MUX2 sel=1 -> y=%h", m2_y);

        // --- Test 4:1 Mux ---
        m4_d0 = 8'hA0; m4_d1 = 8'hB1; m4_d2 = 8'hC2; m4_d3 = 8'hD3;

        m4_sel = 2'b00; #10;
        $display("MUX4 sel=00 -> y=%h", m4_y);

        m4_sel = 2'b01; #10;
        $display("MUX4 sel=01 -> y=%h", m4_y);

        m4_sel = 2'b10; #10;
        $display("MUX4 sel=10 -> y=%h", m4_y);

        m4_sel = 2'b11; #10;
        $display("MUX4 sel=11 -> y=%h", m4_y);

        $finish; 
    end
endmodule
