`include "shifter_pipelined.v"

module shifter_pipelined_tb;
    reg clk;
    reg [7:0] a;
    reg [2:0] s;
    reg d;
    wire [7:0] out;

    shifter_pipelined bb (clk(clk), .a(a), .sel(s), .dir(d), .out(out));

    initial clk = 0;
    always #1 clk = ~clk;

    initial begin
        a = 8'b11111111; 
        s = 3'd0; 
        d = 1'b0;

        #2 s = 3'd1;
        #2 s = 3'd2;
        #2 s = 3'd3;
        #2 s = 3'd4;
        #2 s = 3'd5;
        #2 s = 3'd6;
        #2 s = 3'd7;

        #2 s = 3'd0; d = 1'b1;
        #2 s = 3'd1;
        #2 s = 3'd2;
        #2 s = 3'd3;
        #2 s = 3'd4;
        #2 s = 3'd5;
        #2 s = 3'd6;
        #2 s = 3'd7;

        #6 $stop;
    end

    initial
        $monitor("t=%3d | a=%b | d=%b | s=%d | out=%b", $time, a, d, s, out);
endmodule