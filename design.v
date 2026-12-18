// design.v - Design under test (DUT)
// ASSUMPTION: Task 02 module is not available here, so this is a reconstruction
// of the Task 01 truth table. Replace with your own Task 02 file if names differ.
// Purely combinational: out = 1 only when reset=0, enable=1, input_a=1, input_b=1.
module and_gate_ctrl (
    input  reset,
    input  enable,
    input  input_a,
    input  input_b,
    output out
);
    assign out = (~reset) & enable & input_a & input_b;
endmodule
