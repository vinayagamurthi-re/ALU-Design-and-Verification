
module alu_scoreboard;

    integer pass_count = 0;
    integer fail_count = 0;

    task automatic check_result(

        input logic [7:0] actual_result,
        input logic       actual_carry,
        input logic       actual_negative,
        input logic       actual_zero,
        input logic       actual_overflow,

        input logic [7:0] expected_result,
        input logic       expected_carry,
        input logic       expected_negative,
        input logic       expected_zero,
        input logic       expected_overflow

    );

        begin

            if ({
                actual_result,
                actual_carry,
                actual_negative,
                actual_zero,
                actual_overflow
            } === {
                expected_result,
                expected_carry,
                expected_negative,
                expected_zero,
                expected_overflow
            }) begin

                pass_count++;



            end
            else begin

                fail_count++;

                $display("[FAIL] ALU OUTPUT MISMATCH");

                $display(
                    "Expected: Result=%h Carry=%b Negative=%b Zero=%b Overflow=%b",
                    expected_result,
                    expected_carry,
                    expected_negative,
                    expected_zero,
                    expected_overflow
                );

                $display(
                    "Actual:   Result=%h Carry=%b Negative=%b Zero=%b Overflow=%b",
                    actual_result,
                    actual_carry,
                    actual_negative,
                    actual_zero,
                    actual_overflow
                );

            end

        end

    endtask


    task automatic report;

        begin

            $display("");
            $display("================================");
            $display("       SCOREBOARD REPORT");
            $display("================================");

            $display("PASS COUNT : %0d", pass_count);
            $display("FAIL COUNT : %0d", fail_count);
            $display("TOTAL      : %0d", pass_count + fail_count);

            if (fail_count == 0)
                $display("RESULT     : ALL TESTS PASSED");
            else
                $display("RESULT     : VERIFICATION FAILED");

            $display("================================");

        end

    endtask

endmodule
