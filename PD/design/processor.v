module processor_top (
    input clk,
    input reset,
    input load_en,
    input [31:0] load_inst,
    output [7:0] test_data_out,
    output [4:0] test_reg_addr,
    output test_write_en
);

    // --- Internal Routing Wires ---
    wire [31:0] current_instruction;
    wire [4:0] read_addr1, read_addr2;
    wire [7:0] reg_A, reg_B;
    wire [7:0] alu_result;
    wire [7:0] data_to_write;
    wire [4:0] write_reg_addr;
    wire [7:0] write_mem_addr;
    wire reg_write_en, mem_write_en;

    // --- Module Instantiations ---

    Fetch_Unit FETCH (
        .clk(clk), .reset(reset),
        .load_en(load_en), .tb_instr_in(load_inst),
        .read_addr(6'b000000), .instr_out(),
        .fetched_instr(current_instruction)
    );

    Decode_Unit DECODE (
        .instruction(current_instruction),
        .reg_data_in1(reg_A), .reg_data_in2(reg_B),
        .read_addr1(read_addr1), .read_addr2(read_addr2),
        .A(), .B()
    );

    Register_File REG_FILE (
        .clk(clk),
        .write_en(reg_write_en),
        .read_addr1(read_addr1),
        .read_addr2(read_addr2),
        .write_addr(write_reg_addr),
        .data_in(data_to_write),
        .data_out1(reg_A),
        .data_out2(reg_B)
    );

    ALU PROCESSOR_ALU (
        .opcode(current_instruction[31:26]),
        .A(reg_A), .B(reg_B),
        .C(alu_result)
    );

    Writeback_Unit WRITEBACK (
        .instruction(current_instruction),
        .alu_data_in(alu_result),
        .data_out(data_to_write),
        .reg_addr_out(write_reg_addr),
        .mem_addr_out(write_mem_addr),
        .reg_write_en(reg_write_en),
        .mem_write_en(mem_write_en)
    );

    Data_Memory DATA_MEM (
        .clk(clk),
        .write_en(mem_write_en),
        .read_addr(8'h00),
        .write_addr(write_mem_addr),
        .data_in(data_to_write),
        .data_out()        
    );

    assign test_data_out = data_to_write;
    assign test_reg_addr = write_reg_addr;
    assign test_write_en = reg_write_en;

endmodule
