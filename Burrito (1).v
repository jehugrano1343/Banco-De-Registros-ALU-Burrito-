module Burrito(
    input clk,
    input [17:0] instr
);
    wire [4:0] op1, op2, rdest;
    wire [2:0] operacion;

    assign op1       = instr[17:13];
    assign op2       = instr[12:8];
    assign rdest     = instr[7:3];
    assign operacion = instr[2:0];

    wire [7:0] A, B, R;

    BancoRegistros BR(
        .clk(clk),
        .we(1'b1), 
        .raddr1(op1),
        .raddr2(op2),
        .waddr(rdest),
        .wdata(R),
        .rdata1(A),
        .rdata2(B)
    );

    ALU alu(
        .A(A),
        .B(B),
        .op(operacion),
        .R(R)
    );
endmodule
