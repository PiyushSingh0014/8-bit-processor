`timescale 1ns/1ps

module tb_left_4bit_pipe;

reg clk=0, rst;
reg [3:0] a;
reg [1:0] sel;
wire [3:0] out;

left_shifter_4bit_pipe dut(clk, rst, a, sel, out);

always #5 clk = ~clk;

initial begin
    rst = 1; #10 rst = 0;

    a = 4'b1101; sel = 2'b01; #10;
    a = 4'b1101; sel = 2'b10; #10;
    a = 4'b1010; sel = 2'b11; #40;

    $finish;
end

initial
$monitor("LEFT | t=%0t a=%b sel=%b out=%b", $time, a, sel, out);

endmodule