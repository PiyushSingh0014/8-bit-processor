module Writeback_Unit (
    input [31:0] instruction,
    input [7:0] alu_data_in,        
    output [7:0] data_out,         
    output [4:0] reg_addr_out,
    output [7:0] mem_addr_out,
    output reg_write_en,
    output mem_write_en
);
    wire [5:0] opcode = instruction[31:26];

    wire is_imm_mov = (opcode == 6'b000000);
    wire is_reg_mov = (opcode == 6'b000001);
    wire is_load    = (opcode == 6'b000010);
    wire is_store   = (opcode == 6'b000011);
    wire is_alu     = (opcode >= 6'b000100) && (opcode <= 6'b010000);

    assign data_out = alu_data_in;

    assign reg_write_en = is_imm_mov | is_reg_mov | is_load | is_alu;
    assign mem_write_en = is_store;

    assign reg_addr_out = is_alu ? instruction[19:15] :
                          (is_imm_mov | is_reg_mov | is_load) ? instruction[25:21] :
                          5'bXXXXX;


    assign mem_addr_out = is_store ? instruction[25:18] : 8'bXXXXXXXX;

endmodule
