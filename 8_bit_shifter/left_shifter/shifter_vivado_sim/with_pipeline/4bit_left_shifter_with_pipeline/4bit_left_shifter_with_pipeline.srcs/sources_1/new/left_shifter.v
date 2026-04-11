module left_shifter_4bit_pipe(
    input clk, rst,
    input [3:0] a,
    input [1:0] sel,
    output reg [3:0] out
);

reg [3:0] s1;

// Stage 1 → shift by 2
always @(posedge clk or posedge rst)
    if(rst) s1 <= 0;
    else s1 <= sel[1] ? {a[1:0],2'b00} : a;

// Stage 2 → shift by 1
always @(posedge clk or posedge rst)
    if(rst) out <= 0;
    else out <= sel[0] ? {s1[2:0],1'b0} : s1;

endmodule