class alu_env extends uvm_env;

    `uvm_component_utils(alu_env)

    alu_agent     agent;
    alu_scoreboard scoreboard;
    alu_coverage  coverage;

    function new(string name = "alu_env",
                 uvm_component parent = null);
        super.new(name, parent);
    endfunction

    // Create environment components
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        agent = alu_agent::type_id::create("agent", this);

        scoreboard =
            alu_scoreboard::type_id::create("scoreboard", this);

        coverage =
            alu_coverage::type_id::create("coverage", this);

    endfunction

    // Connect monitor to scoreboard and coverage
    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);

        agent.monitor.analysis_port.connect(
            scoreboard.analysis_export
        );

        agent.monitor.analysis_port.connect(
            coverage.analysis_export
        );

    endfunction

endclass
