`timescale 1ns / 1ps

module decode(
    input  [31:0] instruct_in,  // 32-bit instruction from Fetch Unit
    input  [7:0]  regA,         // 8-bit data coming FROM Register File (Port 1)
    input  [7:0]  regB,         // 8-bit data coming FROM Register File (Port 2)
    output [4:0]  read_addr1,   // 5-bit address sent TO Register File
    output [4:0]  read_addr2,   // 5-bit address sent TO Register File
    output reg [7:0] A,         // Operand A to ALU
    output reg [7:0] B          // Operand B to ALU
);

    wire [5:0] opcode;
    
    // Extract the pieces of the 32-bit instruction
    assign opcode     = instruct_in[31:26];
    assign read_addr1 = instruct_in[25:21]; // Extracts Address 1
    assign read_addr2 = instruct_in[20:16]; // Extracts Address 2

    // The 13 required if-else statements for operations 000100 to 010000
    always @(*) begin
        if(opcode == 6'b000100) begin
            A = regA; B = regB;
        end
        else if(opcode == 6'b000101) begin
            A = regA; B = regB;
        end
        else if(opcode == 6'b000110) begin
            A = regA; B = regB;
        end
        else if(opcode == 6'b000111) begin
            A = regA; B = regB;
        end
        else if(opcode == 6'b001000) begin
            A = regA; B = regB;
        end
        else if(opcode == 6'b001001) begin
            A = regA; B = regB;
        end
        else if(opcode == 6'b001010) begin
            A = regA; B = regB;
        end
        else if(opcode == 6'b001011) begin
            A = regA; B = regB;
        end
        else if(opcode == 6'b001100) begin
            A = regA; B = regB;
        end
        else if(opcode == 6'b001101) begin
            A = regA; B = regB;
        end
        else if(opcode == 6'b001110) begin
            A = regA; B = regB;
        end
        else if(opcode == 6'b001111) begin
            A = regA; B = regB;
        end
        else if(opcode == 6'b010000) begin
            A = regA; B = regB;
        end
        else begin
            // Default case for invalid or unhandled opcodes
            A = 8'b0; B = 8'b0;
        end
    end
endmodule