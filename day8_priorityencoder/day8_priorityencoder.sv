`timescale 1ns/1ps

module day8_priority_encoder4x2 (
    input  logic [3:0] req,
    output logic [1:0] code,
    output logic       valid
);
    always_comb begin
        valid = 1'b0;
        code  = 2'b00;

        priority if (req[3]) begin
            valid = 1'b1;
            code  = 2'd3;
        end else if (req[2]) begin
            valid = 1'b1;
            code  = 2'd2;
        end else if (req[1]) begin
            valid = 1'b1;
            code  = 2'd1;
        end else if (req[0]) begin
            valid = 1'b1;
            code  = 2'd0;
        end
    end
endmodule
