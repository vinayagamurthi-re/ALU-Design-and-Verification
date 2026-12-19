//      // verilator_coverage annotation
        `timescale 1ns/1ps

        module alu (
 001276     input  [7:0] A,
 262384     input  [7:0] B,
 000299     input  [2:0] opcode,

 151552     output reg [7:0] result,
 033461     output reg       carry,
 021765     output reg       negative,
 012222     output reg       zero,
 000568     output reg       overflow
        );

            // Internal signals
 261381     reg [8:0] arith_result;
 262384     reg [2:0] shift_amount;
 000125     reg       sub_mode;

 2101229     always @(*) begin

                // Default assignments
 2101229         result       = 8'b00000000;
 2101229         carry        = 1'b0;
 2101229         negative     = 1'b0;
 2101229         zero         = 1'b0;
 2101229         overflow     = 1'b0;
 2101229         arith_result = 9'b000000000;

 2101229         shift_amount = B[2:0];

                // Select addition or subtraction
 2101229         sub_mode = (opcode == 3'b001);

                // Shared 8-bit adder-subtractor
 2101229         arith_result =
 2101229             {1'b0, A} +
 2101229             {1'b0, (B ^ {8{sub_mode}})} +
 2101229             {8'b00000000, sub_mode};

 2101229         case (opcode)

                    // ADD
 262659             3'b000: begin
 262659                 result = arith_result[7:0];
 262659                 carry  = arith_result[8];

 262659                 overflow =
 262659                     ~(A[7] ^ B[7]) & (A[7] ^ result[7]);
                    end

                    // SUB
 262656             3'b001: begin
 262656                 result = arith_result[7:0];
 262656                 carry  = arith_result[8];

 262656                 overflow =
 262656                     (A[7] ^ B[7]) & (A[7] ^ result[7]);
                    end

                    // AND
 262656             3'b010: begin
 262656                 result = A & B;
                    end

                    // OR
 262644             3'b011: begin
 262644                 result = A | B;
                    end

                    // XOR
 262648             3'b100: begin
 262648                 result = A ^ B;
                    end

                    // NOT A
 262650             3'b101: begin
 262650                 result = ~A;
                    end

                    // Shift Left Logical
 262660             3'b110: begin
 262660                 result = A << shift_amount;

 229824                 if (shift_amount != 3'b000)
 229824                     carry = A[8 - shift_amount];
                    end

                    // Shift Right Logical
 262656             3'b111: begin
 262656                 result = A >> shift_amount;

 229808                 if (shift_amount != 3'b000)
 229808                     carry = A[shift_amount - 1'b1];
                    end

%000000             default: begin
%000000                 result   = 8'b00000000;
%000000                 carry    = 1'b0;
%000000                 overflow = 1'b0;
                    end

                endcase

                // Common status flags
 2101229         negative = result[7];
 2101229         zero     = (result == 8'b00000000);

            end

        endmodule
