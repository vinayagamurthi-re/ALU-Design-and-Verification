interface alu_if(input logic clk);

    // DUT inputs
    logic [7:0] A;
    logic [7:0] B;
    logic [2:0] opcode;

    // DUT outputs
    logic [7:0] result;
    logic carry;
    logic negative;
    logic zero;
    logic overflow;

endinterface
