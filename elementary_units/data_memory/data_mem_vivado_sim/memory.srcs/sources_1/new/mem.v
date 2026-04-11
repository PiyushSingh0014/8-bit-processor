`timescale 1ns / 1ps

module data_memory (
    input clk,
    input w_en,                 // Write Enable
    input  [7:0] wr_addr,       // 8-bit Write Input Address
    input  [7:0] rd_addr,       // 8-bit Read Input Address
    input  [7:0] in_data,       // 8-bit Data Input
    output [7:0] out_data       // 8-bit Data Output
);

    // 256x8 bit array
    reg [7:0] data_mem [0:255];
    integer i;

    // Optional: Initialize all memory locations to 0
    initial begin
        for (i = 0; i < 256; i = i + 1) begin
            data_mem[i] = 8'd0;
        end
        
        // If you want to load a file at startup, you can uncomment this:
        // $readmemb("test.data", data_mem);
    end

    // --- WRITE LOGIC (Synchronous) ---
    // Data is pushed into the location pointed to by wr_addr on the clock edge
    always @(posedge clk) begin
        if (w_en == 1'b1) begin
            data_mem[wr_addr] <= in_data;
        end
    end

    // --- READ LOGIC (Asynchronous/Combinational) ---
    // The data of the location pointed to by rd_addr is seen immediately
    assign out_data = data_mem[rd_addr];

endmodule