`timescale 1ns / 1ps

module dff (
    input clk,
    input d,
    output reg q
);
    always @(posedge clk) begin
        q <= d;
    end
endmodule

module half_adder (
    input  a, b,
    output sum, cout
);
    xor (sum, a, b);
    and (cout, a, b);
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
// Top Level: 4x4 Pipelined Wallace Tree
// ==============================================================================
module wallace_4x4_pipelined (
    input  clk,
    input  [3:0] A,
    input  [3:0] B,
    output [7:0] Prod
);

    // -----------------------------------------------------
    // STAGE 1: Partial Product Generation
    // -----------------------------------------------------
    wire [3:0] pp0, pp1, pp2, pp3;
    wire [3:0] pp0_r, pp1_r, pp2_r, pp3_r; // Stage 1 pipeline registers

    // AND array
    and (pp0[0], A[0], B[0]); and (pp0[1], A[1], B[0]); and (pp0[2], A[2], B[0]); and (pp0[3], A[3], B[0]);
    and (pp1[0], A[0], B[1]); and (pp1[1], A[1], B[1]); and (pp1[2], A[2], B[1]); and (pp1[3], A[3], B[1]);
    and (pp2[0], A[0], B[2]); and (pp2[1], A[1], B[2]); and (pp2[2], A[2], B[2]); and (pp2[3], A[3], B[2]);
    and (pp3[0], A[0], B[3]); and (pp3[1], A[1], B[3]); and (pp3[2], A[2], B[3]); and (pp3[3], A[3], B[3]);

    // Pipeline 1: Latch all 16 partial products
    dff d_p00 (clk, pp0[0], pp0_r[0]); dff d_p01 (clk, pp0[1], pp0_r[1]);
    dff d_p02 (clk, pp0[2], pp0_r[2]); dff d_p03 (clk, pp0[3], pp0_r[3]);
    
    dff d_p10 (clk, pp1[0], pp1_r[0]); dff d_p11 (clk, pp1[1], pp1_r[1]);
    dff d_p12 (clk, pp1[2], pp1_r[2]); dff d_p13 (clk, pp1[3], pp1_r[3]);
    
    dff d_p20 (clk, pp2[0], pp2_r[0]); dff d_p21 (clk, pp2[1], pp2_r[1]);
    dff d_p22 (clk, pp2[2], pp2_r[2]); dff d_p23 (clk, pp2[3], pp2_r[3]);
    
    dff d_p30 (clk, pp3[0], pp3_r[0]); dff d_p31 (clk, pp3[1], pp3_r[1]);
    dff d_p32 (clk, pp3[2], pp3_r[2]); dff d_p33 (clk, pp3[3], pp3_r[3]);

    // -----------------------------------------------------
    // STAGE 2: Wallace Tree Reduction
    // -----------------------------------------------------
    wire s1_1, c1_2;
    wire s1_2, c1_3;
    wire s1_3, c1_4;
    wire s1_4, c1_5;

    // Level 1 Reduction
    half_adder stg1_ha_c1 (pp0_r[1], pp1_r[0], s1_1, c1_2);
    full_adder stg1_fa_c2 (pp0_r[2], pp1_r[1], pp2_r[0], s1_2, c1_3);
    full_adder stg1_fa_c3 (pp0_r[3], pp1_r[2], pp2_r[1], s1_3, c1_4);
    half_adder stg1_ha_c4 (pp1_r[3], pp2_r[2], s1_4, c1_5);

    wire s2_2, c2_3;
    wire s2_3, c2_4;
    wire s2_4, c2_5;
    wire s2_5, c2_6;

    // Level 2 Reduction
    half_adder stg2_ha_c2 (s1_2, c1_2, s2_2, c2_3);
    full_adder stg2_fa_c3 (s1_3, c1_3, pp3_r[0], s2_3, c2_4);
    full_adder stg2_fa_c4 (s1_4, c1_4, pp3_r[1], s2_4, c2_5);
    full_adder stg2_fa_c5 (pp2_r[3], c1_5, pp3_r[2], s2_5, c2_6);

    // Pipeline 2: Pack the tree results into two uniform 8-bit vectors (Sum and Carry)
    wire [7:0] rca_a, rca_b;

    dff d_a0 (clk, pp0_r[0], rca_a[0]); dff d_b0 (clk, 1'b0, rca_b[0]);
    dff d_a1 (clk, s1_1,     rca_a[1]); dff d_b1 (clk, 1'b0, rca_b[1]);
    dff d_a2 (clk, s2_2,     rca_a[2]); dff d_b2 (clk, 1'b0, rca_b[2]);
    dff d_a3 (clk, s2_3,     rca_a[3]); dff d_b3 (clk, c2_3, rca_b[3]);
    dff d_a4 (clk, s2_4,     rca_a[4]); dff d_b4 (clk, c2_4, rca_b[4]);
    dff d_a5 (clk, s2_5,     rca_a[5]); dff d_b5 (clk, c2_5, rca_b[5]);
    dff d_a6 (clk, pp3_r[3], rca_a[6]); dff d_b6 (clk, c2_6, rca_b[6]);
    dff d_a7 (clk, 1'b0,     rca_a[7]); dff d_b7 (clk, 1'b0, rca_b[7]);

    // -----------------------------------------------------
    // STAGE 3: Final Ripple Carry Adder & Output
    // -----------------------------------------------------
    wire [7:0] prod_comb;
    wire c_rca1, c_rca2, c_rca3, c_rca4, c_rca5, c_rca6, c_rca7;
    wire unused_cout;

    // RCA to combine the Sum and Carry vectors
    half_adder rca_0 (rca_a[0], rca_b[0], prod_comb[0], c_rca1);
    full_adder rca_1 (rca_a[1], rca_b[1], c_rca1, prod_comb[1], c_rca2);
    full_adder rca_2 (rca_a[2], rca_b[2], c_rca2, prod_comb[2], c_rca3);
    full_adder rca_3 (rca_a[3], rca_b[3], c_rca3, prod_comb[3], c_rca4);
    full_adder rca_4 (rca_a[4], rca_b[4], c_rca4, prod_comb[4], c_rca5);
    full_adder rca_5 (rca_a[5], rca_b[5], c_rca5, prod_comb[5], c_rca6);
    full_adder rca_6 (rca_a[6], rca_b[6], c_rca6, prod_comb[6], c_rca7);
    full_adder rca_7 (rca_a[7], rca_b[7], c_rca7, prod_comb[7], unused_cout);

    // Pipeline 3: Final Output Registers
    dff d_out0 (clk, prod_comb[0], Prod[0]);
    dff d_out1 (clk, prod_comb[1], Prod[1]);
    dff d_out2 (clk, prod_comb[2], Prod[2]);
    dff d_out3 (clk, prod_comb[3], Prod[3]);
    dff d_out4 (clk, prod_comb[4], Prod[4]);
    dff d_out5 (clk, prod_comb[5], Prod[5]);
    dff d_out6 (clk, prod_comb[6], Prod[6]);
    dff d_out7 (clk, prod_comb[7], Prod[7]);

endmodule