`timescale 1ns / 1ps

// ==============================================================================
// 1. Basic Structural Primitives
// ==============================================================================

// 2-to-1 Multiplexer (1 bit)
module mux2to1 (
    input in0, in1, sel,
    output out
);
    wire sel_n, w1, w2;
    not (sel_n, sel);
    and (w1, in0, sel_n);
    and (w2, in1, sel);
    or  (out, w1, w2);
endmodule

// 8-bit 2-to-1 Multiplexer
module mux2to1_8bit (
    input  [7:0] in0,
    input  [7:0] in1,
    input  sel,
    output [7:0] out
);
    mux2to1 m0 (in0[0], in1[0], sel, out[0]);
    mux2to1 m1 (in0[1], in1[1], sel, out[1]);
    mux2to1 m2 (in0[2], in1[2], sel, out[2]);
    mux2to1 m3 (in0[3], in1[3], sel, out[3]);
    mux2to1 m4 (in0[4], in1[4], sel, out[4]);
    mux2to1 m5 (in0[5], in1[5], sel, out[5]);
    mux2to1 m6 (in0[6], in1[6], sel, out[6]);
    mux2to1 m7 (in0[7], in1[7], sel, out[7]);
endmodule

// Half Adder
module half_adder (
    input  a, b,
    output sum, cout
);
    xor (sum, a, b);
    and (cout, a, b);
endmodule

// Full Adder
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

// 9-bit Adder/Subtractor (used for the main division stages)
// ctrl = 0 -> Add, ctrl = 1 -> Subtract
module add_sub_9bit (
    input  [8:0] A,
    input  [8:0] B,
    input  ctrl,
    output [8:0] S
);
    wire [8:0] B_xor;
    wire [9:0] C;
    
    // Wire the control signal to the initial carry-in
    buf (C[0], ctrl);

    // XOR the B inputs to invert them if we are subtracting
    xor x0 (B_xor[0], B[0], ctrl);
    xor x1 (B_xor[1], B[1], ctrl);
    xor x2 (B_xor[2], B[2], ctrl);
    xor x3 (B_xor[3], B[3], ctrl);
    xor x4 (B_xor[4], B[4], ctrl);
    xor x5 (B_xor[5], B[5], ctrl);
    xor x6 (B_xor[6], B[6], ctrl);
    xor x7 (B_xor[7], B[7], ctrl);
    xor x8 (B_xor[8], B[8], ctrl);

    // Ripple Carry Chain
    full_adder fa0 (A[0], B_xor[0], C[0], S[0], C[1]);
    full_adder fa1 (A[1], B_xor[1], C[1], S[1], C[2]);
    full_adder fa2 (A[2], B_xor[2], C[2], S[2], C[3]);
    full_adder fa3 (A[3], B_xor[3], C[3], S[3], C[4]);
    full_adder fa4 (A[4], B_xor[4], C[4], S[4], C[5]);
    full_adder fa5 (A[5], B_xor[5], C[5], S[5], C[6]);
    full_adder fa6 (A[6], B_xor[6], C[6], S[6], C[7]);
    full_adder fa7 (A[7], B_xor[7], C[7], S[7], C[8]);
    full_adder fa8 (A[8], B_xor[8], C[8], S[8], C[9]);
endmodule

// 8-bit Adder (used only for the final remainder correction)
module adder_8bit (
    input  [7:0] A,
    input  [7:0] B,
    output [7:0] S
);
    wire c1, c2, c3, c4, c5, c6, c7, c8;
    half_adder ha0 (A[0], B[0], S[0], c1);
    full_adder fa1 (A[1], B[1], c1, S[1], c2);
    full_adder fa2 (A[2], B[2], c2, S[2], c3);
    full_adder fa3 (A[3], B[3], c3, S[3], c4);
    full_adder fa4 (A[4], B[4], c4, S[4], c5);
    full_adder fa5 (A[5], B[5], c5, S[5], c6);
    full_adder fa6 (A[6], B[6], c6, S[6], c7);
    full_adder fa7 (A[7], B[7], c7, S[7], c8);
endmodule

// ==============================================================================
// 2. Single Division Stage
// ==============================================================================
module div_stage (
    input  [8:0] A_in,
    input  [7:0] Q_in,
    input  [7:0] M,
    output [8:0] A_out,
    output [7:0] Q_out
);
    wire ctrl;
    wire q_bit;
    
    // In non-restoring division, we subtract if A is positive (MSB=0), add if negative (MSB=1)
    not (ctrl, A_in[8]); 

    // Instantiate 9-bit Add/Sub. We shift {A_in, Q_in} left by 1 bit directly in the port mapping.
    add_sub_9bit addsub (
        .A({A_in[7:0], Q_in[7]}),
        .B({1'b0, M}),
        .ctrl(ctrl),
        .S(A_out)
    );

    // The new quotient bit is the inverted sign of the new A
    not (q_bit, A_out[8]);

    // Shift Q left and append the new quotient bit at the LSB
    buf (Q_out[0], q_bit);
    buf (Q_out[1], Q_in[0]);
    buf (Q_out[2], Q_in[1]);
    buf (Q_out[3], Q_in[2]);
    buf (Q_out[4], Q_in[3]);
    buf (Q_out[5], Q_in[4]);
    buf (Q_out[6], Q_in[5]);
    buf (Q_out[7], Q_in[6]);
endmodule

// ==============================================================================
// 3. Top Level: 8-bit Unpipelined Non-Restoring Divider
// ==============================================================================
module non_restoring_divider_8bit (
    input  [7:0] Dividend,
    input  [7:0] Divisor,
    output [7:0] Quotient,
    output [7:0] Remainder
);
    // Wires to connect the 8 cascaded stages
    wire [8:0] A1, A2, A3, A4, A5, A6, A7, A8;
    wire [7:0] Q1, Q2, Q3, Q4, Q5, Q6, Q7, Q8;
    wire [7:0] Rem_corrected;

    // Stage 1 (Initial A is 0)
    div_stage stg1 (.A_in(9'b0), .Q_in(Dividend), .M(Divisor), .A_out(A1), .Q_out(Q1));
    
    // Stages 2 through 8
    div_stage stg2 (.A_in(A1), .Q_in(Q1), .M(Divisor), .A_out(A2), .Q_out(Q2));
    div_stage stg3 (.A_in(A2), .Q_in(Q2), .M(Divisor), .A_out(A3), .Q_out(Q3));
    div_stage stg4 (.A_in(A3), .Q_in(Q3), .M(Divisor), .A_out(A4), .Q_out(Q4));
    div_stage stg5 (.A_in(A4), .Q_in(Q4), .M(Divisor), .A_out(A5), .Q_out(Q5));
    div_stage stg6 (.A_in(A5), .Q_in(Q5), .M(Divisor), .A_out(A6), .Q_out(Q6));
    div_stage stg7 (.A_in(A6), .Q_in(Q6), .M(Divisor), .A_out(A7), .Q_out(Q7));
    div_stage stg8 (.A_in(A7), .Q_in(Q7), .M(Divisor), .A_out(A8), .Q_out(Q8));

    // Final Remainder Correction: If A8 is negative (A8[8] == 1), add Divisor back to it
    adder_8bit corr_add (.A(A8[7:0]), .B(Divisor), .S(Rem_corrected));

    mux2to1_8bit corr_mux (
        .in0(A8[7:0]), 
        .in1(Rem_corrected), 
        .sel(A8[8]), 
        .out(Remainder)
    );

    // Final Quotient is the output of the 8th stage
    buf (Quotient[0], Q8[0]);
    buf (Quotient[1], Q8[1]);
    buf (Quotient[2], Q8[2]);
    buf (Quotient[3], Q8[3]);
    buf (Quotient[4], Q8[4]);
    buf (Quotient[5], Q8[5]);
    buf (Quotient[6], Q8[6]);
    buf (Quotient[7], Q8[7]);

endmodule