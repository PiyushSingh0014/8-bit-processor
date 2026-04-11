`timescale 1ns / 1ps

// ==============================================================================
// 1. Structural Primitives & Registers
// ==============================================================================

// Standard 1-bit D-Flip-Flop
module dff (input clk, input d, output reg q);
    always @(posedge clk) q <= d;
endmodule

// 4-bit Structural Pipeline Register
module dff_4bit (input clk, input [3:0] d, output [3:0] q);
    dff d0(clk, d[0], q[0]); dff d1(clk, d[1], q[1]);
    dff d2(clk, d[2], q[2]); dff d3(clk, d[3], q[3]);
endmodule

// 5-bit Structural Pipeline Register
module dff_5bit (input clk, input [4:0] d, output [4:0] q);
    dff d0(clk, d[0], q[0]); dff d1(clk, d[1], q[1]);
    dff d2(clk, d[2], q[2]); dff d3(clk, d[3], q[3]);
    dff d4(clk, d[4], q[4]);
endmodule

// Multiplexers
module mux2to1 (input in0, input in1, input sel, output out);
    wire sel_n, w1, w2;
    not (sel_n, sel);
    and (w1, in0, sel_n);
    and (w2, in1, sel);
    or  (out, w1, w2);
endmodule

module mux2to1_5bit (input [4:0] in0, input [4:0] in1, input sel, output [4:0] out);
    mux2to1 m0 (in0[0], in1[0], sel, out[0]); mux2to1 m1 (in0[1], in1[1], sel, out[1]);
    mux2to1 m2 (in0[2], in1[2], sel, out[2]); mux2to1 m3 (in0[3], in1[3], sel, out[3]);
    mux2to1 m4 (in0[4], in1[4], sel, out[4]);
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

// 5-bit Adder/Subtractor (ctrl=0 Add, ctrl=1 Sub)
module add_sub_5bit (input [4:0] A, input [4:0] B, input ctrl, output [4:0] S);
    wire [4:0] B_xor;
    wire [5:0] C;
    
    buf (C[0], ctrl);
    xor x0(B_xor[0], B[0], ctrl); xor x1(B_xor[1], B[1], ctrl); 
    xor x2(B_xor[2], B[2], ctrl); xor x3(B_xor[3], B[3], ctrl); 
    xor x4(B_xor[4], B[4], ctrl);

    full_adder fa0(A[0], B_xor[0], C[0], S[0], C[1]); 
    full_adder fa1(A[1], B_xor[1], C[1], S[1], C[2]);
    full_adder fa2(A[2], B_xor[2], C[2], S[2], C[3]); 
    full_adder fa3(A[3], B_xor[3], C[3], S[3], C[4]);
    full_adder fa4(A[4], B_xor[4], C[4], S[4], C[5]);
endmodule

// 5-bit Adder (For remainder correction)
module adder_5bit (input [4:0] A, input [4:0] B, output [4:0] S);
    wire c1, c2, c3, c4, c5;
    half_adder ha0(A[0], B[0], S[0], c1); full_adder fa1(A[1], B[1], c1, S[1], c2);
    full_adder fa2(A[2], B[2], c2, S[2], c3); full_adder fa3(A[3], B[3], c3, S[3], c4);
    full_adder fa4(A[4], B[4], c4, S[4], c5);
endmodule

// ==============================================================================
// 2. Combinational Division Stage
// ==============================================================================
module div_stage_comb (
    input  [4:0] A_in,
    input  [3:0] Q_in,
    input  [3:0] M,
    output [4:0] A_out,
    output [3:0] Q_out
);
    wire ctrl, q_bit;
    
    // Determine Add/Sub based on sign of A
    not (ctrl, A_in[4]); 

    add_sub_5bit addsub (
        .A({A_in[3], A_in[2], A_in[1], A_in[0], Q_in[3]}), // Shift {A,Q} left
        .B({1'b0, M[3], M[2], M[1], M[0]}),               // Pad M with 0
        .ctrl(ctrl),
        .S(A_out)
    );

    // New quotient bit
    not (q_bit, A_out[4]);

    // Shift Q left and push new bit
    buf (Q_out[0], q_bit);
    buf (Q_out[1], Q_in[0]); 
    buf (Q_out[2], Q_in[1]); 
    buf (Q_out[3], Q_in[2]);
endmodule

// ==============================================================================
// 3. Top Level: 4-bit Pipelined Non-Restoring Divider
// ==============================================================================
module non_restoring_divider_4bit_pipelined (
    input  clk,
    input  [3:0] Dividend,
    input  [3:0] Divisor,
    output [3:0] Quotient,
    output [3:0] Remainder
);
    // Combinational outputs
    wire [4:0] A1_c, A2_c, A3_c, A4_c;
    wire [3:0] Q1_c, Q2_c, Q3_c, Q4_c;

    // Pipeline Registers
    wire [4:0] A1, A2, A3, A4;
    wire [3:0] Q1, Q2, Q3, Q4;
    wire [3:0] M1, M2, M3, M4; // Divisor pipeline

    // --- STAGE 1 ---
    div_stage_comb stg1 (.A_in(5'b00000), .Q_in(Dividend), .M(Divisor), .A_out(A1_c), .Q_out(Q1_c));
    dff_5bit reg_A1 (.clk(clk), .d(A1_c), .q(A1));
    dff_4bit reg_Q1 (.clk(clk), .d(Q1_c), .q(Q1));
    dff_4bit reg_M1 (.clk(clk), .d(Divisor), .q(M1));

    // --- STAGE 2 ---
    div_stage_comb stg2 (.A_in(A1), .Q_in(Q1), .M(M1), .A_out(A2_c), .Q_out(Q2_c));
    dff_5bit reg_A2 (.clk(clk), .d(A2_c), .q(A2));
    dff_4bit reg_Q2 (.clk(clk), .d(Q2_c), .q(Q2));
    dff_4bit reg_M2 (.clk(clk), .d(M1), .q(M2));

    // --- STAGE 3 ---
    div_stage_comb stg3 (.A_in(A2), .Q_in(Q2), .M(M2), .A_out(A3_c), .Q_out(Q3_c));
    dff_5bit reg_A3 (.clk(clk), .d(A3_c), .q(A3));
    dff_4bit reg_Q3 (.clk(clk), .d(Q3_c), .q(Q3));
    dff_4bit reg_M3 (.clk(clk), .d(M2), .q(M3));

    // --- STAGE 4 ---
    div_stage_comb stg4 (.A_in(A3), .Q_in(Q3), .M(M3), .A_out(A4_c), .Q_out(Q4_c));
    dff_5bit reg_A4 (.clk(clk), .d(A4_c), .q(A4));
    dff_4bit reg_Q4 (.clk(clk), .d(Q4_c), .q(Q4));
    dff_4bit reg_M4 (.clk(clk), .d(M3), .q(M4));

    // --- STAGE 5: Correction & Final Output ---
    wire [4:0] rem_add_c, rem_c;
    wire [3:0] rem_final;
    
    // If A4 is negative, add divisor back
    adder_5bit corr_add (.A(A4), .B({1'b0, M4[3], M4[2], M4[1], M4[0]}), .S(rem_add_c));
    mux2to1_5bit corr_mux (.in0(A4), .in1(rem_add_c), .sel(A4[4]), .out(rem_c));

    // Drop the sign bit for the 4-bit output
    buf (rem_final[0], rem_c[0]);
    buf (rem_final[1], rem_c[1]);
    buf (rem_final[2], rem_c[2]);
    buf (rem_final[3], rem_c[3]);

    dff_4bit reg_Quot (.clk(clk), .d(Q4), .q(Quotient));
    dff_4bit reg_Rem  (.clk(clk), .d(rem_final), .q(Remainder));

endmodule