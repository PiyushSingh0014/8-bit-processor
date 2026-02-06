module pipe_reg_16 (
    input clk, rst,
    input [15:0] d,
    output reg [15:0] q
);
    always @(posedge clk or posedge rst) begin
        if (rst) q <= 16'b0;
        else     q <= d;
    end
endmodule

