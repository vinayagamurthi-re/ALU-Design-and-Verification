class alu_test extends uvm_test;

    `uvm_component_utils(alu_test)

    alu_env env;

    function new(string name = "alu_test",
                 uvm_component parent = null);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        env = alu_env::type_id::create("env", this);
    endfunction

    task run_phase(uvm_phase phase);

        alu_directed_sequence directed_seq;
        alu_sequence random_seq;

        phase.raise_objection(this);

        `uvm_info("ALU_TEST",
                  "Starting ALU verification",
                  UVM_LOW)

        // Run directed tests
        `uvm_info("ALU_TEST",
                  "Starting directed sequence",
                  UVM_LOW)

        directed_seq =
            alu_directed_sequence::type_id::create("directed_seq");

        directed_seq.start(env.agent.sequencer);

        // Run randomized tests
        `uvm_info("ALU_TEST",
                  "Starting random sequence",
                  UVM_LOW)

        random_seq =
            alu_sequence::type_id::create("random_seq");

        random_seq.start(env.agent.sequencer);

        // Allow monitor to sample the final transaction
        @(negedge env.agent.driver.vif.clk);

        `uvm_info("ALU_TEST",
                  "ALU verification completed",
                  UVM_LOW)

        phase.drop_objection(this);

    endtask

endclass
