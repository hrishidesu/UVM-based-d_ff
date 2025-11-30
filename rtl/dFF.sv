module dFF (
    input logic clk,
    input logic rst_n,
    input logic [1:0] din,
    output logic [1:0] qout
);

    always_ff @(posedge clk or negedge rst_n) begin
        if(!rst_n)
            qout <= 2'b00;
        else begin
            qout <= din;
        end
    end
endmodule