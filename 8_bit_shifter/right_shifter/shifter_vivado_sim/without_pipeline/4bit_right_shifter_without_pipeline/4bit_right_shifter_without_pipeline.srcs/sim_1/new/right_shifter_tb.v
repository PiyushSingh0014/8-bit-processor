`timescale 1ns/1ps

module tb_right_shifter;
    reg [3:0] a;
    reg [1:0] sel;
    wire [3:0] out;

    right_shifter dut (.a(a), .sel(sel), .out(out));

    initial begin
        $dumpfile("right_shift.vcd");
        $dumpvars(0, tb_right_shifter);

        a = 4'b1111; sel = 0;

        repeat(4) begin
            #10 $display("Time=%0t | In=%b | Shift=%d | Out=%b", $time, a, sel, out);
            sel = sel + 1;
        end

        #10 $finish;
    end
endmodule