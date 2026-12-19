class alu_directed_sequence extends uvm_sequence #(alu_sequence_item);

    `uvm_object_utils(alu_directed_sequence)

    function new(string name = "alu_directed_sequence");
        super.new(name);
    endfunction

    // Task to send one directed transaction
    task send_case(
        input bit [7:0] test_A,
        input bit [7:0] test_B,
        input bit [2:0] test_opcode
    );

        alu_sequence_item req;

        req = alu_sequence_item::type_id::create("req");

        start_item(req);

        req.A      = test_A;
        req.B      = test_B;
        req.opcode = test_opcode;

        finish_item(req);

        `uvm_info("DIRECTED_SEQUENCE",
            $sformatf("A=%02h B=%02h opcode=%03b",
                      test_A, test_B, test_opcode),
            UVM_MEDIUM)

    endtask

    virtual task body();

        `uvm_info("DIRECTED_SEQUENCE",
                  "Starting directed ALU tests", UVM_LOW)

        // ADD tests
        send_case(8'h05, 8'h03, 3'b000);
        send_case(8'hFF, 8'h01, 3'b000);
        send_case(8'h7F, 8'h01, 3'b000);
        send_case(8'h80, 8'h80, 3'b000);

        // SUB tests
        send_case(8'h05, 8'h03, 3'b001);
        send_case(8'h03, 8'h05, 3'b001);
        send_case(8'h80, 8'h01, 3'b001);
        send_case(8'h7F, 8'hFF, 3'b001);

        // AND test
        send_case(8'hF0, 8'h0F, 3'b010);

        // OR test
        send_case(8'h80, 8'h01, 3'b011);

        // XOR test
        send_case(8'hAA, 8'hFF, 3'b100);

        // NOT test
        send_case(8'h00, 8'h00, 3'b101);

        // Shift Left Logical tests
        send_case(8'h81, 8'h01, 3'b110);
        send_case(8'h03, 8'h07, 3'b110);
        send_case(8'h81, 8'h00, 3'b110);

        // Shift Right Logical tests
        send_case(8'h81, 8'h01, 3'b111);
        send_case(8'h03, 8'h02, 3'b111);
        send_case(8'h81, 8'h00, 3'b111);

// Additional cross-coverage tests
send_case(8'h00, 8'h00, 3'b011); // OR produces zero
send_case(8'hAA, 8'hAA, 3'b100); // XOR produces zero
        `uvm_info("DIRECTED_SEQUENCE",
                  "Directed ALU tests completed", UVM_LOW)

    endtask

endclass
