module pipeline_reg (
    input wire clk,
    input wire rst_n,
    input wire [8:0] rem_in,
    input wire [7:0] quo_in,
    input wire [8:0] div_in,
    output reg [8:0] rem_out,
    output reg [7:0] quo_out,
    output reg [8:0] div_out
);
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            rem_out <= 0;
            quo_out <= 0;
            div_out <= 0;
        end else begin
            rem_out <= rem_in;
            quo_out <= quo_in;
            div_out <= div_in;
        end
    end
endmodule
