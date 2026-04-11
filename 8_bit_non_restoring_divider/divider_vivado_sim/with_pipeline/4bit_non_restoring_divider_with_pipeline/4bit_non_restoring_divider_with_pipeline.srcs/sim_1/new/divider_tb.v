`timescale 1ns / 1ps

module tb_divider_4bit_pipe;

    reg clk;
    reg [3:0] divnd, divsr;
    wire [3:0] q, r;

    // instantiate the dut
    non_restoring_divider_4bit_pipelined uut (
        .clk(clk),
        .Dividend(divnd),
        .Divisor(divsr),
        .Quotient(q),
        .Remainder(r)
    );

    // standard lazy clk gen
    initial clk = 0;
    always #5 clk = ~clk; 

    initial begin
        $dumpfile("waves.vcd");
        $dumpvars;

        // init
        divnd = 0; divsr = 1;
        #17; // start slightly off-edge

        // --- Stream Data into Pipeline ---
        @(posedge clk) begin divnd = 15; divsr = 4; end // Test A: 15 / 4 = 3 rem 3
        @(posedge clk) begin divnd = 10; divsr = 3; end // Test B: 10 / 3 = 3 rem 1
        @(posedge clk) begin divnd = 8;  divsr = 2; end // Test C: 8 / 2 = 4 rem 0
        @(posedge clk) begin divnd = 14; divsr = 5; end // Test D: 14 / 5 = 2 rem 4
        
        // --- Wait for Pipeline Latency ---
        // It's a 5 stage pipe. We burned 4 cycles putting data in,
        // so we wait 1 cycle to let the very first calculation reach the end.
        @(posedge clk); 

        // --- Read Outputs as they pop out ---
        @(posedge clk) #1 $display("t=%0t | 15/4 -> q:%d r:%d", $time, q, r);
        @(posedge clk) #1 $display("t=%0t | 10/3 -> q:%d r:%d", $time, q, r);
        @(posedge clk) #1 $display("t=%0t |  8/2 -> q:%d r:%d", $time, q, r);
        @(posedge clk) #1 $display("t=%0t | 14/5 -> q:%d r:%d", $time, q, r);

        // throw some random traffic at it
        repeat(5) begin
            @(posedge clk);
            divnd = $random % 16;
            divsr = ($random % 15) + 1; // prevent divide by zero
        end
        
        // flush the pipe
        repeat(6) @(posedge clk);

        $display("done.");
        $finish;
    end

endmodule