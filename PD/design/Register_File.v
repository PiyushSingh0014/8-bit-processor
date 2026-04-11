module Register_File (
    input clk,
    input write_en,
    input [4:0] read_addr1,  // Port 1 for Operand A
    input [4:0] read_addr2,  // Port 2 for Operand B
    input [4:0] write_addr,
    input [7:0] data_in,
    output [7:0] data_out1,  // Output for Operand A
    output [7:0] data_out2   // Output for Operand B
);
    reg [7:0] reg_array [0:31];

    always @(posedge clk) begin
        if (write_en) begin
            reg_array[write_addr] <= data_in;
        end
    end


    // Continuous read for both ports simultaneously
    assign data_out1 = reg_array[read_addr1];
    assign data_out2 = reg_array[read_addr2];

endmodule
