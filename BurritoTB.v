`timescale 1ns/1ps
module BurritoTB;
    reg clk;
    reg [17:0] instr;

    Burrito dut(.clk(clk), .instr(instr));

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        // precarga del banco de registros
        dut.BR.regs[1] = 8'd10;
        dut.BR.regs[2] = 8'd5;
        dut.BR.regs[3] = 8'd7;

        #10;
        // instrucción: R[4] = R[1] + R[2]
        instr = {5'd1, 5'd2, 5'd4, 3'b000};  
        #10;

        // instrucción: R[5] = R[1] - R[3]
        instr = {5'd1, 5'd3, 5'd5, 3'b001};  
        #10;

        // instrucción: R[6] = R[2] & R[3]
        instr = {5'd2, 5'd3, 5'd6, 3'b010};  
        #10;

        $stop;
    end
endmodule
