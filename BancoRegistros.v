module BancoRegistros(
    input clk,
    input we, // write enable
    input [4:0] raddr1, raddr2, waddr,
    input [7:0] wdata,
    output [7:0] rdata1, rdata2
);
    reg [7:0] regs [31:0];

    assign rdata1 = regs[raddr1];
    assign rdata2 = regs[raddr2];

    always @(posedge clk) begin
        if (we)
            regs[waddr] <= wdata;
    end
endmodule
