`timescale 1ns / 1ps

// ==============================================================================
// 1. Structural Primitives
// ==============================================================================
module dff (
    input clk, input d, output reg q
);
    always @(posedge clk) q <= d;
endmodule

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
// 2. Top Level: 8x8 Pipelined Wallace Tree (CSA Array Architecture)
// ==============================================================================
module wallace_8x8_pipelined (
    input  clk,
    input  [7:0] A,
    input  [7:0] B,
    output [15:0] Prod
);

    // =====================================================
    // PIPELINE STAGE 1: Partial Products
    // =====================================================
    wire [7:0] pp0, pp1, pp2, pp3, pp4, pp5, pp6, pp7;
    wire [7:0] pp0_r, pp1_r, pp2_r, pp3_r, pp4_r, pp5_r, pp6_r, pp7_r;

    // AND array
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

    // DFFs to register the 64 partial products
    dff d0_0(clk, pp0[0], pp0_r[0]); dff d0_1(clk, pp0[1], pp0_r[1]); dff d0_2(clk, pp0[2], pp0_r[2]); dff d0_3(clk, pp0[3], pp0_r[3]);
    dff d0_4(clk, pp0[4], pp0_r[4]); dff d0_5(clk, pp0[5], pp0_r[5]); dff d0_6(clk, pp0[6], pp0_r[6]); dff d0_7(clk, pp0[7], pp0_r[7]);
    
    dff d1_0(clk, pp1[0], pp1_r[0]); dff d1_1(clk, pp1[1], pp1_r[1]); dff d1_2(clk, pp1[2], pp1_r[2]); dff d1_3(clk, pp1[3], pp1_r[3]);
    dff d1_4(clk, pp1[4], pp1_r[4]); dff d1_5(clk, pp1[5], pp1_r[5]); dff d1_6(clk, pp1[6], pp1_r[6]); dff d1_7(clk, pp1[7], pp1_r[7]);
    
    dff d2_0(clk, pp2[0], pp2_r[0]); dff d2_1(clk, pp2[1], pp2_r[1]); dff d2_2(clk, pp2[2], pp2_r[2]); dff d2_3(clk, pp2[3], pp2_r[3]);
    dff d2_4(clk, pp2[4], pp2_r[4]); dff d2_5(clk, pp2[5], pp2_r[5]); dff d2_6(clk, pp2[6], pp2_r[6]); dff d2_7(clk, pp2[7], pp2_r[7]);
    
    dff d3_0(clk, pp3[0], pp3_r[0]); dff d3_1(clk, pp3[1], pp3_r[1]); dff d3_2(clk, pp3[2], pp3_r[2]); dff d3_3(clk, pp3[3], pp3_r[3]);
    dff d3_4(clk, pp3[4], pp3_r[4]); dff d3_5(clk, pp3[5], pp3_r[5]); dff d3_6(clk, pp3[6], pp3_r[6]); dff d3_7(clk, pp3[7], pp3_r[7]);
    
    dff d4_0(clk, pp4[0], pp4_r[0]); dff d4_1(clk, pp4[1], pp4_r[1]); dff d4_2(clk, pp4[2], pp4_r[2]); dff d4_3(clk, pp4[3], pp4_r[3]);
    dff d4_4(clk, pp4[4], pp4_r[4]); dff d4_5(clk, pp4[5], pp4_r[5]); dff d4_6(clk, pp4[6], pp4_r[6]); dff d4_7(clk, pp4[7], pp4_r[7]);
    
    dff d5_0(clk, pp5[0], pp5_r[0]); dff d5_1(clk, pp5[1], pp5_r[1]); dff d5_2(clk, pp5[2], pp5_r[2]); dff d5_3(clk, pp5[3], pp5_r[3]);
    dff d5_4(clk, pp5[4], pp5_r[4]); dff d5_5(clk, pp5[5], pp5_r[5]); dff d5_6(clk, pp5[6], pp5_r[6]); dff d5_7(clk, pp5[7], pp5_r[7]);
    
    dff d6_0(clk, pp6[0], pp6_r[0]); dff d6_1(clk, pp6[1], pp6_r[1]); dff d6_2(clk, pp6[2], pp6_r[2]); dff d6_3(clk, pp6[3], pp6_r[3]);
    dff d6_4(clk, pp6[4], pp6_r[4]); dff d6_5(clk, pp6[5], pp6_r[5]); dff d6_6(clk, pp6[6], pp6_r[6]); dff d6_7(clk, pp6[7], pp6_r[7]);
    
    dff d7_0(clk, pp7[0], pp7_r[0]); dff d7_1(clk, pp7[1], pp7_r[1]); dff d7_2(clk, pp7[2], pp7_r[2]); dff d7_3(clk, pp7[3], pp7_r[3]);
    dff d7_4(clk, pp7[4], pp7_r[4]); dff d7_5(clk, pp7[5], pp7_r[5]); dff d7_6(clk, pp7[6], pp7_r[6]); dff d7_7(clk, pp7[7], pp7_r[7]);

    // =====================================================
    // PIPELINE STAGE 2: Wallace Reduction (Levels 1 & 2)
    // =====================================================
    wire [15:0] s1, c1_out, s2, c2_out;
    
    full_adder c1_0  (pp0_r[0], 1'b0,     1'b0,     s1[0],  c1_out[0]);
    full_adder c1_1  (pp0_r[1], pp1_r[0], 1'b0,     s1[1],  c1_out[1]);
    full_adder c1_2  (pp0_r[2], pp1_r[1], pp2_r[0], s1[2],  c1_out[2]);
    full_adder c1_3  (pp0_r[3], pp1_r[2], pp2_r[1], s1[3],  c1_out[3]);
    full_adder c1_4  (pp0_r[4], pp1_r[3], pp2_r[2], s1[4],  c1_out[4]);
    full_adder c1_5  (pp0_r[5], pp1_r[4], pp2_r[3], s1[5],  c1_out[5]);
    full_adder c1_6  (pp0_r[6], pp1_r[5], pp2_r[4], s1[6],  c1_out[6]);
    full_adder c1_7  (pp0_r[7], pp1_r[6], pp2_r[5], s1[7],  c1_out[7]);
    full_adder c1_8  (1'b0,     pp1_r[7], pp2_r[6], s1[8],  c1_out[8]);
    full_adder c1_9  (1'b0,     1'b0,     pp2_r[7], s1[9],  c1_out[9]);
    full_adder c1_10 (1'b0,     1'b0,     1'b0,     s1[10], c1_out[10]);
    full_adder c1_11 (1'b0,     1'b0,     1'b0,     s1[11], c1_out[11]);
    full_adder c1_12 (1'b0,     1'b0,     1'b0,     s1[12], c1_out[12]);
    full_adder c1_13 (1'b0,     1'b0,     1'b0,     s1[13], c1_out[13]);
    full_adder c1_14 (1'b0,     1'b0,     1'b0,     s1[14], c1_out[14]);
    full_adder c1_15 (1'b0,     1'b0,     1'b0,     s1[15], c1_out[15]);

    full_adder c2_0  (1'b0,     1'b0,     1'b0,     s2[0],  c2_out[0]);
    full_adder c2_1  (1'b0,     1'b0,     1'b0,     s2[1],  c2_out[1]);
    full_adder c2_2  (1'b0,     1'b0,     1'b0,     s2[2],  c2_out[2]);
    full_adder c2_3  (pp3_r[0], 1'b0,     1'b0,     s2[3],  c2_out[3]);
    full_adder c2_4  (pp3_r[1], pp4_r[0], 1'b0,     s2[4],  c2_out[4]);
    full_adder c2_5  (pp3_r[2], pp4_r[1], pp5_r[0], s2[5],  c2_out[5]);
    full_adder c2_6  (pp3_r[3], pp4_r[2], pp5_r[1], s2[6],  c2_out[6]);
    full_adder c2_7  (pp3_r[4], pp4_r[3], pp5_r[2], s2[7],  c2_out[7]);
    full_adder c2_8  (pp3_r[5], pp4_r[4], pp5_r[3], s2[8],  c2_out[8]);
    full_adder c2_9  (pp3_r[6], pp4_r[5], pp5_r[4], s2[9],  c2_out[9]);
    full_adder c2_10 (pp3_r[7], pp4_r[6], pp5_r[5], s2[10], c2_out[10]);
    full_adder c2_11 (1'b0,     pp4_r[7], pp5_r[6], s2[11], c2_out[11]);
    full_adder c2_12 (1'b0,     1'b0,     pp5_r[7], s2[12], c2_out[12]);
    full_adder c2_13 (1'b0,     1'b0,     1'b0,     s2[13], c2_out[13]);
    full_adder c2_14 (1'b0,     1'b0,     1'b0,     s2[14], c2_out[14]);
    full_adder c2_15 (1'b0,     1'b0,     1'b0,     s2[15], c2_out[15]);

    wire [15:0] s3, c3_out, s4, c4_out;
    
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

    full_adder c4_0  (1'b0,       1'b0,     1'b0,     s4[0],  c4_out[0]);
    full_adder c4_1  (c2_out[0],  1'b0,     1'b0,     s4[1],  c4_out[1]);
    full_adder c4_2  (c2_out[1],  1'b0,     1'b0,     s4[2],  c4_out[2]);
    full_adder c4_3  (c2_out[2],  1'b0,     1'b0,     s4[3],  c4_out[3]);
    full_adder c4_4  (c2_out[3],  1'b0,     1'b0,     s4[4],  c4_out[4]);
    full_adder c4_5  (c2_out[4],  1'b0,     1'b0,     s4[5],  c4_out[5]);
    full_adder c4_6  (c2_out[5],  pp6_r[0], 1'b0,     s4[6],  c4_out[6]);
    full_adder c4_7  (c2_out[6],  pp6_r[1], pp7_r[0], s4[7],  c4_out[7]);
    full_adder c4_8  (c2_out[7],  pp6_r[2], pp7_r[1], s4[8],  c4_out[8]);
    full_adder c4_9  (c2_out[8],  pp6_r[3], pp7_r[2], s4[9],  c4_out[9]);
    full_adder c4_10 (c2_out[9],  pp6_r[4], pp7_r[3], s4[10], c4_out[10]);
    full_adder c4_11 (c2_out[10], pp6_r[5], pp7_r[4], s4[11], c4_out[11]);
    full_adder c4_12 (c2_out[11], pp6_r[6], pp7_r[5], s4[12], c4_out[12]);
    full_adder c4_13 (c2_out[12], pp6_r[7], pp7_r[6], s4[13], c4_out[13]);
    full_adder c4_14 (c2_out[13], 1'b0,     pp7_r[7], s4[14], c4_out[14]);
    full_adder c4_15 (c2_out[14], 1'b0,     1'b0,     s4[15], c4_out[15]);

    // Registers for Stage 2 (4 vectors: s3, c3, s4, c4)
    wire [15:0] s3_r, c3_r, s4_r, c4_r;
    dff ds3_0(clk, s3[0], s3_r[0]); dff dc3_0(clk, c3_out[0], c3_r[0]); dff ds4_0(clk, s4[0], s4_r[0]); dff dc4_0(clk, c4_out[0], c4_r[0]);
    dff ds3_1(clk, s3[1], s3_r[1]); dff dc3_1(clk, c3_out[1], c3_r[1]); dff ds4_1(clk, s4[1], s4_r[1]); dff dc4_1(clk, c4_out[1], c4_r[1]);
    dff ds3_2(clk, s3[2], s3_r[2]); dff dc3_2(clk, c3_out[2], c3_r[2]); dff ds4_2(clk, s4[2], s4_r[2]); dff dc4_2(clk, c4_out[2], c4_r[2]);
    dff ds3_3(clk, s3[3], s3_r[3]); dff dc3_3(clk, c3_out[3], c3_r[3]); dff ds4_3(clk, s4[3], s4_r[3]); dff dc4_3(clk, c4_out[3], c4_r[3]);
    dff ds3_4(clk, s3[4], s3_r[4]); dff dc3_4(clk, c3_out[4], c3_r[4]); dff ds4_4(clk, s4[4], s4_r[4]); dff dc4_4(clk, c4_out[4], c4_r[4]);
    dff ds3_5(clk, s3[5], s3_r[5]); dff dc3_5(clk, c3_out[5], c3_r[5]); dff ds4_5(clk, s4[5], s4_r[5]); dff dc4_5(clk, c4_out[5], c4_r[5]);
    dff ds3_6(clk, s3[6], s3_r[6]); dff dc3_6(clk, c3_out[6], c3_r[6]); dff ds4_6(clk, s4[6], s4_r[6]); dff dc4_6(clk, c4_out[6], c4_r[6]);
    dff ds3_7(clk, s3[7], s3_r[7]); dff dc3_7(clk, c3_out[7], c3_r[7]); dff ds4_7(clk, s4[7], s4_r[7]); dff dc4_7(clk, c4_out[7], c4_r[7]);
    dff ds3_8(clk, s3[8], s3_r[8]); dff dc3_8(clk, c3_out[8], c3_r[8]); dff ds4_8(clk, s4[8], s4_r[8]); dff dc4_8(clk, c4_out[8], c4_r[8]);
    dff ds3_9(clk, s3[9], s3_r[9]); dff dc3_9(clk, c3_out[9], c3_r[9]); dff ds4_9(clk, s4[9], s4_r[9]); dff dc4_9(clk, c4_out[9], c4_r[9]);
    dff ds3_10(clk,s3[10],s3_r[10]);dff dc3_10(clk,c3_out[10],c3_r[10]);dff ds4_10(clk,s4[10],s4_r[10]);dff dc4_10(clk,c4_out[10],c4_r[10]);
    dff ds3_11(clk,s3[11],s3_r[11]);dff dc3_11(clk,c3_out[11],c3_r[11]);dff ds4_11(clk,s4[11],s4_r[11]);dff dc4_11(clk,c4_out[11],c4_r[11]);
    dff ds3_12(clk,s3[12],s3_r[12]);dff dc3_12(clk,c3_out[12],c3_r[12]);dff ds4_12(clk,s4[12],s4_r[12]);dff dc4_12(clk,c4_out[12],c4_r[12]);
    dff ds3_13(clk,s3[13],s3_r[13]);dff dc3_13(clk,c3_out[13],c3_r[13]);dff ds4_13(clk,s4[13],s4_r[13]);dff dc4_13(clk,c4_out[13],c4_r[13]);
    dff ds3_14(clk,s3[14],s3_r[14]);dff dc3_14(clk,c3_out[14],c3_r[14]);dff ds4_14(clk,s4[14],s4_r[14]);dff dc4_14(clk,c4_out[14],c4_r[14]);
    dff ds3_15(clk,s3[15],s3_r[15]);dff dc3_15(clk,c3_out[15],c3_r[15]);dff ds4_15(clk,s4[15],s4_r[15]);dff dc4_15(clk,c4_out[15],c4_r[15]);

    // =====================================================
    // PIPELINE STAGE 3: Wallace Reduction (Levels 3 & 4)
    // =====================================================
    wire [15:0] s5, c5_out;
    full_adder c5_0  (s3_r[0],  1'b0,       s4_r[0],  s5[0],  c5_out[0]);
    full_adder c5_1  (s3_r[1],  c3_r[0],    s4_r[1],  s5[1],  c5_out[1]);
    full_adder c5_2  (s3_r[2],  c3_r[1],    s4_r[2],  s5[2],  c5_out[2]);
    full_adder c5_3  (s3_r[3],  c3_r[2],    s4_r[3],  s5[3],  c5_out[3]);
    full_adder c5_4  (s3_r[4],  c3_r[3],    s4_r[4],  s5[4],  c5_out[4]);
    full_adder c5_5  (s3_r[5],  c3_r[4],    s4_r[5],  s5[5],  c5_out[5]);
    full_adder c5_6  (s3_r[6],  c3_r[5],    s4_r[6],  s5[6],  c5_out[6]);
    full_adder c5_7  (s3_r[7],  c3_r[6],    s4_r[7],  s5[7],  c5_out[7]);
    full_adder c5_8  (s3_r[8],  c3_r[7],    s4_r[8],  s5[8],  c5_out[8]);
    full_adder c5_9  (s3_r[9],  c3_r[8],    s4_r[9],  s5[9],  c5_out[9]);
    full_adder c5_10 (s3_r[10], c3_r[9],    s4_r[10], s5[10], c5_out[10]);
    full_adder c5_11 (s3_r[11], c3_r[10],   s4_r[11], s5[11], c5_out[11]);
    full_adder c5_12 (s3_r[12], c3_r[11],   s4_r[12], s5[12], c5_out[12]);
    full_adder c5_13 (s3_r[13], c3_r[12],   s4_r[13], s5[13], c5_out[13]);
    full_adder c5_14 (s3_r[14], c3_r[13],   s4_r[14], s5[14], c5_out[14]);
    full_adder c5_15 (s3_r[15], c3_r[14],   s4_r[15], s5[15], c5_out[15]);

    wire [15:0] s6, c6_out;
    full_adder c6_0  (s5[0],  1'b0,       1'b0,       s6[0],  c6_out[0]);
    full_adder c6_1  (s5[1],  c5_out[0],  c4_r[0],    s6[1],  c6_out[1]);
    full_adder c6_2  (s5[2],  c5_out[1],  c4_r[1],    s6[2],  c6_out[2]);
    full_adder c6_3  (s5[3],  c5_out[2],  c4_r[2],    s6[3],  c6_out[3]);
    full_adder c6_4  (s5[4],  c5_out[3],  c4_r[3],    s6[4],  c6_out[4]);
    full_adder c6_5  (s5[5],  c5_out[4],  c4_r[4],    s6[5],  c6_out[5]);
    full_adder c6_6  (s5[6],  c5_out[5],  c4_r[5],    s6[6],  c6_out[6]);
    full_adder c6_7  (s5[7],  c5_out[6],  c4_r[6],    s6[7],  c6_out[7]);
    full_adder c6_8  (s5[8],  c5_out[7],  c4_r[7],    s6[8],  c6_out[8]);
    full_adder c6_9  (s5[9],  c5_out[8],  c4_r[8],    s6[9],  c6_out[9]);
    full_adder c6_10 (s5[10], c5_out[9],  c4_r[9],    s6[10], c6_out[10]);
    full_adder c6_11 (s5[11], c5_out[10], c4_r[10],   s6[11], c6_out[11]);
    full_adder c6_12 (s5[12], c5_out[11], c4_r[11],   s6[12], c6_out[12]);
    full_adder c6_13 (s5[13], c5_out[12], c4_r[12],   s6[13], c6_out[13]);
    full_adder c6_14 (s5[14], c5_out[13], c4_r[13],   s6[14], c6_out[14]);
    full_adder c6_15 (s5[15], c5_out[14], c4_r[14],   s6[15], c6_out[15]);

    // Registers for Stage 3 (2 vectors: s6, c6)
    wire [15:0] s6_r, c6_r;
    dff ds6_0(clk, s6[0], s6_r[0]); dff dc6_0(clk, c6_out[0], c6_r[0]);
    dff ds6_1(clk, s6[1], s6_r[1]); dff dc6_1(clk, c6_out[1], c6_r[1]);
    dff ds6_2(clk, s6[2], s6_r[2]); dff dc6_2(clk, c6_out[2], c6_r[2]);
    dff ds6_3(clk, s6[3], s6_r[3]); dff dc6_3(clk, c6_out[3], c6_r[3]);
    dff ds6_4(clk, s6[4], s6_r[4]); dff dc6_4(clk, c6_out[4], c6_r[4]);
    dff ds6_5(clk, s6[5], s6_r[5]); dff dc6_5(clk, c6_out[5], c6_r[5]);
    dff ds6_6(clk, s6[6], s6_r[6]); dff dc6_6(clk, c6_out[6], c6_r[6]);
    dff ds6_7(clk, s6[7], s6_r[7]); dff dc6_7(clk, c6_out[7], c6_r[7]);
    dff ds6_8(clk, s6[8], s6_r[8]); dff dc6_8(clk, c6_out[8], c6_r[8]);
    dff ds6_9(clk, s6[9], s6_r[9]); dff dc6_9(clk, c6_out[9], c6_r[9]);
    dff ds6_10(clk,s6[10],s6_r[10]);dff dc6_10(clk,c6_out[10],c6_r[10]);
    dff ds6_11(clk,s6[11],s6_r[11]);dff dc6_11(clk,c6_out[11],c6_r[11]);
    dff ds6_12(clk,s6[12],s6_r[12]);dff dc6_12(clk,c6_out[12],c6_r[12]);
    dff ds6_13(clk,s6[13],s6_r[13]);dff dc6_13(clk,c6_out[13],c6_r[13]);
    dff ds6_14(clk,s6[14],s6_r[14]);dff dc6_14(clk,c6_out[14],c6_r[14]);
    dff ds6_15(clk,s6[15],s6_r[15]);dff dc6_15(clk,c6_out[15],c6_r[15]);

    // =====================================================
    // PIPELINE STAGE 4: Final RCA & Output
    // =====================================================
    wire [15:0] prod_comb;
    wire c_rca0, c_rca1, c_rca2, c_rca3, c_rca4, c_rca5, c_rca6, c_rca7;
    wire c_rca8, c_rca9, c_rca10, c_rca11, c_rca12, c_rca13, c_rca14, c_rca15;

    full_adder rca_0  (s6_r[0],  1'b0,       1'b0,    prod_comb[0],  c_rca0);
    full_adder rca_1  (s6_r[1],  c6_r[0],    c_rca0,  prod_comb[1],  c_rca1);
    full_adder rca_2  (s6_r[2],  c6_r[1],    c_rca1,  prod_comb[2],  c_rca2);
    full_adder rca_3  (s6_r[3],  c6_r[2],    c_rca2,  prod_comb[3],  c_rca3);
    full_adder rca_4  (s6_r[4],  c6_r[3],    c_rca3,  prod_comb[4],  c_rca4);
    full_adder rca_5  (s6_r[5],  c6_r[4],    c_rca4,  prod_comb[5],  c_rca5);
    full_adder rca_6  (s6_r[6],  c6_r[5],    c_rca5,  prod_comb[6],  c_rca6);
    full_adder rca_7  (s6_r[7],  c6_r[6],    c_rca6,  prod_comb[7],  c_rca7);
    full_adder rca_8  (s6_r[8],  c6_r[7],    c_rca7,  prod_comb[8],  c_rca8);
    full_adder rca_9  (s6_r[9],  c6_r[8],    c_rca8,  prod_comb[9],  c_rca9);
    full_adder rca_10 (s6_r[10], c6_r[9],    c_rca9,  prod_comb[10], c_rca10);
    full_adder rca_11 (s6_r[11], c6_r[10],   c_rca10, prod_comb[11], c_rca11);
    full_adder rca_12 (s6_r[12], c6_r[11],   c_rca11, prod_comb[12], c_rca12);
    full_adder rca_13 (s6_r[13], c6_r[12],   c_rca12, prod_comb[13], c_rca13);
    full_adder rca_14 (s6_r[14], c6_r[13],   c_rca13, prod_comb[14], c_rca14);
    full_adder rca_15 (s6_r[15], c6_r[14],   c_rca14, prod_comb[15], c_rca15); // MSB carry drops off

    // Final Output Registers (Stage 4)
    dff dout_0(clk, prod_comb[0], Prod[0]);
    dff dout_1(clk, prod_comb[1], Prod[1]);
    dff dout_2(clk, prod_comb[2], Prod[2]);
    dff dout_3(clk, prod_comb[3], Prod[3]);
    dff dout_4(clk, prod_comb[4], Prod[4]);
    dff dout_5(clk, prod_comb[5], Prod[5]);
    dff dout_6(clk, prod_comb[6], Prod[6]);
    dff dout_7(clk, prod_comb[7], Prod[7]);
    dff dout_8(clk, prod_comb[8], Prod[8]);
    dff dout_9(clk, prod_comb[9], Prod[9]);
    dff dout_10(clk,prod_comb[10],Prod[10]);
    dff dout_11(clk,prod_comb[11],Prod[11]);
    dff dout_12(clk,prod_comb[12],Prod[12]);
    dff dout_13(clk,prod_comb[13],Prod[13]);
    dff dout_14(clk,prod_comb[14],Prod[14]);
    dff dout_15(clk,prod_comb[15],Prod[15]);

endmodule