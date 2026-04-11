`timescale 1ns / 1ps

module mul_tb;

    reg clk;
    reg [3:0] A, B;
    wire [7:0] Prod;
    integer i;

    // instantiate the pipelined multiplier
    wallace_4x4_pipelined uut (
        .clk(clk),
        .A(A),
        .B(B),
        .Prod(Prod)
    );

    // generate a standard 10ns clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        $dumpfile("waves.vcd");
        $dumpvars(0, mul_tb);

        // initialize inputs
        A = 0; B = 0;

        // wait a little bit after reset before we start testing
        #20; 

        // --- Basic Pipeline Latency Test ---
        A = 4'd5; B = 4'd3; // 5 * 3 = 15
        
        // Wait 3 full clock cycles for data to traverse the 3 pipeline stages
        @(posedge clk); 
        @(posedge clk); 
        @(posedge clk);
        #1; // Wait 1ns after the edge so the flip-flops can settle
        $display("time=%0t | Latency Test (5 * 3) -> Prod=%d", $time, Prod);

        // --- Streaming Pipeline Test ---
        // Feed new data on every single clock cycle (like real hardware)
        @(posedge clk) begin A = 4'd10; B = 4'd5; end  // Test 1: 50
        @(posedge clk) begin A = 4'd12; B = 4'd3; end  // Test 2: 36
        @(posedge clk) begin A = 4'd15; B = 4'd15; end // Test 3: 225
        
        // Now wait for the pipeline to empty out those three answers in order
        @(posedge clk);
        #1 $display("time=%0t | Output 1 (10 * 5)  -> Prod=%d", $time, Prod);
        
        @(posedge clk);
        #1 $display("time=%0t | Output 2 (12 * 3)  -> Prod=%d", $time, Prod);
        
        @(posedge clk);
        #1 $display("time=%0t | Output 3 (15 * 15) -> Prod=%d", $time, Prod);

        $display("done.");
        $finish;
    end

endmodule