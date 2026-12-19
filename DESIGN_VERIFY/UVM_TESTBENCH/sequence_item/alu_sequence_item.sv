class alu_sequence_item extends uvm_sequence_item;

    // ALU input transaction
    rand bit [7:0] A;
    rand bit [7:0] B;
    rand bit [2:0] opcode;

    // Observed ALU outputs
    bit [7:0] result;
    bit carry;
    bit negative;
    bit zero;
    bit overflow;

    // Register transaction with UVM factory
    `uvm_object_utils_begin(alu_sequence_item)
        `uvm_field_int(A,        UVM_ALL_ON)
        `uvm_field_int(B,        UVM_ALL_ON)
        `uvm_field_int(opcode,   UVM_ALL_ON)
        `uvm_field_int(result,   UVM_ALL_ON)
        `uvm_field_int(carry,    UVM_ALL_ON)
        `uvm_field_int(negative, UVM_ALL_ON)
        `uvm_field_int(zero,     UVM_ALL_ON)
        `uvm_field_int(overflow, UVM_ALL_ON)
    `uvm_object_utils_end

    // Constructor
    function new(string name = "alu_sequence_item");
        super.new(name);
    endfunction

    // All eight ALU operations are valid
    constraint valid_opcode {
        opcode inside {[3'b000:3'b111]};
    }

endclass
