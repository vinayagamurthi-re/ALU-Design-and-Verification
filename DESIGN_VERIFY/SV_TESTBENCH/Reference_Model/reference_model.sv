
module alu_reference_model (

    input  logic [7:0] A,
    input  logic [7:0] B,
    input  logic [2:0] opcode,

    output logic [7:0] expected_result,
    output logic       expected_carry,
    output logic       expected_negative,
    output logic       expected_zero,
    output logic       expected_overflow

);

    logic [8:0] temp;
    logic [2:0] shift_amount;

    always_comb begin

        expected_result   = 8'h00;
        expected_carry    = 1'b0;
        expected_negative = 1'b0;
        expected_zero     = 1'b0;
        expected_overflow = 1'b0;

        temp = 9'h000;
        shift_amount = B[2:0];

        case (opcode)

            // ADD
            3'b000: begin
                temp = {1'b0, A} + {1'b0, B};

                expected_result = temp[7:0];
                expected_carry = temp[8];

                expected_overflow =
                    (~(A[7] ^ B[7])) &
                    (A[7] ^ expected_result[7]);
            end

            // SUB
            3'b001: begin
                expected_result = A - B;
                expected_carry = (A >= B);

                expected_overflow =
                    (A[7] ^ B[7]) &
                    (A[7] ^ expected_result[7]);
            end

            // AND
            3'b010: begin
                expected_result = A & B;
            end

            // OR
            3'b011: begin
                expected_result = A | B;
            end

            // XOR
            3'b100: begin
                expected_result = A ^ B;
            end

            // NOT
            3'b101: begin
                expected_result = ~A;
            end

            // Shift Left Logical
            3'b110: begin
                expected_result = A << shift_amount;

                if (shift_amount != 0)
                    expected_carry = A[8 - shift_amount];
            end

            // Shift Right Logical
            3'b111: begin
                expected_result = A >> shift_amount;

                if (shift_amount != 0)
                    expected_carry = A[shift_amount - 1];
            end

            default: begin
                expected_result = 8'h00;
            end

        endcase

        // Common status flags
        expected_negative = expected_result[7];
        expected_zero = (expected_result == 8'h00);

    end

endmodule
