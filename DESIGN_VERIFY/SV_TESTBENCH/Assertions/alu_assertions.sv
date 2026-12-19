
module alu_assertions (

    input logic clk,

    input logic [7:0] A,
    input logic [7:0] B,
    input logic [2:0] opcode,

    input logic [7:0] result,
    input logic carry,
    input logic negative,
    input logic zero,
    input logic overflow

);

    // Assertion 1: Zero flag must match the result
    property p_zero_flag;
        @(posedge clk)
        zero == (result == 8'h00);
    endproperty

    assert property (p_zero_flag)
        else $error("ASSERTION FAILED: Zero flag mismatch");


    // Assertion 2: Negative flag must match result MSB
    property p_negative_flag;
        @(posedge clk)
        negative == result[7];
    endproperty

    assert property (p_negative_flag)
        else $error("ASSERTION FAILED: Negative flag mismatch");


    // Assertion 3: Overflow must be zero for logical operations
    property p_logical_overflow;
        @(posedge clk)
        (opcode inside {3'b010, 3'b011, 3'b100, 3'b101})
        |-> (overflow == 1'b0);
    endproperty

    assert property (p_logical_overflow)
        else $error("ASSERTION FAILED: Unexpected logical overflow");


    // Assertion 4: Shift carry must be zero for shift amount zero
    property p_shift_zero_carry;
        @(posedge clk)
        ((opcode == 3'b110 || opcode == 3'b111) &&
         (B[2:0] == 3'b000))
        |-> (carry == 1'b0);
    endproperty

    assert property (p_shift_zero_carry)
        else $error("ASSERTION FAILED: Shift carry should be zero");


endmodule
