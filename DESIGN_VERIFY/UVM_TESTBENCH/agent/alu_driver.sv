class alu_driver extends uvm_driver #(alu_sequence_item);

    `uvm_component_utils(alu_driver)

    // Virtual interface handle
    virtual alu_if vif;

    // Constructor
    function new(string name = "alu_driver",
                 uvm_component parent = null);
        super.new(name, parent);
    endfunction

    // Get virtual interface from UVM configuration database
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        if (!uvm_config_db#(virtual alu_if)::get(
                this, "", "vif", vif)) begin
            `uvm_fatal("NO_VIF", "ALU virtual interface not found")
        end
    endfunction

    // Receive and drive transactions
    virtual task run_phase(uvm_phase phase);

        alu_sequence_item req;

        forever begin

            seq_item_port.get_next_item(req);

            @(negedge vif.clk);

            vif.A      = req.A;
            vif.B      = req.B;
            vif.opcode = req.opcode;

            `uvm_info("ALU_DRIVER",
                $sformatf("Driving A=%0d B=%0d opcode=%03b",
                          req.A, req.B, req.opcode),
                UVM_MEDIUM)

            seq_item_port.item_done();

        end

    endtask

endclass
