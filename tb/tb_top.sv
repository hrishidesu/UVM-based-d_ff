module tb_top;

// 1. Import UVM and Our Package
    import uvm_pkg::*;
    import dFF_pkg::*;

// 2. Clock Generation
bit clk;
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

// 3. Interface (The Cable)
    dFF_if vif(clk);

// 4. DUT (The Chip)
    dFF u_dut (
        .clk (clk),
        .rst_n (vif.rst_n),
        .din (vif.din),
        .qout (vif.qout)
    );

// 5. UVM Startup
    initial begin

// A. Store the Interface in the Database
// This allows the Driver/Monitor to find it later.
        uvm_config_db #(virtual dFF_if)::set(null, "*", "vif", vif);

// B. Run the Test
// This looks for "dFF_test" inside the package and runs it.
        run_test("dFF_test");
    end

    initial begin
        $dumpfile("uvm_wave.vcd");
        $dumpvars(0, tb_top);
    end
    
endmodule