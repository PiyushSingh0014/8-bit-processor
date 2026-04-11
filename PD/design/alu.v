module ALU (
    input [5:0] opcode,
    input [7:0] A,
    input [7:0] B,
    output reg [7:0] C
);
    always @(*) begin
        C = 8'b00000000; // Default

        case (opcode)
            6'b000100: C = A + B;       // ADD
            6'b000101: C = A - B;       // SUB
            6'b001001: C = A | B;       // OR  
            6'b001010: C = A ^ B;       // XOR
            6'b001110: C = ~A;          // NOT (Uses only operand A)
            default:   C = 8'b00000000;
        endcase
    end
endmodule
