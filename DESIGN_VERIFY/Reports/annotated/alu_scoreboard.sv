//      // verilator_coverage annotation

        module alu_scoreboard;

%000001     integer pass_count = 0;
%000001     integer fail_count = 0;

 525306     task automatic check_result(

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

 525306         begin

~525306             if ({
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
 525306             }) begin

 525306                 pass_count++;



                    end
%000000             else begin

%000000                 fail_count++;

%000000                 $display("[FAIL] ALU OUTPUT MISMATCH");

%000000                 $display(
                            "Expected: Result=%h Carry=%b Negative=%b Zero=%b Overflow=%b",
%000000                     expected_result,
%000000                     expected_carry,
%000000                     expected_negative,
%000000                     expected_zero,
%000000                     expected_overflow
                        );

%000000                 $display(
                            "Actual:   Result=%h Carry=%b Negative=%b Zero=%b Overflow=%b",
%000000                     actual_result,
%000000                     actual_carry,
%000000                     actual_negative,
%000000                     actual_zero,
%000000                     actual_overflow
                        );

                    end

                end

            endtask


%000001     task automatic report;

%000001         begin

%000001             $display("");
%000001             $display("================================");
%000001             $display("       SCOREBOARD REPORT");
%000001             $display("================================");

%000001             $display("PASS COUNT : %0d", pass_count);
%000001             $display("FAIL COUNT : %0d", fail_count);
%000001             $display("TOTAL      : %0d", pass_count + fail_count);

%000001             if (fail_count == 0)
%000001                 $display("RESULT     : ALL TESTS PASSED");
                    else
%000000                 $display("RESULT     : VERIFICATION FAILED");

%000001             $display("================================");

                end

            endtask

        endmodule
