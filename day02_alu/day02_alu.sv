`timescale 1ns/1ps

module day2_alu #(
    parameter int WIDTH = 8
) (
    input  logic [WIDTH-1:0] a,
    input  logic [WIDTH-1:0] b,
    input  logic [2:0]       alu_op, // 000: ADD | 001: SUB | 010: AND | 011: OR | 100: XOR
    output logic [WIDTH-1:0] result,
    output logic             flag_zero,
    output logic             flag_carry
);
    logic [WIDTH:0] arith_ext;

    always_comb begin
        result     = '0;
        arith_ext  = '0;
        flag_carry = 1'b0;

        unique case (alu_op)
            3'b000: begin // ADD: a + b
                arith_ext  = {1'b0, a} + {1'b0, b};
                result     = arith_ext[WIDTH-1:0];
                flag_carry = arith_ext[WIDTH];
            end
            3'b001: begin // SUB: a - b
                arith_ext  = {1'b0, a} - {1'b0, b};
                result     = arith_ext[WIDTH-1:0];
                flag_carry = arith_ext[WIDTH];
            end
            3'b010: begin // AND
                result = a & b;
            end
            3'b011: begin // OR
                result = a | b;
            end
            3'b100: begin // XOR
                result = a ^ b;
            end
            default: begin
                result = '0;
            end
        endcase

        flag_zero = (result == '0);
    end
endmodule
