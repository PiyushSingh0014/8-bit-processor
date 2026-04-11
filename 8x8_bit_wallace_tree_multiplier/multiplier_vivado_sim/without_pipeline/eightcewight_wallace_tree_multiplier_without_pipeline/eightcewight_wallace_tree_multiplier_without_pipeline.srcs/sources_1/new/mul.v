`timescale 1ns / 1ps

// ==============================================================================
// 1. Structural Primitives
// ==============================================================================
module full_adder (
    input  a, b, cin,
    output sum, cout
);
    wire w1, w2, w3;
    xor (w1, a, b);
    xor (sum, w1, cin);
    
    and (w2, w1, cin);
    and (w3, a, b);
    or  (cout, w2, w3);
endmodule

// ==============================================================================
// 2. Top Level: 8x8 Wallace Tree (CSA Array Implementation)
// ==============================================================================
module wallace_8x8_unpipelined (
    input  [7:0] A,
    input  [7:0] B,
    output [15:0] Prod
);

    wire [7:0] pp0, pp1, pp2, pp3, pp4, pp5, pp6, pp7;

    // -----------------------------------------------------
    // STAGE 0: Generate Partial Products (AND Array)
    // -----------------------------------------------------
    and (pp0[0], A[0], B[0]); and (pp0[1], A[1], B[0]); and (pp0[2], A[2], B[0]); and (pp0[3], A[3], B[0]);
    and (pp0[4], A[4], B[0]); and (pp0[5], A[5], B[0]); and (pp0[6], A[6], B[0]); and (pp0[7], A[7], B[0]);
    
    and (pp1[0], A[0], B[1]); and (pp1[1], A[1], B[1]); and (pp1[2], A[2], B[1]); and (pp1[3], A[3], B[1]);
    and (pp1[4], A[4], B[1]); and (pp1[5], A[5], B[1]); and (pp1[6], A[6], B[1]); and (pp1[7], A[7], B[1]);
    
    and (pp2[0], A[0], B[2]); and (pp2[1], A[1], B[2]); and (pp2[2], A[2], B[2]); and (pp2[3], A[3], B[2]);
    and (pp2[4], A[4], B[2]); and (pp2[5], A[5], B[2]); and (pp2[6], A[6], B[2]); and (pp2[7], A[7], B[2]);
    
    and (pp3[0], A[0], B[3]); and (pp3[1], A[1], B[3]); and (pp3[2], A[2], B[3]); and (pp3[3], A[3], B[3]);
    and (pp3[4], A[4], B[3]); and (pp3[5], A[5], B[3]); and (pp3[6], A[6], B[3]); and (pp3[7], A[7], B[3]);
    
    and (pp4[0], A[0], B[4]); and (pp4[1], A[1], B[4]); and (pp4[2], A[2], B[4]); and (pp4[3], A[3], B[4]);
    and (pp4[4], A[4], B[4]); and (pp4[5], A[5], B[4]); and (pp4[6], A[6], B[4]); and (pp4[7], A[7], B[4]);
    
    and (pp5[0], A[0], B[5]); and (pp5[1], A[1], B[5]); and (pp5[2], A[2], B[5]); and (pp5[3], A[3], B[5]);
    and (pp5[4], A[4], B[5]); and (pp5[5], A[5], B[5]); and (pp5[6], A[6], B[5]); and (pp5[7], A[7], B[5]);
    
    and (pp6[0], A[0], B[6]); and (pp6[1], A[1], B[6]); and (pp6[2], A[2], B[6]); and (pp6[3], A[3], B[6]);
    and (pp6[4], A[4], B[6]); and (pp6[5], A[5], B[6]); and (pp6[6], A[6], B[6]); and (pp6[7], A[7], B[6]);
    
    and (pp7[0], A[0], B[7]); and (pp7[1], A[1], B[7]); and (pp7[2], A[2], B[7]); and (pp7[3], A[3], B[7]);
    and (pp7[4], A[4], B[7]); and (pp7[5], A[5], B[7]); and (pp7[6], A[6], B[7]); and (pp7[7], A[7], B[7]);

    // -----------------------------------------------------
    // LEVEL 1: Compress Rows 0,1,2 and Rows 3,4,5
    // -----------------------------------------------------
    wire [15:0] s1, c1_out;
    full_adder c1_0  (pp0[0], 1'b0,   1'b0,   s1[0],  c1_out[0]);
    full_adder c1_1  (pp0[1], pp1[0], 1'b0,   s1[1],  c1_out[1]);
    full_adder c1_2  (pp0[2], pp1[1], pp2[0], s1[2],  c1_out[2]);
    full_adder c1_3  (pp0[3], pp1[2], pp2[1], s1[3],  c1_out[3]);
    full_adder c1_4  (pp0[4], pp1[3], pp2[2], s1[4],  c1_out[4]);
    full_adder c1_5  (pp0[5], pp1[4], pp2[3], s1[5],  c1_out[5]);
    full_adder c1_6  (pp0[6], pp1[5], pp2[4], s1[6],  c1_out[6]);
    full_adder c1_7  (pp0[7], pp1[6], pp2[5], s1[7],  c1_out[7]);
    full_adder c1_8  (1'b0,   pp1[7], pp2[6], s1[8],  c1_out[8]);
    full_adder c1_9  (1'b0,   1'b0,   pp2[7], s1[9],  c1_out[9]);
    full_adder c1_10 (1'b0,   1'b0,   1'b0,   s1[10], c1_out[10]);
    full_adder c1_11 (1'b0,   1'b0,   1'b0,   s1[11], c1_out[11]);
    full_adder c1_12 (1'b0,   1'b0,   1'b0,   s1[12], c1_out[12]);
    full_adder c1_13 (1'b0,   1'b0,   1'b0,   s1[13], c1_out[13]);
    full_adder c1_14 (1'b0,   1'b0,   1'b0,   s1[14], c1_out[14]);
    full_adder c1_15 (1'b0,   1'b0,   1'b0,   s1[15], c1_out[15]);

    wire [15:0] s2, c2_out;
    full_adder c2_0  (1'b0,   1'b0,   1'b0,   s2[0],  c2_out[0]);
    full_adder c2_1  (1'b0,   1'b0,   1'b0,   s2[1],  c2_out[1]);
    full_adder c2_2  (1'b0,   1'b0,   1'b0,   s2[2],  c2_out[2]);
    full_adder c2_3  (pp3[0], 1'b0,   1'b0,   s2[3],  c2_out[3]);
    full_adder c2_4  (pp3[1], pp4[0], 1'b0,   s2[4],  c2_out[4]);
    full_adder c2_5  (pp3[2], pp4[1], pp5[0], s2[5],  c2_out[5]);
    full_adder c2_6  (pp3[3], pp4[2], pp5[1], s2[6],  c2_out[6]);
    full_adder c2_7  (pp3[4], pp4[3], pp5[2], s2[7],  c2_out[7]);
    full_adder c2_8  (pp3[5], pp4[4], pp5[3], s2[8],  c2_out[8]);
    full_adder c2_9  (pp3[6], pp4[5], pp5[4], s2[9],  c2_out[9]);
    full_adder c2_10 (pp3[7], pp4[6], pp5[5], s2[10], c2_out[10]);
    full_adder c2_11 (1'b0,   pp4[7], pp5[6], s2[11], c2_out[11]);
    full_adder c2_12 (1'b0,   1'b0,   pp5[7], s2[12], c2_out[12]);
    full_adder c2_13 (1'b0,   1'b0,   1'b0,   s2[13], c2_out[13]);
    full_adder c2_14 (1'b0,   1'b0,   1'b0,   s2[14], c2_out[14]);
    full_adder c2_15 (1'b0,   1'b0,   1'b0,   s2[15], c2_out[15]);

    // -----------------------------------------------------
    // LEVEL 2: Compress S1, C1_shift, S2  ||  C2_shift, Row 6, Row 7
    // -----------------------------------------------------
    wire [15:0] s3, c3_out;
    full_adder c3_0  (s1[0],  1'b0,       s2[0],  s3[0],  c3_out[0]);
    full_adder c3_1  (s1[1],  c1_out[0],  s2[1],  s3[1],  c3_out[1]);
    full_adder c3_2  (s1[2],  c1_out[1],  s2[2],  s3[2],  c3_out[2]);
    full_adder c3_3  (s1[3],  c1_out[2],  s2[3],  s3[3],  c3_out[3]);
    full_adder c3_4  (s1[4],  c1_out[3],  s2[4],  s3[4],  c3_out[4]);
    full_adder c3_5  (s1[5],  c1_out[4],  s2[5],  s3[5],  c3_out[5]);
    full_adder c3_6  (s1[6],  c1_out[5],  s2[6],  s3[6],  c3_out[6]);
    full_adder c3_7  (s1[7],  c1_out[6],  s2[7],  s3[7],  c3_out[7]);
    full_adder c3_8  (s1[8],  c1_out[7],  s2[8],  s3[8],  c3_out[8]);
    full_adder c3_9  (s1[9],  c1_out[8],  s2[9],  s3[9],  c3_out[9]);
    full_adder c3_10 (s1[10], c1_out[9],  s2[10], s3[10], c3_out[10]);
    full_adder c3_11 (s1[11], c1_out[10], s2[11], s3[11], c3_out[11]);
    full_adder c3_12 (s1[12], c1_out[11], s2[12], s3[12], c3_out[12]);
    full_adder c3_13 (s1[13], c1_out[12], s2[13], s3[13], c3_out[13]);
    full_adder c3_14 (s1[14], c1_out[13], s2[14], s3[14], c3_out[14]);
    full_adder c3_15 (s1[15], c1_out[14], s2[15], s3[15], c3_out[15]);

    wire [15:0] s4, c4_out;
    full_adder c4_0  (1'b0,       1'b0,   1'b0,   s4[0],  c4_out[0]);
    full_adder c4_1  (c2_out[0],  1'b0,   1'b0,   s4[1],  c4_out[1]);
    full_adder c4_2  (c2_out[1],  1'b0,   1'b0,   s4[2],  c4_out[2]);
    full_adder c4_3  (c2_out[2],  1'b0,   1'b0,   s4[3],  c4_out[3]);
    full_adder c4_4  (c2_out[3],  1'b0,   1'b0,   s4[4],  c4_out[4]);
    full_adder c4_5  (c2_out[4],  1'b0,   1'b0,   s4[5],  c4_out[5]);
    full_adder c4_6  (c2_out[5],  pp6[0], 1'b0,   s4[6],  c4_out[6]);
    full_adder c4_7  (c2_out[6],  pp6[1], pp7[0], s4[7],  c4_out[7]);
    full_adder c4_8  (c2_out[7],  pp6[2], pp7[1], s4[8],  c4_out[8]);
    full_adder c4_9  (c2_out[8],  pp6[3], pp7[2], s4[9],  c4_out[9]);
    full_adder c4_10 (c2_out[9],  pp6[4], pp7[3], s4[10], c4_out[10]);
    full_adder c4_11 (c2_out[10], pp6[5], pp7[4], s4[11], c4_out[11]);
    full_adder c4_12 (c2_out[11], pp6[6], pp7[5], s4[12], c4_out[12]);
    full_adder c4_13 (c2_out[12], pp6[7], pp7[6], s4[13], c4_out[13]);
    full_adder c4_14 (c2_out[13], 1'b0,   pp7[7], s4[14], c4_out[14]);
    full_adder c4_15 (c2_out[14], 1'b0,   1'b0,   s4[15], c4_out[15]);

    // -----------------------------------------------------
    // LEVEL 3: Compress S3, C3_shift, S4
    // -----------------------------------------------------
    wire [15:0] s5, c5_out;
    full_adder c5_0  (s3[0],  1'b0,       s4[0],  s5[0],  c5_out[0]);
    full_adder c5_1  (s3[1],  c3_out[0],  s4[1],  s5[1],  c5_out[1]);
    full_adder c5_2  (s3[2],  c3_out[1],  s4[2],  s5[2],  c5_out[2]);
    full_adder c5_3  (s3[3],  c3_out[2],  s4[3],  s5[3],  c5_out[3]);
    full_adder c5_4  (s3[4],  c3_out[3],  s4[4],  s5[4],  c5_out[4]);
    full_adder c5_5  (s3[5],  c3_out[4],  s4[5],  s5[5],  c5_out[5]);
    full_adder c5_6  (s3[6],  c3_out[5],  s4[6],  s5[6],  c5_out[6]);
    full_adder c5_7  (s3[7],  c3_out[6],  s4[7],  s5[7],  c5_out[7]);
    full_adder c5_8  (s3[8],  c3_out[7],  s4[8],  s5[8],  c5_out[8]);
    full_adder c5_9  (s3[9],  c3_out[8],  s4[9],  s5[9],  c5_out[9]);
    full_adder c5_10 (s3[10], c3_out[9],  s4[10], s5[10], c5_out[10]);
    full_adder c5_11 (s3[11], c3_out[10], s4[11], s5[11], c5_out[11]);
    full_adder c5_12 (s3[12], c3_out[11], s4[12], s5[12], c5_out[12]);
    full_adder c5_13 (s3[13], c3_out[12], s4[13], s5[13], c5_out[13]);
    full_adder c5_14 (s3[14], c3_out[13], s4[14], s5[14], c5_out[14]);
    full_adder c5_15 (s3[15], c3_out[14], s4[15], s5[15], c5_out[15]);

    // -----------------------------------------------------
    // LEVEL 4: Compress S5, C5_shift, C4_shift
    // -----------------------------------------------------
    wire [15:0] s6, c6_out;
    full_adder c6_0  (s5[0],  1'b0,       1'b0,       s6[0],  c6_out[0]);
    full_adder c6_1  (s5[1],  c5_out[0],  c4_out[0],  s6[1],  c6_out[1]);
    full_adder c6_2  (s5[2],  c5_out[1],  c4_out[1],  s6[2],  c6_out[2]);
    full_adder c6_3  (s5[3],  c5_out[2],  c4_out[2],  s6[3],  c6_out[3]);
    full_adder c6_4  (s5[4],  c5_out[3],  c4_out[3],  s6[4],  c6_out[4]);
    full_adder c6_5  (s5[5],  c5_out[4],  c4_out[4],  s6[5],  c6_out[5]);
    full_adder c6_6  (s5[6],  c5_out[5],  c4_out[5],  s6[6],  c6_out[6]);
    full_adder c6_7  (s5[7],  c5_out[6],  c4_out[6],  s6[7],  c6_out[7]);
    full_adder c6_8  (s5[8],  c5_out[7],  c4_out[7],  s6[8],  c6_out[8]);
    full_adder c6_9  (s5[9],  c5_out[8],  c4_out[8],  s6[9],  c6_out[9]);
    full_adder c6_10 (s5[10], c5_out[9],  c4_out[9],  s6[10], c6_out[10]);
    full_adder c6_11 (s5[11], c5_out[10], c4_out[10], s6[11], c6_out[11]);
    full_adder c6_12 (s5[12], c5_out[11], c4_out[11], s6[12], c6_out[12]);
    full_adder c6_13 (s5[13], c5_out[12], c4_out[12], s6[13], c6_out[13]);
    full_adder c6_14 (s5[14], c5_out[13], c4_out[13], s6[14], c6_out[14]);
    full_adder c6_15 (s5[15], c5_out[14], c4_out[14], s6[15], c6_out[15]);

    // -----------------------------------------------------
    // LEVEL 5: Final Ripple Carry Adder
    // -----------------------------------------------------
    wire c_rca0, c_rca1, c_rca2, c_rca3, c_rca4, c_rca5, c_rca6, c_rca7;
    wire c_rca8, c_rca9, c_rca10, c_rca11, c_rca12, c_rca13, c_rca14, c_rca15;

    // We add the final Sum vector and the shifted Carry vector
    full_adder rca_0  (s6[0],  1'b0,       1'b0,    Prod[0],  c_rca0);
    full_adder rca_1  (s6[1],  c6_out[0],  c_rca0,  Prod[1],  c_rca1);
    full_adder rca_2  (s6[2],  c6_out[1],  c_rca1,  Prod[2],  c_rca2);
    full_adder rca_3  (s6[3],  c6_out[2],  c_rca2,  Prod[3],  c_rca3);
    full_adder rca_4  (s6[4],  c6_out[3],  c_rca3,  Prod[4],  c_rca4);
    full_adder rca_5  (s6[5],  c6_out[4],  c_rca4,  Prod[5],  c_rca5);
    full_adder rca_6  (s6[6],  c6_out[5],  c_rca5,  Prod[6],  c_rca6);
    full_adder rca_7  (s6[7],  c6_out[6],  c_rca6,  Prod[7],  c_rca7);
    full_adder rca_8  (s6[8],  c6_out[7],  c_rca7,  Prod[8],  c_rca8);
    full_adder rca_9  (s6[9],  c6_out[8],  c_rca8,  Prod[9],  c_rca9);
    full_adder rca_10 (s6[10], c6_out[9],  c_rca9,  Prod[10], c_rca10);
    full_adder rca_11 (s6[11], c6_out[10], c_rca10, Prod[11], c_rca11);
    full_adder rca_12 (s6[12], c6_out[11], c_rca11, Prod[12], c_rca12);
    full_adder rca_13 (s6[13], c6_out[12], c_rca12, Prod[13], c_rca13);
    full_adder rca_14 (s6[14], c6_out[13], c_rca13, Prod[14], c_rca14);
    full_adder rca_15 (s6[15], c6_out[14], c_rca14, Prod[15], c_rca15);

endmodule