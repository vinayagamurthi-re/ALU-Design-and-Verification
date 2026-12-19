
module alu_coverage (

    input logic clk,
    input logic [7:0] A,
    input logic [7:0] B,
    input logic [2:0] opcode,
    input logic [7:0] result

);

    // Functional coverage group
    covergroup alu_cg @(posedge clk);

        // Cover all eight ALU operations
        cp_opcode: coverpoint opcode {
            bins ADD = {3'b000};
            bins SUB = {3'b001};
            bins AND_OP = {3'b010};
            bins OR_OP = {3'b011};
            bins XOR_OP = {3'b100};
            bins NOT_OP = {3'b101};
            bins SLL = {3'b110};
            bins SRL = {3'b111};
        }

        // Classify operand A
        cp_operand_A: coverpoint A {
            bins zero = {8'h00};
            bins low = {[8'h01:8'h3F]};
            bins middle = {[8'h40:8'h7F]};
            bins high = {[8'h80:8'hFF]};
        }

        // Classify operand B
        cp_operand_B: coverpoint B {
            bins zero = {8'h00};
            bins low = {[8'h01:8'h3F]};
            bins middle = {[8'h40:8'h7F]};
            bins high = {[8'h80:8'hFF]};
        }

        // Classify ALU result
        cp_result: coverpoint result {
            bins zero = {8'h00};
            bins positive = {[8'h01:8'h7F]};
            bins negative = {[8'h80:8'hFF]};
        }

        // Cover all shift amounts
        cp_shift_amount: coverpoint B[2:0] {
            bins shift_zero = {0};
            bins shift_one = {1};
            bins shift_middle = {[2:6]};
            bins shift_seven = {7};
        }

        // Cross coverage: operation versus result category
        operation_result_cross:
            cross cp_opcode, cp_result;

    endgroup

    // Construct the coverage group
    alu_cg coverage_group = new();

endmodule
