module Fetch_Unit (
    input clk,
    input reset,
    input load_en,                // High when loading from testbench
    input [31:0] tb_instr_in,     // Instruction data from testbench
    input [5:0] read_addr,        // 6-bit input address (for inspection)
    output [31:0] instr_out,      // 32-bit output (for inspection)
    output [31:0] fetched_instr   // The actual instruction fetched by PC to Decode
);
    reg [31:0] instr_mem [0:63];
    reg [5:0] pc;

    // Sequential logic for PC and memory writing
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            pc <= 6'b000000;
        end else if (load_en) begin
            instr_mem[pc] <= tb_instr_in;
            pc <= pc + 1; // Increment PC while loading memory sequentially
        end else begin
            pc <= pc + 1; // Increment PC normally during processor execution
        end
    end

    // Structural/Dataflow continuous read
    assign instr_out = instr_mem[read_addr]; // The inspection output
    assign fetched_instr = instr_mem[pc];    // The live output to the processor pipeline

endmodule
