class dFF_test extends uvm_test;

// 1. Factory Registration
    `uvm_component_utils(dFF_test);

// 2. The Environment Handle
    dFF_env env;

// 3. Constructor
    function new(string name = "dFF_test", uvm_component parent = null);
        super.new(name, parent);
    endfunction

// 4. Build Phase
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
// Create the Environment
        env = dFF_env::type_id::create("env", this);
    endfunction

// 5. Run Phase (The Main Execution)
    task run_phase(uvm_phase phase);

// A. Create the Sequence
        dFF_sequence seq = dFF_sequence::type_id::create("seq");

// B. Raise Objection (Stop simulation from ending immediately)
        phase.raise_objection(this);

// C. Start the Sequence on the Agent's Sequencer
// We drill down: env -> agent -> sequencer
        `uvm_info("TEST", "Starting Sequence...", UVM_LOW)
        seq.start(env.agent.sequencer);
        `uvm_info("TEST", "Sequence Finished", UVM_LOW) 

// D. Drop Objection (Allow simulation to end)
        phase.drop_objection(this);
    endtask
endclass    