`timescale 1ns / 1ps

// ==========================================================
// 1. 6-Bit Counter (The Program Counter / Write Pointer)
// ==========================================================
module pc6(
    input clk,
    input reset,
    output reg [5:0] count
);
    always @(posedge clk or posedge reset) begin
        if (reset)
            count <= 6'd0;
        else
            count <= count + 1'b1;
    end
endmodule

// ==========================================================
// 2. Instruction Memory (64 x 32-bit RAM)
// ==========================================================
module ir8_ram(
    input clk,
    input [5:0] write_addr,   // Where the counter says to write
    input [31:0] write_data,  // Instruction from Testbench
    input [5:0] inspect_addr, // The 6-bit input address to "see" memory
    output [31:0] inspect_data // The 32-bit output for that address
);
    reg [31:0] mem [0:63];

    // Every cycle, store the instruction sent by the testbench
    always @(posedge clk) begin
        mem[write_addr] <= write_data;
    end

    // Asynchronous read for inspection
    assign inspect_data = mem[inspect_addr];
endmodule

// ==========================================================
// 3. Top-Level Fetch Unit
// ==========================================================
module fetch(
    input clk,
    input reset,
    input [31:0] tb_instruction, // Instruction sent from Testbench
    input [5:0] inspect_addr,    // External address input
    output [31:0] inspect_data,  // Output to see stored instruction
    output [5:0] current_pc      // Current counter value
);

    // Internal wire to connect the counter to the memory write address
    wire [5:0] write_pointer;

    // Instantiate Counter
    pc6 counter_inst (
        .clk(clk), 
        .reset(reset), 
        .count(write_pointer)
    );

    // Instantiate RAM
    ir8_ram memory_inst (
        .clk(clk),
        .write_addr(write_pointer),
        .write_data(tb_instruction),
        .inspect_addr(inspect_addr),
        .inspect_data(inspect_data)
    );

    // Output the counter value for visibility
    assign current_pc = write_pointer;

endmodule