`timescale 1ns/1ps

module tb_alu;

    reg  [7:0] A;
    reg  [7:0] B;
    reg  [2:0] opcode;

    wire [7:0] result;
    wire       carry;
    wire       negative;
    wire       zero;
    wire       overflow;

    integer test_count;
    integer errors;

    // Instantiate the ALU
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

    // Task to apply inputs and check expected outputs
    task check_alu;
        input [7:0] test_A;
        input [7:0] test_B;
        input [2:0] test_opcode;
        input [7:0] expected_result;
        input       expected_carry;
        input       expected_negative;
        input       expected_zero;
        input       expected_overflow;

        begin
            A = test_A;
            B = test_B;
            opcode = test_opcode;

            #1;

            test_count = test_count + 1;

            if ((result   !== expected_result)   ||
                (carry    !== expected_carry)    ||
                (negative !== expected_negative) ||
                (zero     !== expected_zero)     ||
                (overflow !== expected_overflow)) begin

                errors = errors + 1;

                $display("FAIL: Test %0d", test_count);
                $display("A=%h B=%h opcode=%b",
                         A, B, opcode);
                $display("Expected: result=%h C=%b N=%b Z=%b V=%b",
                         expected_result,
                         expected_carry,
                         expected_negative,
                         expected_zero,
                         expected_overflow);
                $display("Actual:   result=%h C=%b N=%b Z=%b V=%b",
                         result, carry, negative, zero, overflow);

            end
            else begin
                $display("PASS: Test %0d | A=%h B=%h opcode=%b result=%h",
                         test_count, A, B, opcode, result);
            end
        end
    endtask

    initial begin

        test_count = 0;
        errors = 0;

        // Enable waveform recording
        $dumpfile("PROJECT/ALU/RTL_Design/Results/alu_waveform.vcd");
        $dumpvars(0, tb_alu);

        $display("-------------------------------------");
        $display("          ALU TEST START             ");
        $display("-------------------------------------");

        // ADD tests
        check_alu(8'h05, 8'h03, 3'b000,
                  8'h08, 0, 0, 0, 0);

        check_alu(8'hFF, 8'h01, 3'b000,
                  8'h00, 1, 0, 1, 0);

        // Signed addition overflow
        check_alu(8'h7F, 8'h01, 3'b000,
                  8'h80, 0, 1, 0, 1);

        // SUB tests
        check_alu(8'h08, 8'h03, 3'b001,
                  8'h05, 1, 0, 0, 0);

        // Subtraction with borrow
        check_alu(8'h03, 8'h08, 3'b001,
                  8'hFB, 0, 1, 0, 0);

        // Signed subtraction overflow
        check_alu(8'h80, 8'h01, 3'b001,
                  8'h7F, 1, 0, 0, 1);

        // AND
        check_alu(8'hF0, 8'h0F, 3'b010,
                  8'h00, 0, 0, 1, 0);

        // OR
        check_alu(8'h80, 8'h01, 3'b011,
                  8'h81, 0, 1, 0, 0);

        // XOR
        check_alu(8'hAA, 8'hAA, 3'b100,
                  8'h00, 0, 0, 1, 0);

        // NOT A
        check_alu(8'h05, 8'h00, 3'b101,
                  8'hFA, 0, 1, 0, 0);

        // Shift Left Logical
        check_alu(8'h81, 8'h01, 3'b110,
                  8'h02, 1, 0, 0, 0);

        // Shift Right Logical
        check_alu(8'h81, 8'h01, 3'b111,
                  8'h40, 1, 0, 0, 0);

        // Shift by zero
        check_alu(8'hA5, 8'h00, 3'b110,
                  8'hA5, 0, 1, 0, 0);

        $display("-------------------------------------");
        $display("             TEST SUMMARY            ");
        $display("-------------------------------------");
        $display("Total tests : %0d", test_count);
        $display("Passed      : %0d", test_count - errors);
        $display("Failed      : %0d", errors);

        if (errors == 0)
            $display("RESULT: ALL TESTS PASSED");
        else
            $display("RESULT: TESTS FAILED");

        $display("-------------------------------------");

        $finish;
    end

endmodule
