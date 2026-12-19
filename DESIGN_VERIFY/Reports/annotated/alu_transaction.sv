//      // verilator_coverage annotation

 001001 class alu_transaction;

            // Randomized ALU inputs
            rand bit [7:0] A;
            rand bit [7:0] B;
            rand bit [2:0] opcode;

            // Constraint: all eight ALU operations are legal
            constraint valid_opcode {
                opcode inside {[3'b000:3'b111]};
            }

            // Display generated transaction
%000000     function void display();

%000000         $display(
                    "A = %h | B = %h | OPCODE = %b",
%000000             A, B, opcode
                );

            endfunction

        endclass
