
module tb_Register_File;
    // Inputs
    reg clk;
    reg write_en;
    reg [4:0] read_addr;
    reg [4:0] write_addr;
    reg [7:0] data_in;

    // Outputs
    wire [7:0] data_out;

    // Instantiate UUT
    Register_File uut (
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
        read_addr = 5'd0;
        write_addr = 5'd0;
        data_in = 8'd0;
        #20;

        // Write data 8'hC5 to register address 3
        write_en = 1;
        write_addr = 5'd3;
        data_in = 8'hC5;
        #10;

        // Stop writing and Read from register address 3
        write_en = 0;
        read_addr = 5'd3;
        #10;

        $finish;
    end
endmodule
