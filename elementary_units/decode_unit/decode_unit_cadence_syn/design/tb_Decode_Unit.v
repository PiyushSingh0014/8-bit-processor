

module tb_Decode_Unit;
    // Inputs
    reg [31:0] instruction;
    reg [7:0] reg_data_in1;
    reg [7:0] reg_data_in2;

    // Outputs
    wire [4:0] read_addr1;
    wire [4:0] read_addr2;
    wire [7:0] A;
    wire [7:0] B;

    // Instantiate UUT
    Decode_Unit uut (
        .instruction(instruction),
        .reg_data_in1(reg_data_in1),
        .reg_data_in2(reg_data_in2),
        .read_addr1(read_addr1),
        .read_addr2(read_addr2),
        .A(A),
        .B(B)
    );

    initial begin
        // Initialize
        instruction = 32'd0;
        reg_data_in1 = 8'h00;
        reg_data_in2 = 8'h00;
        #20;

        // Apply simulated data coming from the Register File
        reg_data_in1 = 8'h55;
        reg_data_in2 = 8'hAA;

        // Test ADD instruction format: [31:26] Opcode (000100), Rsrc2 at [9:5] (00010), Rsrc1 at [4:0] (00011) [cite: 53-56, 63]
        instruction = 32'b000100_00000_00001_000000_00010_00011;
        #10;
       
        // Test SUB instruction format: [31:26] Opcode (000101), Rsrc2 at [9:5] (01111), Rsrc1 at [4:0] (10000) [cite: 53-56, 63]
        instruction = 32'b000101_00000_00010_000000_01111_10000;
        #10;

        $finish;
    end
endmodule
