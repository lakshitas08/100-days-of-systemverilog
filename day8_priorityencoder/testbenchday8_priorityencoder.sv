`timescale 1ns/1ps

module testbenchday8_priority_encoder4x2;
    logic [3:0] req;
    logic [1:0] code;
    logic       valid;
    logic [1:0] exp_code;
    logic       exp_valid;
    int         err_cnt = 0;

    day8_priority_encoder4x2 dut (
        .req   (req),
        .code  (code),
        .valid (valid)
    );

    always_comb begin
        exp_valid = 1'b0;
        exp_code  = 2'b00;

        if (req[3]) begin
            exp_valid = 1'b1; exp_code = 2'd3;
        end else if (req[2]) begin
            exp_valid = 1'b1; exp_code = 2'd2;
        end else if (req[1]) begin
            exp_valid = 1'b1; exp_code = 2'd1;
        end else if (req[0]) begin
            exp_valid = 1'b1; exp_code = 2'd0;
        end
    end

    task automatic check_vec(input logic [3:0] stim);
        begin
            req = stim;
            #10;
            $display("t=%0t: req=%b -> valid=%b code=%0d (%b)",
                     $time, req, valid, code, code);
            if (valid !== exp_valid || code !== exp_code) begin
                $error("Mismatch at t=%0t: req=%b got (valid=%b, code=%b) exp (valid=%b, code=%b)",
                       $time, req, valid, code, exp_valid, exp_code);
                err_cnt++;
            end
        end
    endtask

    initial begin
        // Idle (no request)
        check_vec(4'b0000);

        // Single active request per bit
        check_vec(4'b0001);
        check_vec(4'b0010);
        check_vec(4'b0100);
        check_vec(4'b1000);

        // Simultaneous requests (highest index wins)
        check_vec(4'b0101); // bit 2 > bit 0
        check_vec(4'b0110); // bit 2 > bit 1
        check_vec(4'b1011); // bit 3 > bit 1, bit 0
        check_vec(4'b1111); // all high -> bit 3

        $display("Done with %0d error(s).", err_cnt);
        $finish;
    end
endmodule
