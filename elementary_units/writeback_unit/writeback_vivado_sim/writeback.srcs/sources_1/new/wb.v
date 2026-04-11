`timescale 1ns / 1ps

module writeback(
    input  [31:0] instruct_in,  // 32-bit instruction
    input  [7:0]  data_in,      // Data coming from ALU or Data Memory
    output reg [7:0] data_out,  // 8-bit data output to be written
    output reg [4:0] reg_addr,  // 5-bit address for Register File
    output reg [7:0] mem_addr   // 8-bit address for Data Memory
);

    wire [5:0] opcode;
    assign opcode = instruct_in[31:26]; // Extract 6-bit opcode

    // 17 if-else statements as requested
    always @(*) begin
        // By default, the data output simply passes the input data through
        data_out = data_in;

        if (opcode == 6'b000000) begin
            reg_addr = instruct_in[15:11]; mem_addr = 8'bxxxxxxxx;
        end
        else if (opcode == 6'b000001) begin
            reg_addr = instruct_in[15:11]; mem_addr = 8'bxxxxxxxx;
        end
        else if (opcode == 6'b000010) begin
            reg_addr = instruct_in[15:11]; mem_addr = 8'bxxxxxxxx;
        end
        else if (opcode == 6'b000011) begin
            reg_addr = instruct_in[15:11]; mem_addr = 8'bxxxxxxxx;
        end
        else if (opcode == 6'b000100) begin
            reg_addr = instruct_in[15:11]; mem_addr = 8'bxxxxxxxx;
        end
        else if (opcode == 6'b000101) begin
            reg_addr = instruct_in[15:11]; mem_addr = 8'bxxxxxxxx;
        end
        else if (opcode == 6'b000110) begin
            reg_addr = instruct_in[15:11]; mem_addr = 8'bxxxxxxxx;
        end
        else if (opcode == 6'b000111) begin
            reg_addr = instruct_in[15:11]; mem_addr = 8'bxxxxxxxx;
        end
        else if (opcode == 6'b001000) begin
            reg_addr = instruct_in[15:11]; mem_addr = 8'bxxxxxxxx;
        end
        else if (opcode == 6'b001001) begin
            reg_addr = instruct_in[15:11]; mem_addr = 8'bxxxxxxxx;
        end
        else if (opcode == 6'b001010) begin
            reg_addr = instruct_in[15:11]; mem_addr = 8'bxxxxxxxx;
        end
        else if (opcode == 6'b001011) begin
            reg_addr = instruct_in[15:11]; mem_addr = 8'bxxxxxxxx;
        end
        else if (opcode == 6'b001100) begin
            reg_addr = instruct_in[15:11]; mem_addr = 8'bxxxxxxxx;
        end
        else if (opcode == 6'b001101) begin
            reg_addr = instruct_in[15:11]; mem_addr = 8'bxxxxxxxx;
        end
        else if (opcode == 6'b001110) begin
            reg_addr = instruct_in[15:11]; mem_addr = 8'bxxxxxxxx;
        end
        else if (opcode == 6'b001111) begin
            reg_addr = instruct_in[15:11]; mem_addr = 8'bxxxxxxxx;
        end
        else if (opcode == 6'b010000) begin
            // Assuming Opcode 010000 is a Store instruction to Data Memory
            reg_addr = 5'bxxxxx; mem_addr = instruct_in[7:0];
        end
        else begin
            // Default case for invalid opcodes
            reg_addr = 5'bxxxxx; mem_addr = 8'bxxxxxxxx;
        end
    end
endmodule