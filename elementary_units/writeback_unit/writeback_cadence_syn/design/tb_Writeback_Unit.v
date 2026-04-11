
module tb_Writeback_Unit;
    // Inputs
    reg [31:0] instruction;

    // Outputs
    wire [4:0] reg_addr_out;
    wire [7:0] mem_addr_out;
    wire reg_write_en;
    wire mem_write_en;

    // Instantiate UUT
    Writeback_Unit uut (
        .instruction(instruction),
        .reg_addr_out(reg_addr_out),
        .mem_addr_out(mem_addr_out),
        .reg_write_en(reg_write_en),
        .mem_write_en(mem_write_en)
    );

    initial begin
        // Initialize
        instruction = 32'd0;
        #20;

        // Test Immediate Move (Opcode 000000): Should assert reg_write_en [cite: 29-32, 63]
        instruction = 32'b000000_01010_0000000000000_11111111;
        #10;

        // Test Store (Opcode 000011): Should assert mem_write_en [cite: 45-50, 63]
        instruction = 32'b000011_00001010_0000000000000_00001;
        #10;
       
        // Test ALU ADD (Opcode 000100): Should assert reg_write_en [cite: 53-56, 63]
        instruction = 32'b000100_00000_01111_000000_00010_00011;
        #10;

        $finish;
    end
endmodule
