module ALU(
    input  [7:0] A, B,
    input  [2:0] op,
    output reg [7:0] R
);
    always @(*) begin
        case(op)
            3'b000: R = A + B;   // suma
            3'b001: R = A - B;   // resta
            3'b010: R = A & B;   // AND
            3'b011: R = A | B;   // OR
            3'b100: R = A ^ B;   // XOR
            default: R = 8'b0;
        endcase
    end
endmodule
