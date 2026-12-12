`timescale 1ns/1ps

module day7_comparator4bit #(
    parameter int WIDTH = 4
) (
    input  logic [WIDTH-1:0] a,
    input  logic [WIDTH-1:0] b,
    output logic             gt,
    output logic             lt,
    output logic             eq
);
    always_comb begin
        gt = 1'b0;
        lt = 1'b0;
        eq = 1'b0;

        if (a > b) begin
            gt = 1'b1;
        end else if (a < b) begin
            lt = 1'b1;
        end else begin
            eq = 1'b1;
        end
    end
endmodule
