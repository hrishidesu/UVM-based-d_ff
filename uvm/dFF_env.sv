class dFF_env extends uvm_env;

// 1. Factory Registration
    `uvm_component_utils(dFF_env)

// 2. Child Components
    dFF_agent  agent;
    dFF_scoreboard scoreboard;

// 3. Constructor
    function new(string name = "dFF_env", uvm_component parent = null);
        super.new(name, parent);
    endfunction

// 4. Build Phase
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

// Create the children
        agent = dFF_agent::type_id::create("agent", this);
        scoreboard = dFF_scoreboard::type_id::create("scoreboard", this);
    endfunction

// 5. Connect Phase (The Wiring)
    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);

// Connect Monitor's "Output" -> Scoreboard's "Input"
        agent.monitor.mon_port.connect(scoreboard.mon_imp);
    endfunction
endclass
