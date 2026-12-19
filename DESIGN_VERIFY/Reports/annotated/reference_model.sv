//      // verilator_coverage annotation

        module alu_reference_model (

 001276     input  logic [7:0] A,
 262384     input  logic [7:0] B,
 000299     input  logic [2:0] opcode,

 151552     output logic [7:0] expected_result,
 033461     output logic       expected_carry,
 021765     output logic       expected_negative,
 012222     output logic       expected_zero,
 000568     output logic       expected_overflow

        );

 032700     logic [8:0] temp;
 262384     logic [2:0] shift_amount;

 2101229     always_comb begin

 2101229         expected_result   = 8'h00;
 2101229         expected_carry    = 1'b0;
 2101229         expected_negative = 1'b0;
 2101229         expected_zero     = 1'b0;
 2101229         expected_overflow = 1'b0;

 2101229         temp = 9'h000;
 2101229         shift_amount = B[2:0];

 2101229         case (opcode)

                    // ADD
 262659             3'b000: begin
 262659                 temp = {1'b0, A} + {1'b0, B};

 262659                 expected_result = temp[7:0];
 262659                 expected_carry = temp[8];

 262659                 expected_overflow =
 262659                     (~(A[7] ^ B[7])) &
 262659                     (A[7] ^ expected_result[7]);
                    end

                    // SUB
 262656             3'b001: begin
 262656                 expected_result = A - B;
 262656                 expected_carry = (A >= B);

 262656                 expected_overflow =
 262656                     (A[7] ^ B[7]) &
 262656                     (A[7] ^ expected_result[7]);
                    end

                    // AND
 262656             3'b010: begin
 262656                 expected_result = A & B;
                    end

                    // OR
 262644             3'b011: begin
 262644                 expected_result = A | B;
                    end

                    // XOR
 262648             3'b100: begin
 262648                 expected_result = A ^ B;
                    end

                    // NOT
 262650             3'b101: begin
 262650                 expected_result = ~A;
                    end

                    // Shift Left Logical
 262660             3'b110: begin
 262660                 expected_result = A << shift_amount;

 229824                 if (shift_amount != 0)
 229824                     expected_carry = A[8 - shift_amount];
                    end

                    // Shift Right Logical
 262656             3'b111: begin
 262656                 expected_result = A >> shift_amount;

 229808                 if (shift_amount != 0)
 229808                     expected_carry = A[shift_amount - 1];
                    end

%000000             default: begin
%000000                 expected_result = 8'h00;
                    end

                endcase

                // Common status flags
 2101229         expected_negative = expected_result[7];
 2101229         expected_zero = (expected_result == 8'h00);

            end

        endmodule
