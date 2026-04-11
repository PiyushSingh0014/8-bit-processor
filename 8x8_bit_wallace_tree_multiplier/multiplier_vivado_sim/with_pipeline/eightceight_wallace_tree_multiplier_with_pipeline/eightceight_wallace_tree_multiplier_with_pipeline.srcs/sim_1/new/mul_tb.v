`timescale 1ns / 1ps

module mul_tb;

    reg clk;
    reg [7:0] A, B;
    wire [15:0] Prod;

    // instantiate the multiplier
    wallace_8x8_pipelined uut (
        .clk(clk),
        .A(A),
        .B(B),
        .Prod(Prod)
    );

    // generate a 10ns clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        $dumpfile("waves.vcd");
        $dumpvars(0, mul_tb);

        // initialize
        A = 0; B = 0;
        #20;

        // --- Basic Pipeline Latency Test ---
        A = 8'd255; B = 8'd255; // 255 * 255 = 65025
        
        // Wait 4 clock cycles for the data to traverse the pipeline
        @(posedge clk); 
        @(posedge clk); 
        @(posedge clk); 
        @(posedge clk);
        #1; // Wait 1ns after the edge so flip-flops can settle
        $display("Time=%0t | Latency Test (255 * 255) -> Prod=%d", $time, Prod);


        // --- Streaming Pipeline Test ---
        // Feed new data on every single clock cycle
        @(posedge clk) begin A = 8'd10;  B = 8'd5;   end // Test 1: 50
        @(posedge clk) begin A = 8'hAA;  B = 8'h55;  end // Test 2: 14450
        @(posedge clk) begin A = 8'd237; B = 8'd140; end // Test 3: 33180
        
        // Now wait for the pipeline to empty out those three answers in order
        // We wait 3 cycles (since the first cycle was consumed pushing the data in)
        @(posedge clk);
        @(posedge clk);
        @(posedge clk);

        #1 $display("Time=%0t | Output 1 (10 * 5)     -> Prod=%d", $time, Prod);
        
        @(posedge clk);
        #1 $display("Time=%0t | Output 2 (0xAA*0x55)  -> Prod=%d", $time, Prod);
        
        @(posedge clk);
        #1 $display("Time=%0t | Output 3 (237 * 140)  -> Prod=%d", $time, Prod);

        $display("done.");
        $finish;
    end

endmodule