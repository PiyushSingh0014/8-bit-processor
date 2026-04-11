

module tb_Data_Memory;
    // Inputs
    reg clk;
    reg write_en;
    reg [7:0] read_addr;
    reg [7:0] write_addr;
    reg [7:0] data_in;

    // Outputs
    wire [7:0] data_out;

    // Instantiate UUT
    Data_Memory uut (
        .clk(clk),
        .write_en(write_en),
        .read_addr(read_addr),
        .write_addr(write_addr),
        .data_in(data_in),
        .data_out(data_out)
    );

    always #5 clk = ~clk;

    initial begin
        // Initialize
        clk = 0;
        write_en = 0;
        read_addr = 8'd0;
        write_addr = 8'd0;
        data_in = 8'd0;
        #20;

        // Write data 8'h7F to memory address 250
        write_en = 1;
        write_addr = 8'd250;
        data_in = 8'h7F;
        #10;

        // Read from memory address 250
        write_en = 0;
        read_addr = 8'd250;
        #10;

        $finish;
    end
endmodule
