module Fetch_Unit (
    input clk,
    input reset,
    input load_en,
    input [31:0] tb_instr_in,
    input [5:0] read_addr,
    output [31:0] instr_out
);
    reg [31:0] instr_mem [0:63];
    reg [5:0] pc;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            pc <= 6'b000000;
        end else if (load_en) begin
            instr_mem[pc] <= tb_instr_in;
            pc <= pc + 1;
        end
    end

    assign instr_out = instr_mem[read_addr];

endmodule
