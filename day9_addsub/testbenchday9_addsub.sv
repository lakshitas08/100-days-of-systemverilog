`timescale 1ns/1ps

module testbenchday6_addsub4bit;
    localparam int WIDTH = 4;

    logic [WIDTH-1:0] a;
    logic [WIDTH-1:0] b;
    logic             sub;
    logic [WIDTH-1:0] sum;
    logic             cout;
    logic             overflow;
    int               err_cnt = 0;

    day6_addsub4bit #(.WIDTH(WIDTH)) dut (
        .a        (a),
        .b        (b),
        .sub      (sub),
        .sum      (sum),
        .cout     (cout),
        .overflow (overflow)
    );

    task automatic apply_and_check(
        input logic signed [WIDTH-1:0] a_val,
        input logic signed [WIDTH-1:0] b_val,
        input logic                    sub_val
    );
        logic signed [WIDTH:0]   wide_res;
        logic signed [WIDTH-1:0] exp_sum;
        logic                    exp_ovf;
        begin
            a   = a_val;
            b   = b_val;
            sub = sub_val;
            #10;

            wide_res = sub_val ? ($signed(a_val) - $signed(b_val))
                               : ($signed(a_val) + $signed(b_val));
            exp_sum  = wide_res[WIDTH-1:0];
            exp_ovf  = (wide_res < -8) || (wide_res > 7);

            $display("t=%0t sub=%b: a=%0d (%b) b=%0d (%b) -> res=%0d (%b) cout=%b ovf=%b",
                     $time, sub, $signed(a), a, $signed(b), b, $signed(sum), sum, cout, overflow);

            if (sum !== exp_sum || overflow !== exp_ovf) begin
                $error("Mismatch at t=%0t: got res=%0d ovf=%b, exp res=%0d ovf=%b",
                       $time, $signed(sum), overflow, $signed(exp_sum), exp_ovf);
                err_cnt++;
            end
        end
    endtask

    initial begin
        // (+3) + (+4) = +7, no overflow
        apply_and_check(4'sd3, 4'sd4, 1'b0);

        // (+7) + (+1) = +8 -> signed overflow (ovf=1)
        apply_and_check(4'sd7, 4'sd1, 1'b0);

        // (+7) - (+3) = +4, no overflow
        apply_and_check(4'sd7, 4'sd3, 1'b1);

        // (-8) - (+1) = -9 -> signed overflow (ovf=1)
        apply_and_check(-4'sd8, 4'sd1, 1'b1);

        // (+3) - (+5) = -2, no overflow
        apply_and_check(4'sd3, 4'sd5, 1'b1);

        $display("Done with %0d error(s).", err_cnt);
        $finish;
    end
endmodule
