`timescale 1ns / 1ps

module tb_register_file;

    reg clk;
    reg reset;
    reg w_en;
    reg [4:0] rd_addr, wr_addr;
    reg [7:0] wr_data;
    wire [7:0] rd_data;

    // Instantiate the Register File
    register_file uut (
        .clk(clk),
        .reset(reset),
        .w_en(w_en),
        .rd_addr(rd_addr),
        .wr_addr(wr_addr),
        .wr_data(wr_data),
        .rd_data(rd_data)
    );

    // Clock Generation
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        // Initialize
        reset = 1; w_en = 0; rd_addr = 0; wr_addr = 0; wr_data = 0;
        #20 reset = 0;

        // --- TEST 1: Write 8'hAB to Register 5 ---
        @(posedge clk);
        wr_addr = 5'd5;
        wr_data = 8'hAB;
        w_en = 1;
        
        @(posedge clk);
        w_en = 0; // Disable write

        // --- TEST 2: Read from Register 5 ---
        #10;
        rd_addr = 5'd5;
        #5;
        $display("At Time %t: Read Addr %d, Data Output = %h (Expected: AB)", $time, rd_addr, rd_data);

        // --- TEST 3: Write 8'hFF to Register 31 ---
        @(posedge clk);
        wr_addr = 5'd31;
        wr_data = 8'hFF;
        w_en = 1;
        
        @(posedge clk);
        w_en = 0;
        
        rd_addr = 5'd31;
        #5;
        $display("At Time %t: Read Addr %d, Data Output = %h (Expected: FF)", $time, rd_addr, rd_data);

        #50;
        $finish;
    end

endmodule