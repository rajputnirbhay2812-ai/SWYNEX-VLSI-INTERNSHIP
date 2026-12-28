`timescale 1ns/1ps

module tb_digital_controller;

    reg  reset;
    reg  enable;
    reg  input_a;
    reg  input_b;
    wire output_y;

    // Instantiate your Device Under Test (DUT)
    digital_controller dut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .output_y(output_y)
    );

    initial begin
        $dumpfile("outputs/waveform.vcd");
        $dumpvars(0, tb_digital_controller);

        $display("Case | reset enable input_a input_b | Expected | Observed | Status");
        $display("-----------------------------------------------------------------");

        // Test 1: Normal Case (reset=0, enable=1, a=1, b=1 -> expect 1)
        reset = 0; enable = 1; input_a = 1; input_b = 1; #10;
        $display("T01  |   %b     %b      %b       %b    |    1     |    %b     | %s",
                 reset, enable, input_a, input_b, output_y, (output_y === 1'b1) ? "PASS" : "FAIL");

        // Test 2: Enable Disabled (reset=0, enable=0, a=1, b=1 -> expect 0)
        reset = 0; enable = 0; input_a = 1; input_b = 1; #10;
        $display("T02  |   %b     %b      %b       %b    |    0     |    %b     | %s",
                 reset, enable, input_a, input_b, output_y, (output_y === 1'b0) ? "PASS" : "FAIL");

        // Test 3: Constraint Violation / Reset Override (reset=1, enable=1, a=1, b=1 -> expect 0)
        reset = 1; enable = 1; input_a = 1; input_b = 1; #10;
        $display("T03  |   %b     %b      %b       %b    |    0     |    %b     | %s",
                 reset, enable, input_a, input_b, output_y, (output_y === 1'b0) ? "PASS" : "FAIL");

        // Test 4: Missing/Unknown Input (input_b = x -> expect x)
        reset = 0; enable = 1; input_a = 1; input_b = 1'bx; #10;
        $display("T04  |   %b     %b      %b       %b    |    x     |    %b     | %s",
                 reset, enable, input_a, input_b, output_y, (output_y === 1'bx) ? "PASS" : "FAIL");

        $finish;
    end

endmodule