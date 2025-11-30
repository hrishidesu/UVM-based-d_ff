class dFF_transaction extends uvm_sequence_item;

// Randomized Input Signals
    rand logic       rst_n;
    rand logic [1:0] din;
    rand int         cycles;
    
//Randomized Output Signals
    logic [1:0]      qout;

//Constraints
    constraint valid_data {
        din > 0;
    }
    constraint valid_time {
        cycles inside {[1:5]};
    }

//Factory Registration
    `uvm_object_utils_begin(dFF_transaction)
        `uvm_field_int(rst_n, UVM_ALL_ON)
        `uvm_field_int(din, UVM_ALL_ON)
        `uvm_field_int(cycles, UVM_ALL_ON)
        `uvm_field_int(qout, UVM_ALL_ON)
    `uvm_object_utils_end

//Constructors
    function new(string name = "dFF_transaction");
        super.new(name);
    endfunction

endclass
