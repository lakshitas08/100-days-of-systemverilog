`timescale 1ns/1ps

module testbenchday2_alu;
    localparam int WIDTH = 8;

    logic [WIDTH-1:0] a;
    logic [WIDTH-1:0] b;
    logic [2:0]       alu_op;
    logic [WIDTH-1:0] result;
    logic             flag_zero;
    logic             flag_carry;

    day2_alu #(.WIDTH(WIDTH)) dut (
        .a(a),
        .b(b),
        .alu_op(alu_op),
        .result(result),
        .flag_zero(flag_zero),
        .flag_carry(flag_carry)
    );

    initial begin
        // 1. Add: 20 + 10 = 30
        a = 8'd20; b = 8'd10; alu_op = 3'b000;
        #10;
        $display("ADD: %0d + %0d -> result=%0d, zero=%b, carry=%b", a, b, result, flag_zero, flag_carry);

        // 2. Add with carry: 255 + 1 -> wraps to 0, carry=1, zero=1
        a = 8'hFF; b = 8'h01; alu_op = 3'b000;
        #10;
        $display("CARRY: %h + %h -> result=%h, zero=%b, carry=%b", a, b, result, flag_zero, flag_carry);

        // 3. Subtract to zero: 37 - 37 = 0 -> zero=1
        a = 8'd37; b = 8'd37; alu_op = 3'b001;
        #10;
        $display("SUB ZERO: %0d - %0d -> result=%0d, zero=%b, carry=%b", a, b, result, flag_zero, flag_carry);

        // 4. Bitwise AND
        a = 8'hF0; b = 8'hAC; alu_op = 3'b010;
        #10;
        $display("AND: %h & %h -> result=%h, zero=%b", a, b, result, flag_zero);

        // 5. Bitwise OR
        a = 8'hF0; b = 8'h0A; alu_op = 3'b011;
        #10;
        $display("OR: %h | %h -> result=%h, zero=%b", a, b, result, flag_zero);

        // 6. Bitwise XOR
        a = 8'hFF; b = 8'hFF; alu_op = 3'b100;
        #10;
        $display("XOR: %h ^ %h -> result=%h, zero=%b", a, b, result, flag_zero);

        $finish;
    end
endmodule
