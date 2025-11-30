class dFF_sequence extends uvm_sequence #(dFF_transaction);

//Factory Registration
// Note: Sequences are Objects (transient), not Components (static)
    `uvm_object_utils(dFF_sequence)

//Constructors
    function new(string name = "dFF_sequence");
        super.new(name);
    endfunction

// Body Task
// This runs automatically when the test starts this sequence.
task body();
// 'req' is a built-in variable in uvm_sequence used to hold transactions
    
    repeat(10) begin // send 10 packets
// A. Create a new transaction item
        req = dFF_transaction::type_id::create("req");

// B. Wait for Driver (The Handshake Start)
// This pauses until the driver calls get_next_item()
        start_item(req);

// C. Randomize data
        if(!req.randomize()) begin
            `uvm_error("SEQ", "Randomization failed")
        end

// D. Send to Driver (The Handshake End)
        finish_item(req);
    end
endtask

endclass