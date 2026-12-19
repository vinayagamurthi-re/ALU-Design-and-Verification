class alu_sequence extends uvm_sequence #(alu_sequence_item);

    `uvm_object_utils(alu_sequence)

    function new(string name = "alu_sequence");
        super.new(name);
    endfunction

    virtual task body();

        alu_sequence_item req;

        repeat (500) begin

            req = alu_sequence_item::type_id::create("req");

            start_item(req);

            if (!req.randomize()) begin
                `uvm_fatal("RAND_FAIL", "ALU transaction randomization failed")
            end

            finish_item(req);

            `uvm_info("ALU_SEQUENCE",
                $sformatf("A=%0d B=%0d opcode=%03b",
                          req.A, req.B, req.opcode),
                UVM_MEDIUM)

        end

    endtask

endclass
