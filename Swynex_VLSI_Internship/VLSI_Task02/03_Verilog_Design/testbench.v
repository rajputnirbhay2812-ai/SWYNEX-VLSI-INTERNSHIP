`timescale 1ns/1ps

module tb_digital_controller;
    reg reset, enable, input_a, input_b;
    wire output_y;

    // Aapke module ko connect karna
    digital_controller uut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .output_y(output_y)
    );

    initial begin
        $display("Case | rst en a b | output_y | Expected");
        $display("--------------------------------------");

        // 1. Normal Case (enable=1, a=1, b=1, reset=0 -> output should be 1)
        reset = 0; enable = 1; input_a = 1; input_b = 1; #10;
        $display("  1  |  %b   %b %b %b |    %b     |    1 (Normal)", reset, enable, input_a, input_b, output_y);

        // 2. Missing/Unknown Input Case (a=x)
        reset = 0; enable = 1; input_a = 1'bx; input_b = 1; #10;
        $display("  2  |  %b   %b %b %b |    %b     |    x (Missing)", reset, enable, input_a, input_b, output_y);

        // 3. Constraint Violation / Reset Active Case (reset=1)
        reset = 1; enable = 1; input_a = 1; input_b = 1; #10;
        $display("  3  |  %b   %b %b %b |    %b     |    0 (Reset Active)", reset, enable, input_a, input_b, output_y);

        $finish;
    end
endmodule