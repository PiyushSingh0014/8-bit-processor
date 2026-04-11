`timescale 1ns / 1ps

module tb_shifter_pipe;

    reg clk;
    reg [7:0] din;
    reg [2:0] shamt;
    wire [7:0] dout;

    // dut
    left_log_shifter_8bit_pipe uut (
        .clk(clk),
        .in(din),
        .shift(shamt),
        .out(dout)
    );

    // simple clk gen
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("waves.vcd");
        $dumpvars;

        // init
        din = 0; shamt = 0;
        #23; // offset start

        // --- Stream inputs ---
        @(posedge clk) begin din = 8'b00000001; shamt = 1; end // Test 1: Shift 1
        @(posedge clk) begin din = 8'b00001111; shamt = 4; end // Test 2: Shift 4
        @(posedge clk) begin din = 8'b10101010; shamt = 2; end // Test 3: Shift 2
        
        // Wait for pipe to fill (3 stages)
        // We've already used 3 edges to push data, first result pops on the 4th
        repeat(3) @(posedge clk);

        // --- Read outputs ---
        @(posedge clk) #1 $display("t=%0t | Out1 (00000001 << 1) -> %b", $time, dout);
        @(posedge clk) #1 $display("t=%0t | Out2 (00001111 << 4) -> %b", $time, dout);
        @(posedge clk) #1 $display("t=%0t | Out3 (10101010 << 2) -> %b", $time, dout);

        // random check
        repeat(5) begin
            @(posedge clk);
            din = $random;
            shamt = $random % 8;
        end

        repeat(5) @(posedge clk);
        $display("done.");
        $finish;
    end

endmodule