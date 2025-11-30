class dFF_agent extends uvm_agent;

//Factory Registration
    `uvm_component_utils(dFF_agent)

//Declare child components
    dFF_driver                          driver;
    uvm_sequencer #(dFF_transaction)    sequencer;
    dFF_monitor                         monitor;

//Constructor
    function new(string name = "dFF_agent", uvm_component parent = null);
        super.new(name, parent);
    endfunction

//Build Phase
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

// Monitor is ALWAYS created (Passive or Active)
        monitor = dFF_monitor::type_id::create("monitor", this);

// Driver/Sequencer are ONLY created if Active
        if(get_is_active() == UVM_ACTIVE) begin
            driver = dFF_driver::type_id::create("driver", this);
            sequencer = dFF_sequencer#(dFF_transaction)::type_id::create("sequencer", this);
        end
    endfunction

//Connect Phase
    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);

        if(get_is_active() == UVM_ACTIVE) begin
// Connect Driver's "seq_item_port" to Sequencer's "seq_item_export"
            driver.seq_item_port.connect(sequencer.seq_item_export);
        end
    endfunction 
endclass