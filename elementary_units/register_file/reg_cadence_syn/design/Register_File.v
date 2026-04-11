module Register_File (
    input clk,
    input write_en,
    input [4:0] read_addr,
    input [4:0] write_addr,
    input [7:0] data_in,
    output [7:0] data_out
);
    reg [7:0] reg_array [0:31];

    always @(posedge clk) begin
        if (write_en) begin
            reg_array[write_addr] <= data_in;
        end
    end

    // Structural/Dataflow continuous read
    assign data_out = reg_array[read_addr];

endmodule
