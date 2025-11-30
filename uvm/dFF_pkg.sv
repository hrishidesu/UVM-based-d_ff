package dFF_pkg;

// 1. Import standard UVM library
    import uvm_pkg::*;

// 2. Include UVM Macros (crucial for `uvm_component_utils)
    `include "uvm_macros.svh"

// 3. Include our files in dependency order
// Data Object
    `include "dFF_transaction.sv"
    `include "dFF_sequence.sv"

// Components (Bottom-Up)
    `include "dFF_driver.sv"
    `include "dFF_monitor.sv"
    `include "dFF_sequencer.sv"
    `include "dFF_agent.sv"
    `include "dFF_scoreboard.sv"
    `include "dFF_env.sv"
// The Commander (Test)
    `include "dFF_test.sv"

endpackage