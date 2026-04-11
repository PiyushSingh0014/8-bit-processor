module Decode_Unit (
    input [31:0] instruction,
    input [7:0] reg_data_in1,
    input [7:0] reg_data_in2,
    output [4:0] read_addr1,
    output [4:0] read_addr2,
    output [7:0] A,
    output [7:0] B
);

    assign read_addr1 = instruction[4:0];
    assign read_addr2 = instruction[9:5];

    assign A = reg_data_in1;
    assign B = reg_data_in2;

endmodule
