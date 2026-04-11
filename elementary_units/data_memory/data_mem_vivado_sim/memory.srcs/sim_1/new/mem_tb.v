`timescale 1ns / 1ps

module tb_data_memory;

    reg clk;
    reg w_en;
    reg [7:0] wr_addr;
    reg [7:0] rd_addr;
    reg [7:0] in_data;
    wire [7:0] out_data;

    // Instantiate the Data Memory module
    data_memory uut (
        .clk(clk),
        .w_en(w_en),
        .wr_addr(wr_addr),
        .rd_addr(rd_addr),
        .in_data(in_data),
        .out_data(out_data)
    );

    // Standard clock generation (10ns period)
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("waves.vcd");
        $dumpvars;

        // Initialize signals
        w_en = 0;
        wr_addr = 0;
        rd_addr = 0;
        in_data = 0;
        #20;

        // --- TEST 1: Write to Address 0x10 ---
        @(posedge clk);
        w_en = 1;
        wr_addr = 8'h10;
        in_data = 8'hAA;
        
        @(posedge clk);
        w_en = 0; // Turn off write enable

        // --- TEST 2: Read from Address 0x10 ---
        rd_addr = 8'h10;
        #1; // Wait 1ns for combinational read to settle
        $display("Time: %0t | Read Addr: %h | Data Out: %h (Expected: AA)", $time, rd_addr, out_data);

        // --- TEST 3: Simultaneous Read and Write ---
        // Write to address 0x25 while reading from address 0x10
        @(posedge clk);
        w_en = 1;
        wr_addr = 8'h25;
        in_data = 8'hBB;
        rd_addr = 8'h10;
        
        @(posedge clk);
        w_en = 0;
        #1;
        $display("Time: %0t | Read Addr: %h | Data Out: %h (Expected: AA - still holding old read)", $time, rd_addr, out_data);

        // Now read the new data from 0x25
        rd_addr = 8'h25;
        #1;
        $display("Time: %0t | Read Addr: %h | Data Out: %h (Expected: BB)", $time, rd_addr, out_data);

        #50;
        $display("Done.");
        $finish;
    end

endmodule