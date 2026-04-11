`timescale 1ns / 1ps

module tb_cla_pipelined;

    reg clk;
    reg [7:0] A, B;
    reg Cin;
    wire [7:0] Sum;
    wire Cout;

    // instantiate uut
    cla_8bit_pipelined uut (
        .clk(clk),
        .A(A),
        .B(B),
        .Cin(Cin),
        .Sum(Sum),
        .Cout(Cout)
    );

    // generate clock (period = 10ns)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        $dumpfile("waves.vcd");
        $dumpvars(0, tb_cla_pipelined);

        // test 1
        A = 8'd10; B = 8'd15; Cin = 0;
        
        // wait 3 clock cycles for pipeline to process it
        @(posedge clk); 
        @(posedge clk); 
        @(posedge clk);
        #1; // wait a tiny bit after edge to read stable data
        $display("Time=%0t | 10+15+0 -> Sum=%d, Cout=%b", $time, Sum, Cout);

        // test 2 (pipelined streaming test)
        // feed new data on every clock edge without waiting
        @(posedge clk) begin A = 8'd100; B = 8'd50; Cin = 0; end
        @(posedge clk) begin A = 8'd255; B = 8'd1;  Cin = 0; end
        @(posedge clk) begin A = 8'b10101010; B = 8'b01010101; Cin = 1; end
        
        // wait for the pipeline to flush the last 3 inputs
        @(posedge clk);
        #1 $display("Time=%0t | Output of 100+50+0 -> Sum=%d, Cout=%b", $time, Sum, Cout);
        @(posedge clk);
        #1 $display("Time=%0t | Output of 255+1+0  -> Sum=%d, Cout=%b", $time, Sum, Cout);
        @(posedge clk);
        #1 $display("Time=%0t | Output of alternating+1 -> Sum=%d, Cout=%b", $time, Sum, Cout);

        $finish;
    end

endmodule