class alu_monitor extends uvm_monitor;

    `uvm_component_utils(alu_monitor)

    virtual alu_if vif;

    uvm_analysis_port #(alu_sequence_item) analysis_port;

    function new(string name = "alu_monitor",
                 uvm_component parent = null);
        super.new(name, parent);
        analysis_port = new("analysis_port", this);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        if (!uvm_config_db#(virtual alu_if)::get(
                this, "", "vif", vif)) begin
            `uvm_fatal("NO_VIF", "ALU virtual interface not found")
        end
    endfunction

    virtual task run_phase(uvm_phase phase);

        alu_sequence_item item;

        // Wait until the first transaction has been driven
        @(negedge vif.clk);

        forever begin

            @(posedge vif.clk);
            #1step;

            item = alu_sequence_item::type_id::create("item");

            item.A      = vif.A;
            item.B      = vif.B;
            item.opcode = vif.opcode;

            item.result   = vif.result;
            item.carry    = vif.carry;
            item.negative = vif.negative;
            item.zero     = vif.zero;
            item.overflow = vif.overflow;

            `uvm_info("ALU_MONITOR",
                $sformatf("A=%0d B=%0d opcode=%03b result=%0d",
                          item.A, item.B, item.opcode, item.result),
                UVM_MEDIUM)

            analysis_port.write(item);

        end

    endtask

endclass