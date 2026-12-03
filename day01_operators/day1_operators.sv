module day1_operators #(
    parameter int WIDTH = 4
) (
    input  logic [WIDTH-1:0] a,
    input  logic [WIDTH-1:0] b,
    output logic [WIDTH-1:0] y_and,
    output logic [WIDTH-1:0] y_or,
    output logic [WIDTH-1:0] y_xor,
    output logic             red_and,
    output logic             red_or,
    output logic             red_xor
);
    always_comb begin
        y_and   = a & b;
        y_or    = a | b;
        y_xor   = a ^ b;
        red_and = &a;
        red_or  = |a;
        red_xor = ^a;
    end
endmodule
