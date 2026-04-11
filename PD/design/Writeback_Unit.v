module Writeback_Unit (
    input [31:0] instruction,
    input [7:0] alu_data_in,        // Data coming from ALU to be written back
    output reg [7:0] data_out,      // The "8-bit data output" requested
    output reg [4:0] reg_addr_out,
    output reg [7:0] mem_addr_out,
    output reg reg_write_en,
    output reg mem_write_en
);
    wire [5:0] opcode = instruction[31:26];

    always @(*) begin
        // 1. Default assignments to prevent latches and handle the "XXX" rule
        data_out = alu_data_in;
        reg_write_en = 0;
        mem_write_en = 0;
        reg_addr_out = 5'bxxxxx;    // Invalid default as requested
        mem_addr_out = 8'bxxxxxxxx; // Invalid default as requested

        // 2. The 17 explicit if-else statements
       
        if (opcode == 6'b000000) begin      // MOV Immediate (Format a)
            reg_write_en = 1;
            reg_addr_out = instruction[25:21];
	    data_out = instruction[7:0]; // Rdst is [25:21]
        end
        else if (opcode == 6'b000001) begin // MOV Register (Format b)
            reg_write_en = 1;
            reg_addr_out = instruction[25:21]; // Rdst is [25:21]
        end
        else if (opcode == 6'b000010) begin // LOAD (Format c)
            reg_write_en = 1;
            reg_addr_out = instruction[25:21]; // Rdst is [25:21]
        end
        else if (opcode == 6'b000011) begin // STORE (Format d)
            mem_write_en = 1;
            mem_addr_out = instruction[25:18]; // Dst Address is [25:18]
        end
        else if (opcode == 6'b000100) begin // ADD (Format e)
            reg_write_en = 1;
            reg_addr_out = instruction[20:16]; // Rdst1 is [20:16]
        end
        else if (opcode == 6'b000101) begin // SUB (Format e)
            reg_write_en = 1;
            reg_addr_out = instruction[20:16];
        end
        else if (opcode == 6'b000110) begin // NEG (Format e)
            reg_write_en = 1;
            reg_addr_out = instruction[20:16];
        end
        else if (opcode == 6'b000111) begin // MUL (Format e)
            reg_write_en = 1;
            reg_addr_out = instruction[20:16]; // Routing lower byte dest
        end
        else if (opcode == 6'b001000) begin // DIV (Format e)
            reg_write_en = 1;
            reg_addr_out = instruction[20:16];
        end
        else if (opcode == 6'b001001) begin // OR (Format e)
            reg_write_en = 1;
            reg_addr_out = instruction[20:16];
        end
        else if (opcode == 6'b001010) begin // XOR (Format e)
            reg_write_en = 1;
            reg_addr_out = instruction[20:16];
        end
        else if (opcode == 6'b001011) begin // NAND (Format e)
            reg_write_en = 1;
            reg_addr_out = instruction[20:16];
        end
        else if (opcode == 6'b001100) begin // NOR (Format e)
            reg_write_en = 1;
            reg_addr_out = instruction[20:16];
        end
        else if (opcode == 6'b001101) begin // XNOR (Format e)
            reg_write_en = 1;
            reg_addr_out = instruction[20:16];
        end
        else if (opcode == 6'b001110) begin // NOT (Format e)
            reg_write_en = 1;
            reg_addr_out = instruction[20:16];
        end
        else if (opcode == 6'b001111) begin // LLSH (Format e)
            reg_write_en = 1;
            reg_addr_out = instruction[20:16];
        end
        else if (opcode == 6'b010000) begin // LRSH (Format e)
            reg_write_en = 1;
            reg_addr_out = instruction[20:16];
        end
    end

endmodule

