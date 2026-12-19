//      // verilator_coverage annotation

        `timescale 1ns/1ps

        module alu_tb;

 001276     logic [7:0] A;
 262384     logic [7:0] B;
 000299     logic [2:0] opcode;
 525307      logic clk;

             integer unsigned a;
             integer unsigned b;
             integer unsigned op;

             alu_transaction txn;

 151552     wire [7:0] result;
 033461     wire carry, negative, zero, overflow;

 151552     wire [7:0] expected_result;
 033461     wire expected_carry;
 021765     wire expected_negative;
 012222     wire expected_zero;
 000568     wire expected_overflow;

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
 525306     task automatic run_test(
                input logic [7:0] test_A,
                input logic [7:0] test_B,
                input logic [2:0] test_opcode
            );

 525306         begin
 525306             A = test_A;
 525306             B = test_B;
 525306             opcode = test_opcode;

 525306             #1;

 525306             sb.check_result(
 525306                 result, carry, negative, zero, overflow,
 525306                 expected_result, expected_carry,
 525306                 expected_negative, expected_zero,
 525306                 expected_overflow
                    );

                end

            endtask

%000001     initial begin
%000001       txn = new();
%000001         $display("================================");
%000001         $display("       ALU VERIFICATION");
%000001         $display("================================");

%000001         A = 0;
%000001         B = 0;
%000001         opcode = 0;

%000001         #1;

                // Directed tests: all eight operations
%000001         run_test(8'h05, 8'h03, 3'b000); // ADD
%000001         run_test(8'h09, 8'h03, 3'b001); // SUB
%000001         run_test(8'hF0, 8'h0F, 3'b010); // AND
%000001         run_test(8'hF0, 8'h0F, 3'b011); // OR
%000001         run_test(8'hAA, 8'h55, 3'b100); // XOR
%000001         run_test(8'h55, 8'h00, 3'b101); // NOT
%000001         run_test(8'h81, 8'h02, 3'b110); // SLL
%000001         run_test(8'h81, 8'h02, 3'b111); // SRL

                // Arithmetic boundary tests
%000001         run_test(8'hFF, 8'h01, 3'b000); // ADD carry
%000001         run_test(8'h00, 8'h01, 3'b001); // SUB borrow
%000001         run_test(8'h7F, 8'h01, 3'b000); // ADD overflow
%000001         run_test(8'h80, 8'h01, 3'b001); // SUB overflow

                // Zero and negative flag tests
%000001         run_test(8'h00, 8'h00, 3'b010); // Zero result
%000001         run_test(8'h80, 8'h00, 3'b010); // Negative result

                // Shift boundary tests
%000001         run_test(8'h81, 8'h00, 3'b110); // SLL by zero
%000001         run_test(8'h81, 8'h00, 3'b111); // SRL by zero
%000001         run_test(8'h81, 8'h07, 3'b110); // SLL by seven
%000001         run_test(8'h81, 8'h07, 3'b111); // SRL by seven

                // Exhaustive verification
%000001 $display("");
%000001 $display("================================");
%000001 $display("   EXHAUSTIVE VERIFICATION");
%000001 $display("================================");

%000008 for (op = 0; op < 8; op = op + 1) begin

~002048     for (a = 0; a < 256; a = a + 1) begin

 524288         for (b = 0; b < 256; b = b + 1) begin

 524288             run_test(
 524288                 a[7:0],
 524288                 b[7:0],
 524288                 op[2:0]
                    );

                end

            end

        end

%000001 $display("EXHAUSTIVE TESTING COMPLETED");

        // =================================
        // CONSTRAINED-RANDOM VERIFICATION
        // =================================

%000001 $display("");
%000001 $display("================================");
%000001 $display("  RANDOMIZED VERIFICATION");
%000001 $display("================================");

~001000 repeat (1000) begin

 001000     if (txn.randomize() == 0) begin
                $fatal(1, "Randomization failed");
            end

 001000     run_test(
 001000         txn.A,
 001000         txn.B,
 001000         txn.opcode
            );

        end

%000001 $display("RANDOMIZED TESTING COMPLETED");

        // Final report
%000001 sb.report();

%000001 $display("");
%000001 $display("================================");
%000001 $display(" FUNCTIONAL COVERAGE REPORT");
%000001 $display("================================");

%000001 $display(
            "Functional Coverage: %0.2f%%",
%000001     coverage_inst.coverage_group.get_coverage()
        );

%000001 $display("================================");

%000001 $finish;

            end
            // Verification sampling clock
%000000 initial begin
%000000     clk = 1'b0;
 1050614     forever #0.5 clk = ~clk;
        end

        endmodule
