`timescale 1ns / 1ps

module tb_right_shifter_pipe;

    reg clk;
    reg [7:0] d_in;
    reg [2:0] sh_val;
    wire [7:0] d_out;

    // dut
    right_log_shifter_8bit_pipe uut (
        .clk(clk),
        .in(d_in),
        .shift(sh_val),
        .out(d_out)
    );

    // clk gen
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("waves.vcd");
        $dumpvars;

        // init
        d_in = 0; sh_val = 0;
        #20;

        // stream tests into the pipe
        @(posedge clk) begin d_in = 8'b10000000; sh_val = 1; end // Exp: 01000000
        @(posedge clk) begin d_in = 8'b11111111; sh_val = 4; end // Exp: 00001111
        @(posedge clk) begin d_in = 8'b10101010; sh_val = 2; end // Exp: 00101010
        
        // it's a 3-stage pipe. wait for the first result to reach the end.
        repeat(2) @(posedge clk);

        // read streaming results
        @(posedge clk) #1 $display("t=%0t | Out1 (Shift 1) -> %b", $time, d_out);
        @(posedge clk) #1 $display("t=%0t | Out2 (Shift 4) -> %b", $time, d_out);
        @(posedge clk) #1 $display("t=%0t | Out3 (Shift 2) -> %b", $time, d_out);

        repeat(5) @(posedge clk);
        $display("done.");
        $finish;
    end

endmodule