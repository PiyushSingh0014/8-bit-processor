module csa_row (
    input [15:0] in1, in2, in3,
    output [15:0] sum, cout
);
    full_adder fa0 (in1[0],  in2[0],  in3[0],  sum[0],  cout[0]);
    full_adder fa1 (in1[1],  in2[1],  in3[1],  sum[1],  cout[1]);
    full_adder fa2 (in1[2],  in2[2],  in3[2],  sum[2],  cout[2]);
    full_adder fa3 (in1[3],  in2[3],  in3[3],  sum[3],  cout[3]);
    full_adder fa4 (in1[4],  in2[4],  in3[4],  sum[4],  cout[4]);
    full_adder fa5 (in1[5],  in2[5],  in3[5],  sum[5],  cout[5]);
    full_adder fa6 (in1[6],  in2[6],  in3[6],  sum[6],  cout[6]);
    full_adder fa7 (in1[7],  in2[7],  in3[7],  sum[7],  cout[7]);
    full_adder fa8 (in1[8],  in2[8],  in3[8],  sum[8],  cout[8]);
    full_adder fa9 (in1[9],  in2[9],  in3[9],  sum[9],  cout[9]);
    full_adder fa10(in1[10], in2[10], in3[10], sum[10], cout[10]);
    full_adder fa11(in1[11], in2[11], in3[11], sum[11], cout[11]);
    full_adder fa12(in1[12], in2[12], in3[12], sum[12], cout[12]);
    full_adder fa13(in1[13], in2[13], in3[13], sum[13], cout[13]);
    full_adder fa14(in1[14], in2[14], in3[14], sum[14], cout[14]);
    full_adder fa15(in1[15], in2[15], in3[15], sum[15], cout[15]);
endmodule
