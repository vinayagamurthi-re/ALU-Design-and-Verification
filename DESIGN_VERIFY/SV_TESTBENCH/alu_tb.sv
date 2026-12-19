
`timescale 1ns/1ps

module alu_tb;

    logic [7:0] A;
    logic [7:0] B;
    logic [2:0] opcode;
     logic clk;

     integer unsigned a;
     integer unsigned b;
     integer unsigned op;

     alu_transaction txn;

    wire [7:0] result;
    wire carry, negative, zero, overflow;

    wire [7:0] expected_result;
    wire expected_carry;
    wire expected_negative;
    wire expected_zero;
    wire expected_overflow;

    // DUT
    alu dut (
        .A(A),
        .B(B),
        .opcode(opcode),
        .result(result),
        .carry(carry),
        .negative(negative),
        .zero(zero),
        .overflow(overflow)
    );

    // Reference Model
    alu_reference_model ref_model (
        .A(A),
        .B(B),
        .opcode(opcode),
        .expected_result(expected_result),
        .expected_carry(expected_carry),
        .expected_negative(expected_negative),
        .expected_zero(expected_zero),
        .expected_overflow(expected_overflow)
    );

    // Scoreboard
    alu_scoreboard sb();
    // Assertion checker
alu_assertions assertions (
    .clk(clk),
    .A(A),
    .B(B),
    .opcode(opcode),
    .result(result),
    .carry(carry),
    .negative(negative),
    .zero(zero),
    .overflow(overflow)
);

// Functional coverage
alu_coverage coverage_inst (
    .clk(clk),
    .A(A),
    .B(B),
    .opcode(opcode),
    .result(result)
);

    // Test task
    task automatic run_test(
        input logic [7:0] test_A,
        input logic [7:0] test_B,
        input logic [2:0] test_opcode
    );

        begin
            A = test_A;
            B = test_B;
            opcode = test_opcode;

            #1;

            sb.check_result(
                result, carry, negative, zero, overflow,
                expected_result, expected_carry,
                expected_negative, expected_zero,
                expected_overflow
            );

        end

    endtask

    initial begin
      txn = new();
        $display("================================");
        $display("       ALU VERIFICATION");
        $display("================================");

        A = 0;
        B = 0;
        opcode = 0;

        #1;

        // Directed tests: all eight operations
        run_test(8'h05, 8'h03, 3'b000); // ADD
        run_test(8'h09, 8'h03, 3'b001); // SUB
        run_test(8'hF0, 8'h0F, 3'b010); // AND
        run_test(8'hF0, 8'h0F, 3'b011); // OR
        run_test(8'hAA, 8'h55, 3'b100); // XOR
        run_test(8'h55, 8'h00, 3'b101); // NOT
        run_test(8'h81, 8'h02, 3'b110); // SLL
        run_test(8'h81, 8'h02, 3'b111); // SRL

        // Arithmetic boundary tests
        run_test(8'hFF, 8'h01, 3'b000); // ADD carry
        run_test(8'h00, 8'h01, 3'b001); // SUB borrow
        run_test(8'h7F, 8'h01, 3'b000); // ADD overflow
        run_test(8'h80, 8'h01, 3'b001); // SUB overflow

        // Zero and negative flag tests
        run_test(8'h00, 8'h00, 3'b010); // Zero result
        run_test(8'h80, 8'h00, 3'b010); // Negative result

        // Shift boundary tests
        run_test(8'h81, 8'h00, 3'b110); // SLL by zero
        run_test(8'h81, 8'h00, 3'b111); // SRL by zero
        run_test(8'h81, 8'h07, 3'b110); // SLL by seven
        run_test(8'h81, 8'h07, 3'b111); // SRL by seven

        // Exhaustive verification
$display("");
$display("================================");
$display("   EXHAUSTIVE VERIFICATION");
$display("================================");

for (op = 0; op < 8; op = op + 1) begin

    for (a = 0; a < 256; a = a + 1) begin

        for (b = 0; b < 256; b = b + 1) begin

            run_test(
                a[7:0],
                b[7:0],
                op[2:0]
            );

        end

    end

end

$display("EXHAUSTIVE TESTING COMPLETED");

// =================================
// CONSTRAINED-RANDOM VERIFICATION
// =================================

$display("");
$display("================================");
$display("  RANDOMIZED VERIFICATION");
$display("================================");

repeat (1000) begin

    if (txn.randomize() == 0) begin
        $fatal(1, "Randomization failed");
    end

    run_test(
        txn.A,
        txn.B,
        txn.opcode
    );

end

$display("RANDOMIZED TESTING COMPLETED");

// Final report
sb.report();

$display("");
$display("================================");
$display(" FUNCTIONAL COVERAGE REPORT");
$display("================================");

$display(
    "Functional Coverage: %0.2f%%",
    coverage_inst.coverage_group.get_coverage()
);

$display("================================");

$finish;

    end
    // Verification sampling clock
initial begin
    clk = 1'b0;
    forever #0.5 clk = ~clk;
end

endmodule
