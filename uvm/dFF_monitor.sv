class dFF_monitor extends uvm_monitor;

//Factory Registration
    `uvm_component_utils(dFF_monitor)

//Virtual Interface
    virtual dFF_if vif;

//Analysis Port
    uvm_analysis_port #(dFF_transaction) mon_port;

//Placeholder for transaction
    dFF_transaction trans;

//Constructor
    function new(string name = "dFF_monitor", uvm_component parent = null);
        super.new(name, parent);
        // Initialize analysis port
        mon_port = new("mon_port", this);
    endfunction

//Build Phase
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if(!uvm_config_db#(virtual dFF_if)::get(this, "", "vif", vif)) begin
            `uvm_fatal("NOVIF", "Could not get virtual interface in monitor")
        end
    endfunction

//Run Phase
    task run_phase(uvm_phase phase);
        forever begin
// A. Sync to hardware clock
            @(posedge vif.clk);
// B. Create a container for the data
            trans = dFF_transaction::type_id::create("trans");
// C. Sample the hardware signals
            trans.din = vif.din;
            trans.qout = vif.qout;
// D. Broadcast the transaction to scoreboard
            `uvm_info("MON", $sformatf("Saw: din=%0h, qout=%0h", trans.din, trans.qout), UVM_LOW)
            mon_port.write(trans);
        end
    endtask

endclass