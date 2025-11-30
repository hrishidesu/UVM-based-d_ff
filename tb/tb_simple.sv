module tb_simple;

    logic clk;
    logic rst_n;
    logic [1:0] din;
    logic [1:0] qout;

    dFF u_dut (
        .clk(clk),
        .rst_n(rst_n),
        .din(din),
        .qout(qout)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin

        $dumpfile("dFF_check.vcd");
        $dumpvars(0, tb_simple);

        rst_n = 0;
        din = 2'b00;
        #10;

        rst_n = 1;
        #10;

        din = 2'b11;
        #10;

        din = 2'b10;
        #10;

        rst_n = 0;
        #10;

        $finish;
    end
endmodule