`timescale 1ns / 1ps

// ==============================================================================
// 1. Structural Primitives & Registers
// ==============================================================================

// Standard 1-bit D-Flip-Flop
module dff (input clk, input d, output reg q);
    always @(posedge clk) q <= d;
endmodule

// 8-bit Structural Pipeline Register
module dff_8bit (input clk, input [7:0] d, output [7:0] q);
    dff d0(clk, d[0], q[0]); dff d1(clk, d[1], q[1]);
    dff d2(clk, d[2], q[2]); dff d3(clk, d[3], q[3]);
    dff d4(clk, d[4], q[4]); dff d5(clk, d[5], q[5]);
    dff d6(clk, d[6], q[6]); dff d7(clk, d[7], q[7]);
endmodule

// 9-bit Structural Pipeline Register
module dff_9bit (input clk, input [8:0] d, output [8:0] q);
    dff d0(clk, d[0], q[0]); dff d1(clk, d[1], q[1]);
    dff d2(clk, d[2], q[2]); dff d3(clk, d[3], q[3]);
    dff d4(clk, d[4], q[4]); dff d5(clk, d[5], q[5]);
    dff d6(clk, d[6], q[6]); dff d7(clk, d[7], q[7]);
    dff d8(clk, d[8], q[8]);
endmodule

// Multiplexers
module mux2to1 (input in0, input in1, input sel, output out);
    wire sel_n, w1, w2;
    not (sel_n, sel);
    and (w1, in0, sel_n);
    and (w2, in1, sel);
    or  (out, w1, w2);
endmodule

module mux2to1_8bit (input [7:0] in0, input [7:0] in1, input sel, output [7:0] out);
    mux2to1 m0 (in0[0], in1[0], sel, out[0]); mux2to1 m1 (in0[1], in1[1], sel, out[1]);
    mux2to1 m2 (in0[2], in1[2], sel, out[2]); mux2to1 m3 (in0[3], in1[3], sel, out[3]);
    mux2to1 m4 (in0[4], in1[4], sel, out[4]); mux2to1 m5 (in0[5], in1[5], sel, out[5]);
    mux2to1 m6 (in0[6], in1[6], sel, out[6]); mux2to1 m7 (in0[7], in1[7], sel, out[7]);
endmodule

// Adders
module half_adder (input a, input b, output sum, output cout);
    xor (sum, a, b);
    and (cout, a, b);
endmodule

module full_adder (input a, input b, input cin, output sum, output cout);
    wire w1, w2, w3;
    xor (w1, a, b);
    xor (sum, w1, cin);
    and (w2, w1, cin);
    and (w3, a, b);
    or  (cout, w2, w3);
endmodule

// 9-bit Adder/Subtractor (ctrl=0 Add, ctrl=1 Sub)
module add_sub_9bit (input [8:0] A, input [8:0] B, input ctrl, output [8:0] S);
    wire [8:0] B_xor;
    wire [9:0] C;
    
    buf (C[0], ctrl);
    xor x0(B_xor[0], B[0], ctrl); xor x1(B_xor[1], B[1], ctrl); xor x2(B_xor[2], B[2], ctrl);
    xor x3(B_xor[3], B[3], ctrl); xor x4(B_xor[4], B[4], ctrl); xor x5(B_xor[5], B[5], ctrl);
    xor x6(B_xor[6], B[6], ctrl); xor x7(B_xor[7], B[7], ctrl); xor x8(B_xor[8], B[8], ctrl);

    full_adder fa0(A[0], B_xor[0], C[0], S[0], C[1]); full_adder fa1(A[1], B_xor[1], C[1], S[1], C[2]);
    full_adder fa2(A[2], B_xor[2], C[2], S[2], C[3]); full_adder fa3(A[3], B_xor[3], C[3], S[3], C[4]);
    full_adder fa4(A[4], B_xor[4], C[4], S[4], C[5]); full_adder fa5(A[5], B_xor[5], C[5], S[5], C[6]);
    full_adder fa6(A[6], B_xor[6], C[6], S[6], C[7]); full_adder fa7(A[7], B_xor[7], C[7], S[7], C[8]);
    full_adder fa8(A[8], B_xor[8], C[8], S[8], C[9]);
endmodule

// 8-bit Adder (For remainder correction)
module adder_8bit (input [7:0] A, input [7:0] B, output [7:0] S);
    wire c1, c2, c3, c4, c5, c6, c7, c8;
    half_adder ha0(A[0], B[0], S[0], c1); full_adder fa1(A[1], B[1], c1, S[1], c2);
    full_adder fa2(A[2], B[2], c2, S[2], c3); full_adder fa3(A[3], B[3], c3, S[3], c4);
    full_adder fa4(A[4], B[4], c4, S[4], c5); full_adder fa5(A[5], B[5], c5, S[5], c6);
    full_adder fa6(A[6], B[6], c6, S[6], c7); full_adder fa7(A[7], B[7], c7, S[7], c8);
endmodule

// ==============================================================================
// 2. Combinational Division Stage
// ==============================================================================
module div_stage_comb (
    input  [8:0] A_in,
    input  [7:0] Q_in,
    input  [7:0] M,
    output [8:0] A_out,
    output [7:0] Q_out
);
    wire ctrl, q_bit;
    
    not (ctrl, A_in[8]); 

    add_sub_9bit addsub (
        .A({A_in[7:0], Q_in[7]}), // Left shift mapped directly in wires
        .B({1'b0, M}),
        .ctrl(ctrl),
        .S(A_out)
    );

    not (q_bit, A_out[8]);

    buf (Q_out[0], q_bit);
    buf (Q_out[1], Q_in[0]); buf (Q_out[2], Q_in[1]); buf (Q_out[3], Q_in[2]);
    buf (Q_out[4], Q_in[3]); buf (Q_out[5], Q_in[4]); buf (Q_out[6], Q_in[5]);
    buf (Q_out[7], Q_in[6]);
endmodule

// ==============================================================================
// 3. Top Level: 8-bit Pipelined Non-Restoring Divider
// ==============================================================================
module non_restoring_divider_8bit_pipelined (
    input  clk,
    input  [7:0] Dividend,
    input  [7:0] Divisor,
    output [7:0] Quotient,
    output [7:0] Remainder
);
    // Wires for Combinational outputs
    wire [8:0] A1_c, A2_c, A3_c, A4_c, A5_c, A6_c, A7_c, A8_c;
    wire [7:0] Q1_c, Q2_c, Q3_c, Q4_c, Q5_c, Q6_c, Q7_c, Q8_c;

    // Wires for Pipeline Registers
    wire [8:0] A1, A2, A3, A4, A5, A6, A7, A8;
    wire [7:0] Q1, Q2, Q3, Q4, Q5, Q6, Q7, Q8;
    wire [7:0] M1, M2, M3, M4, M5, M6, M7, M8; // Divisor pipeline

    // --- STAGE 1 ---
    div_stage_comb stg1 (.A_in(9'b0), .Q_in(Dividend), .M(Divisor), .A_out(A1_c), .Q_out(Q1_c));
    dff_9bit reg_A1 (.clk(clk), .d(A1_c), .q(A1));
    dff_8bit reg_Q1 (.clk(clk), .d(Q1_c), .q(Q1));
    dff_8bit reg_M1 (.clk(clk), .d(Divisor), .q(M1));

    // --- STAGE 2 ---
    div_stage_comb stg2 (.A_in(A1), .Q_in(Q1), .M(M1), .A_out(A2_c), .Q_out(Q2_c));
    dff_9bit reg_A2 (.clk(clk), .d(A2_c), .q(A2));
    dff_8bit reg_Q2 (.clk(clk), .d(Q2_c), .q(Q2));
    dff_8bit reg_M2 (.clk(clk), .d(M1), .q(M2));

    // --- STAGE 3 ---
    div_stage_comb stg3 (.A_in(A2), .Q_in(Q2), .M(M2), .A_out(A3_c), .Q_out(Q3_c));
    dff_9bit reg_A3 (.clk(clk), .d(A3_c), .q(A3));
    dff_8bit reg_Q3 (.clk(clk), .d(Q3_c), .q(Q3));
    dff_8bit reg_M3 (.clk(clk), .d(M2), .q(M3));

    // --- STAGE 4 ---
    div_stage_comb stg4 (.A_in(A3), .Q_in(Q3), .M(M3), .A_out(A4_c), .Q_out(Q4_c));
    dff_9bit reg_A4 (.clk(clk), .d(A4_c), .q(A4));
    dff_8bit reg_Q4 (.clk(clk), .d(Q4_c), .q(Q4));
    dff_8bit reg_M4 (.clk(clk), .d(M3), .q(M4));

    // --- STAGE 5 ---
    div_stage_comb stg5 (.A_in(A4), .Q_in(Q4), .M(M4), .A_out(A5_c), .Q_out(Q5_c));
    dff_9bit reg_A5 (.clk(clk), .d(A5_c), .q(A5));
    dff_8bit reg_Q5 (.clk(clk), .d(Q5_c), .q(Q5));
    dff_8bit reg_M5 (.clk(clk), .d(M4), .q(M5));

    // --- STAGE 6 ---
    div_stage_comb stg6 (.A_in(A5), .Q_in(Q5), .M(M5), .A_out(A6_c), .Q_out(Q6_c));
    dff_9bit reg_A6 (.clk(clk), .d(A6_c), .q(A6));
    dff_8bit reg_Q6 (.clk(clk), .d(Q6_c), .q(Q6));
    dff_8bit reg_M6 (.clk(clk), .d(M5), .q(M6));

    // --- STAGE 7 ---
    div_stage_comb stg7 (.A_in(A6), .Q_in(Q6), .M(M6), .A_out(A7_c), .Q_out(Q7_c));
    dff_9bit reg_A7 (.clk(clk), .d(A7_c), .q(A7));
    dff_8bit reg_Q7 (.clk(clk), .d(Q7_c), .q(Q7));
    dff_8bit reg_M7 (.clk(clk), .d(M6), .q(M7));

    // --- STAGE 8 ---
    div_stage_comb stg8 (.A_in(A7), .Q_in(Q7), .M(M7), .A_out(A8_c), .Q_out(Q8_c));
    dff_9bit reg_A8 (.clk(clk), .d(A8_c), .q(A8));
    dff_8bit reg_Q8 (.clk(clk), .d(Q8_c), .q(Q8));
    dff_8bit reg_M8 (.clk(clk), .d(M7), .q(M8));

    // --- STAGE 9: Correction & Final Output ---
    wire [7:0] rem_add_c, rem_c;
    
    adder_8bit corr_add (.A(A8[7:0]), .B(M8), .S(rem_add_c));
    mux2to1_8bit corr_mux (.in0(A8[7:0]), .in1(rem_add_c), .sel(A8[8]), .out(rem_c));

    dff_8bit reg_Quot (.clk(clk), .d(Q8), .q(Quotient));
    dff_8bit reg_Rem  (.clk(clk), .d(rem_c), .q(Remainder));

endmodule