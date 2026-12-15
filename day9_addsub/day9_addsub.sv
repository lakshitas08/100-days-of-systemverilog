`timescale 1ns/1ps

module full_adder (
    input  logic a,
    input  logic b,
    input  logic cin,
    output logic sum,
    output logic cout
);
    always_comb begin
        sum  = a ^ b ^ cin;
        cout = (a & b) | (cin & (a ^ b));
    end
endmodule

module day6_addsub4bit #(
    parameter int WIDTH = 4
) (
    input  logic [WIDTH-1:0] a,
    input  logic [WIDTH-1:0] b,
    input  logic             sub,
    output logic [WIDTH-1:0] sum,
    output logic             cout,
    output logic             overflow
);
    logic [WIDTH-1:0] b_mod;
    logic [WIDTH:0]   carry;

    assign carry[0] = sub;
    assign cout     = carry[WIDTH];
    assign overflow = carry[WIDTH] ^ carry[WIDTH-1];

    genvar i;
    generate
        for (i = 0; i < WIDTH; i++) begin : gen_stage
            assign b_mod[i] = b[i] ^ sub;
            full_adder u_fa (
                .a    (a[i]),
                .b    (b_mod[i]),
                .cin  (carry[i]),
                .sum  (sum[i]),
                .cout (carry[i+1])
            );
        end
    endgenerate
endmodule
