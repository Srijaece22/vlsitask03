`timescale 1ns/1ps
// tb.v - Testbench for and_gate_ctrl (Task 03)
// All data is synthetic (from practice-data.csv).
module tb;
    reg reset, enable, input_a, input_b;
    wire out;
    reg expected;
    integer pass_count = 0, fail_count = 0;
    integer i;

    and_gate_ctrl dut (.reset(reset), .enable(enable),
                    .input_a(input_a), .input_b(input_b), .out(out));

    // Expected outputs for T01..T16 (index 0..15); only T08 (index 7) is 1
    reg [15:0] exp_table;

    initial begin
        exp_table = 16'b0000_0000_1000_0000;
        $dumpfile("wave.vcd");
        $dumpvars(0, tb);

        // ---- Part 1: all 16 cases from practice-data.csv ----
        for (i = 0; i < 16; i = i + 1) begin
            {reset, enable, input_a, input_b} = i[3:0];
            expected = exp_table[i];
            #10;
            if (out === expected) begin
                pass_count = pass_count + 1;
                $display("T%02d PASS reset=%b enable=%b a=%b b=%b expected=%b observed=%b",
                         i+1, reset, enable, input_a, input_b, expected, out);
            end else begin
                fail_count = fail_count + 1;
                $display("T%02d FAIL reset=%b enable=%b a=%b b=%b expected=%b observed=%b",
                         i+1, reset, enable, input_a, input_b, expected, out);
            end
        end
        $display("SUMMARY (practice-data.csv): %0d passed, %0d failed", pass_count, fail_count);

        // ---- Part 2: validation cases ----
        // V01 Normal input: reset=0 enable=1 a=1 b=1 -> 1
        reset=0; enable=1; input_a=1; input_b=1; #10;
        $display("V01 NORMAL    reset=0 enable=1 a=1 b=1  expected=1 observed=%b -> %s",
                 out, (out === 1'b1) ? "PASS" : "FAIL");

        // V02 Missing input: input_b unknown (x). Documented expectation: output x
        reset=0; enable=1; input_a=1; input_b=1'bx; #10;
        $display("V02 MISSING   reset=0 enable=1 a=1 b=x  expected=x observed=%b -> %s",
                 out, (out === 1'bx) ? "PASS" : "FAIL");

        // V03 Constraint violation: reset=1 must force output 0 even if all others 1
        reset=1; enable=1; input_a=1; input_b=1; #10;
        $display("V03 VIOLATION reset=1 enable=1 a=1 b=1  expected=0 observed=%b -> %s",
                 out, (out === 1'b0) ? "PASS" : "FAIL");

        $finish;
    end
endmodule
