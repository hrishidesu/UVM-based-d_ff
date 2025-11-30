class dFF_scoreboard extends uvm_scoreboard;

// 1. Factory Registration
    `uvm_component_utils(dFF_scoreboard)

// 2. Analysis Implementation Port (The Receiver)
// The Monitor "writes" to this port. We must implement the logic.
// Syntax: uvm_analysis_imp #(DataType, ClassType)
    uvm_analysis_imp #(dFF_transaction, dFF_scoreboard) mon_imp;

// 3. Queue to store expected data (Golden Reference)
    dFF_transaction history_queue[$];

// 4. Constructor
    function new(string name = "dFF_scoreboard", uvm_component parent = null);
        super.new(name, parent);
        mon_imp = new("mon_imp", this);
    endfunction

// 5. The Write Function (Callback)
// This triggers AUTOMATICALLY whenever the Monitor calls .write()
    function void write(dFF_transaction trans);
        dFF_transaction prev_trans;

        `uvm_info("SCB", $sformatf("Received: din=%0h, qout=%0h", trans.din, trans.qout), UVM_LOW)


// A. Store the current transaction for checking later
        history_queue.push_back(trans);

// B. Check Logic: Do we have enough history?
// Since latency is 1 cycle, we need at least 2 items to compare
        if(history_queue.size() > 1) begin

// Get the oldest item (from 1 cycle ago)
            prev_trans = history_queue[0];

// C. Compare: Does CURRENT Output match PREVIOUS Input?
            if(trans.qout !== prev_trans.din) begin
                `uvm_error("SCB", $sformatf("Mismatch! Expected: %0h, Got: %0h", prev_trans.din, trans.qout))
            end else begin
                `uvm_info("SCB", "PASS! Data captured correctly.", UVM_LOW)
            end

// D. Remove the checked item to keep memory clean
            void'(history_queue.pop_front());
        end
    endfunction
endclass