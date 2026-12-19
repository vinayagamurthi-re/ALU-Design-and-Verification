//      // verilator_coverage annotation

        module alu_coverage (

 525307     input logic clk,
 001276     input logic [7:0] A,
 262384     input logic [7:0] B,
 000299     input logic [2:0] opcode,
 151552     input logic [7:0] result

        );

            // Functional coverage group
            covergroup alu_cg @(posedge clk);

                // Cover all eight ALU operations
                cp_opcode: coverpoint opcode {
 065665             bins ADD = {3'b000};
 065664             bins SUB = {3'b001};
 065664             bins AND_OP = {3'b010};
 065661             bins OR_OP = {3'b011};
 065662             bins XOR_OP = {3'b100};
 065662             bins NOT_OP = {3'b101};
 065665             bins SLL = {3'b110};
 065664             bins SRL = {3'b111};
                }

                // Classify operand A
                cp_operand_A: coverpoint A {
 002052             bins zero = {8'h00};
 129268             bins low = {[8'h01:8'h3F]};
 131317             bins middle = {[8'h40:8'h7F]};
 262670             bins high = {[8'h80:8'hFF]};
                }

                // Classify operand B
                cp_operand_B: coverpoint B {
 002058             bins zero = {8'h00};
 129279             bins low = {[8'h01:8'h3F]};
 131308             bins middle = {[8'h40:8'h7F]};
 262662             bins high = {[8'h80:8'hFF]};
                }

                // Classify ALU result
                cp_result: coverpoint result {
 023954             bins zero = {8'h00};
 267426             bins positive = {[8'h01:8'h7F]};
 233927             bins negative = {[8'h80:8'hFF]};
                }

                // Cover all shift amounts
                cp_shift_amount: coverpoint B[2:0] {
 065660             bins shift_zero = {0};
 065681             bins shift_one = {1};
 328289             bins shift_middle = {[2:6]};
 065677             bins shift_seven = {7};
                }

                // Cross coverage: operation versus result category
                operation_result_cross:
~053382             cross cp_opcode, cp_result;

            endgroup

            // Construct the coverage group
%000001     alu_cg coverage_group = new();

        endmodule
