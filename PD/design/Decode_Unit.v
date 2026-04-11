module Decode_Unit (
    input [31:0] instruction,
    input [7:0] reg_data_in1,
    input [7:0] reg_data_in2,
    output reg [4:0] read_addr1,
    output reg [4:0] read_addr2,
    output reg [7:0] A,
    output reg [7:0] B
);

    wire [5:0] opcode = instruction[31:26];

    always @(*) begin
        // Default assignments to prevent latches
        read_addr1 = 5'bxxxxx;
        read_addr2 = 5'bxxxxx;
        A = 8'b00000000;
        B = 8'b00000000;

        // The 13 explicitly requested if-else statements
        // All these instructions use Format (e)

        if (opcode == 6'b000100) begin      // ADD
            read_addr1 = instruction[4:0];  // Rsrc1
            read_addr2 = instruction[9:5];  // Rsrc2
            A = reg_data_in1;
            B = reg_data_in2;
        end
        else if (opcode == 6'b000101) begin // SUB
            read_addr1 = instruction[4:0];
            read_addr2 = instruction[9:5];
            A = reg_data_in1;
            B = reg_data_in2;
        end
        else if (opcode == 6'b000110) begin // NEG (Only uses Rsrc1)
            read_addr1 = instruction[4:0];
            A = reg_data_in1;
            // B and read_addr2 remain defaults
        end
        else if (opcode == 6'b000111) begin // MUL
            read_addr1 = instruction[4:0];
            read_addr2 = instruction[9:5];
            A = reg_data_in1;
            B = reg_data_in2;
        end
        else if (opcode == 6'b001000) begin // DIV
            read_addr1 = instruction[4:0];
            read_addr2 = instruction[9:5];
            A = reg_data_in1;
            B = reg_data_in2;
        end
        else if (opcode == 6'b001001) begin // OR
            read_addr1 = instruction[4:0];
            read_addr2 = instruction[9:5];
            A = reg_data_in1;
            B = reg_data_in2;
        end
        else if (opcode == 6'b001010) begin // XOR
            read_addr1 = instruction[4:0];
            read_addr2 = instruction[9:5];
            A = reg_data_in1;
            B = reg_data_in2;
        end
        else if (opcode == 6'b001011) begin // NAND
            read_addr1 = instruction[4:0];
            read_addr2 = instruction[9:5];
            A = reg_data_in1;
            B = reg_data_in2;
        end
        else if (opcode == 6'b001100) begin // NOR
            read_addr1 = instruction[4:0];
            read_addr2 = instruction[9:5];
            A = reg_data_in1;
            B = reg_data_in2;
        end
        else if (opcode == 6'b001101) begin // XNOR
            read_addr1 = instruction[4:0];
            read_addr2 = instruction[9:5];
            A = reg_data_in1;
            B = reg_data_in2;
        end
        else if (opcode == 6'b001110) begin // NOT (Only uses Rsrc1)
            read_addr1 = instruction[4:0];
            A = reg_data_in1;
            // B and read_addr2 remain defaults
        end
        else if (opcode == 6'b001111) begin // LLSH
            read_addr1 = instruction[4:0];
            read_addr2 = instruction[9:5];
            A = reg_data_in1;
            B = reg_data_in2;
        end
        else if (opcode == 6'b010000) begin // LRSH
            read_addr1 = instruction[4:0];
            read_addr2 = instruction[9:5];
            A = reg_data_in1;
            B = reg_data_in2;
        end
    end

endmodule
