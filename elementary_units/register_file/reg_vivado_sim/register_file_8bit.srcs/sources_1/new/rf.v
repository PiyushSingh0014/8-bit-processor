`timescale 1ns / 1ps

module register_file(
    input clk,
    input reset,
    input w_en,               // Write Enable
    input [4:0] rd_addr,      // 5-bit Read Address
    input [4:0] wr_addr,      // 5-bit Write Address
    input [7:0] wr_data,      // 8-bit Data Input
    output [7:0] rd_data      // 8-bit Data Output
);

    // The 32x8-bit Register Array
    reg [7:0] reg_mem [0:31];
    integer i;

    // --- WRITE LOGIC (Synchronous) ---
    // Pushes data into the register pointed to by wr_addr on the clock edge
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            // Initialize all registers to 0 on reset
            for (i = 0; i < 32; i = i + 1) begin
                reg_mem[i] <= 8'd0;
            end
        end 
        else if (w_en) begin
            reg_mem[wr_addr] <= wr_data;
        end
    end

    // --- READ LOGIC (Asynchronous/Combinational) ---
    // Data can be "seen" immediately when the rd_addr changes
    assign rd_data = reg_mem[rd_addr];

endmodule