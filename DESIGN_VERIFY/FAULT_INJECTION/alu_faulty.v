`timescale 1ns/1ps

module alu (
    input  [7:0] A,
    input  [7:0] B,
    input  [2:0] opcode,

    output reg [7:0] result,
    output reg       carry,
    output reg       negative,
    output reg       zero,
    output reg       overflow
);

    // Internal signals
    reg [8:0] arith_result;
    reg [2:0] shift_amount;
    reg       sub_mode;

    always @(*) begin

        // Default assignments
        result       = 8'b00000000;
        carry        = 1'b0;
        negative     = 1'b0;
        zero         = 1'b0;
        overflow     = 1'b0;
        arith_result = 9'b000000000;

        shift_amount = B[2:0];

        // Select addition or subtraction
        sub_mode = (opcode == 3'b001);

        // Shared 8-bit adder-subtractor
        arith_result =
            {1'b0, A} +
            {1'b0, (B ^ {8{sub_mode}})} +
            {8'b00000000, sub_mode};

        case (opcode)

            // ADD
            3'b000: begin
                result = arith_result[7:0]^8'h01;
                carry  = arith_result[8];

                overflow =
                    ~(A[7] ^ B[7]) & (A[7] ^ result[7]);
            end

            // SUB
            3'b001: begin
                result = arith_result[7:0];
                carry  = arith_result[8];

                overflow =
                    (A[7] ^ B[7]) & (A[7] ^ result[7]);
            end

            // AND
            3'b010: begin
                result = A & B;
            end

            // OR
            3'b011: begin
                result = A | B;
            end

            // XOR
            3'b100: begin
                result = A ^ B;
            end

            // NOT A
            3'b101: begin
                result = ~A;
            end

            // Shift Left Logical
            3'b110: begin
                result = A << shift_amount;

                if (shift_amount != 3'b000)
                    carry = A[8 - shift_amount];
            end

            // Shift Right Logical
            3'b111: begin
                result = A >> shift_amount;

                if (shift_amount != 3'b000)
                    carry = A[shift_amount - 1'b1];
            end

            default: begin
                result   = 8'b00000000;
                carry    = 1'b0;
                overflow = 1'b0;
            end

        endcase

        // Common status flags
        negative = result[7];
        zero     = (result == 8'b00000000);

    end

endmodule
