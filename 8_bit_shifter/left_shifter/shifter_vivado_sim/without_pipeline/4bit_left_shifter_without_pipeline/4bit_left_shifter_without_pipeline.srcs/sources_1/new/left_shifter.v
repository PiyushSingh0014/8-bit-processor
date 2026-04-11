module left_shifter(input [3:0] a, input [1:0] sel, output [3:0] out);
    wire [3:0] s1;

    // Logical Left Shift
    assign s1  = sel[1] ? {a[1:0], 2'b00} : a;   // shift by 2
    assign out = sel[0] ? {s1[2:0], 1'b0} : s1;  // shift by 1

endmodule