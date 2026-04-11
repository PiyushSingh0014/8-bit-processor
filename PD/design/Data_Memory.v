module Data_Memory (
    input clk,
    input write_en,
    input [7:0] read_addr,
    input [7:0] write_addr,
    input [7:0] data_in,
    output [7:0] data_out
);
    reg [7:0] mem_array [0:255];

    always @(posedge clk) begin
        if (write_en) begin
            mem_array[write_addr] <= data_in;
        end
    end

    // Structural/Dataflow continuous read
    assign data_out = mem_array[read_addr];

endmodule


