class dFF_driver extends uvm_driver #(dFF_transaction);

//Factory Registration
    `uvm_component_utils(dFF_driver)

//Virtual Interface
    virtual dFF_if vif;

//Constructors
    function new(string name = "dFF_driver", uvm_component parent = null);
        super.new(name, parent);
    endfunction

//Build Phase
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

// Check if the "vif" handle was stored in the database
        if(!uvm_config_db#(virtual dFF_if)::get(this, "", "vif", vif)) begin
            `uvm_fatal("NOVIF", "Could not get virtual interface in config_db")
        end
    endfunction

//Run Phase
    task run_phase(uvm_phase phase);
        forever begin
// A. Get the next packet from the Sequencer (Blocking)
            seq_item_port.get_next_item(req);
// B. Drive the signals to the DUT pins
            drive_item(req);
// C. Indicate to the Sequencer that the item is done
            seq_item_port.item_done();
        end
    endtask

// Drive Item Task
    task drive_item(dFF_transaction item);
// Wait for clock edge to stay synchronous
        @(posedge vif.clk);
        `uvm_info("DRV", $sformatf("Driving din=%0h for %0d cycles", item.din, item.cycles), UVM_LOW)
// Drive the data inputs
        vif.din <= item.din;
// Hold for 'cycles' number of clocks
        repeat(item.cycles) @(posedge vif.clk);
// Optional: Clear input after driving
        vif.din <= 2'b00;
    endtask
endclass
