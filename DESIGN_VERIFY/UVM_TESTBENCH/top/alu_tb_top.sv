
`timescale 1ns/1ps

module alu_tb_top;

    import uvm_pkg::*;
    import alu_uvm_pkg::*;

    // Testbench clock
    bit clk = 0;

    always #5 clk = ~clk;

    // ALU interface
    alu_if alu_vif(clk);

    // DUT instance
    alu dut (
        .A        (alu_vif.A),
        .B        (alu_vif.B),
        .opcode   (alu_vif.opcode),
        .result   (alu_vif.result),
        .carry    (alu_vif.carry),
        .negative (alu_vif.negative),
        .zero     (alu_vif.zero),
        .overflow (alu_vif.overflow)
    );

    // Waveform generation
    initial begin
        $dumpfile("DESIGN_VERIFY/UVM_TESTBENCH/sim/alu_uvm_waveform.vcd");
        $dumpvars(0, alu_tb_top);
    end

    // Start UVM test
    initial begin

        uvm_config_db#(virtual alu_if)::set(
            null,
            "*",
            "vif",
            alu_vif
        );

        run_test("alu_test");

    end

endmodule
