class dFF_sequencer extends uvm_sequencer #(dFF_transaction);

//Factory Registration
    `uvm_component_utils(dFF_sequencer)

//Constructors
    function new(string name="dFF_sequencer", uvm_component parent=null);
        super.new(name, parent);
    endfunction
endclass