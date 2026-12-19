package alu_uvm_pkg;

    import uvm_pkg::*;

    `include "uvm_macros.svh"

    // Transaction
    `include "alu_sequence_item.sv"
   // Sequences
`include "alu_sequence.sv"
`include "alu_directed_sequence.sv"


    // Agent components
    `include "alu_sequencer.sv"
    `include "alu_driver.sv"
    `include "alu_monitor.sv"
    `include "alu_agent.sv"


// Scoreboard and Functional Coverage
`include "alu_scoreboard.sv"
`include "alu_coverage.sv"

    // Environment
    `include "alu_env.sv"

    // Test
    `include "alu_test.sv"

endpackage
