module shifter(a, sel, dir, out);
    input [7:0] a;
    input [2:0] sel;
    input dir;
    output [7:0] out;

    wire [7:0] s1, s2;

    assign s1 = sel[2] ? (dir ? {a[3:0], 4'b0} : {4'b0, a[7:4]}) : a;
    assign s2 = sel[1] ? (dir ? {s1[5:0], 2'b0} : {2'b0, s1[7:2]}) : s1;
    assign out = sel[0] ? (dir ? {s2[6:0], 1'b0} : {1'b0, s2[7:1]}) : s2;
endmodule