`timescale 1ns / 1ps

module tb_cla_4bit_pipe;

    reg clk;
    reg [3:0] A, B;
    reg Cin;
    wire [3:0] Sum;
    wire Cout;

    // instantiate the top module
    cla_4bit_pipelined uut (
        .clk(clk),
        .A(A),
        .B(B),
        .Cin(Cin),
        .Sum(Sum),
        .Cout(Cout)
    );

    // generate a 10ns clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        // basic test 1: 5 + 3 = 8
        A = 4'd5; B = 4'd3; Cin = 0;
        
        // wait for the 3 pipeline stages to process
        @(posedge clk); 
        @(posedge clk); 
        @(posedge clk);
        #1; // wait a tiny bit after the edge so the data is stable to read
        $display("Time=%0t | Test 1: 5+3+0 -> Sum=%d, Cout=%b", $time, Sum, Cout);

        // pipeline streaming test
        // feed new data on every single clock cycle like a real pipeline
        @(posedge clk) begin A = 4'd10; B = 4'd5;  Cin = 0; end // 10+5 = 15
        @(posedge clk) begin A = 4'd15; B = 4'd1;  Cin = 0; end // 15+1 = 16 (Sum=0, Cout=1)
        @(posedge clk) begin A = 4'd15; B = 4'd15; Cin = 1; end // 15+15+1 = 31 (Sum=15, Cout=1)
        
        // now wait for the pipeline to empty out
        @(posedge clk);
        #1 $display("Time=%0t | Test 2: 10+5+0  -> Sum=%d, Cout=%b", $time, Sum, Cout);
        @(posedge clk);
        #1 $display("Time=%0t | Test 3: 15+1+0  -> Sum=%d, Cout=%b", $time, Sum, Cout);
        @(posedge clk);
        #1 $display("Time=%0t | Test 4: 15+15+1 -> Sum=%d, Cout=%b", $time, Sum, Cout);

        $finish;
    end

endmodule