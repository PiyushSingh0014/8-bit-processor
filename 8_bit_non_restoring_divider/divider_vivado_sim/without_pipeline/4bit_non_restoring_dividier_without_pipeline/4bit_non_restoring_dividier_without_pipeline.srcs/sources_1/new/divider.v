`timescale 1ns / 1ps

// ==============================================================================
// Structural Primitives
// ==============================================================================

// 1-bit 2-to-1 Multiplexer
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

// 5-bit 2-to-1 Multiplexer (Used for remainder correction)
module mux2to1_5bit (
    input  [4:0] in0, in1,
    input  sel,
    output [4:0] out
);
    mux2to1 m0 (in0[0], in1[0], sel, out[0]);
    mux2to1 m1 (in0[1], in1[1], sel, out[1]);
    mux2to1 m2 (in0[2], in1[2], sel, out[2]);
    mux2to1 m3 (in0[3], in1[3], sel, out[3]);
    mux2to1 m4 (in0[4], in1[4], sel, out[4]);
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

// 5-bit Adder/Subtractor (ctrl = 0 means Add, ctrl = 1 means Subtract)
module add_sub_5bit (
    input  [4:0] A, B,
    input  ctrl,
    output [4:0] S
);
    wire [4:0] B_xor;
    wire [5:0] C;
    
    // Wire control signal to the initial carry-in
    buf (C[0], ctrl);

    // XOR the B inputs to invert them if subtracting
    xor x0 (B_xor[0], B[0], ctrl);
    xor x1 (B_xor[1], B[1], ctrl);
    xor x2 (B_xor[2], B[2], ctrl);
    xor x3 (B_xor[3], B[3], ctrl);
    xor x4 (B_xor[4], B[4], ctrl);

    // Ripple Carry Chain
    full_adder fa0 (A[0], B_xor[0], C[0], S[0], C[1]);
    full_adder fa1 (A[1], B_xor[1], C[1], S[1], C[2]);
    full_adder fa2 (A[2], B_xor[2], C[2], S[2], C[3]);
    full_adder fa3 (A[3], B_xor[3], C[3], S[3], C[4]);
    full_adder fa4 (A[4], B_xor[4], C[4], S[4], C[5]);
endmodule

// 5-bit Adder (Used strictly for final remainder correction)
module adder_5bit (
    input  [4:0] A, B,
    output [4:0] S
);
    wire c1, c2, c3, c4, c5;
    half_adder ha0 (A[0], B[0], S[0], c1);
    full_adder fa1 (A[1], B[1], c1, S[1], c2);
    full_adder fa2 (A[2], B[2], c2, S[2], c3);
    full_adder fa3 (A[3], B[3], c3, S[3], c4);
    full_adder fa4 (A[4], B[4], c4, S[4], c5);
endmodule

// ==============================================================================
// Combinational Division Stage
// ==============================================================================
module div_stage (
    input  [4:0] A_in,
    input  [3:0] Q_in,
    input  [3:0] M,
    output [4:0] A_out,
    output [3:0] Q_out
);
    wire ctrl, q_bit;
    
    // In standard non-restoring: If previous A is positive (0), we Subtract (ctrl=1).
    // If previous A is negative (1), we Add (ctrl=0).
    not (ctrl, A_in[4]); 

    // We pass the left-shifted {A, Q} directly into the adder, and sign-extend M.
    add_sub_5bit addsub (
        .A({A_in[3], A_in[2], A_in[1], A_in[0], Q_in[3]}),
        .B({1'b0, M[3], M[2], M[1], M[0]}),
        .ctrl(ctrl),
        .S(A_out)
    );

    // The new quotient bit is the inverted sign of the new A
    not (q_bit, A_out[4]);

    // Shift Q left and append the new quotient bit at the LSB
    buf (Q_out[0], q_bit);
    buf (Q_out[1], Q_in[0]);
    buf (Q_out[2], Q_in[1]);
    buf (Q_out[3], Q_in[2]);
endmodule

// ==============================================================================
// Top Level: 4-bit Unpipelined Non-Restoring Divider
// ==============================================================================
module non_restoring_divider_4bit (
    input  [3:0] Dividend,
    input  [3:0] Divisor,
    output [3:0] Quotient,
    output [3:0] Remainder
);
    // Wires to connect the 4 cascaded stages
    wire [4:0] A1, A2, A3, A4;
    wire [3:0] Q1, Q2, Q3, Q4;
    
    // Stage 1 (Initial A is exactly zero)
    div_stage stg1 (.A_in(5'b00000), .Q_in(Dividend), .M(Divisor), .A_out(A1), .Q_out(Q1));
    div_stage stg2 (.A_in(A1),       .Q_in(Q1),       .M(Divisor), .A_out(A2), .Q_out(Q2));
    div_stage stg3 (.A_in(A2),       .Q_in(Q2),       .M(Divisor), .A_out(A3), .Q_out(Q3));
    div_stage stg4 (.A_in(A3),       .Q_in(Q3),       .M(Divisor), .A_out(A4), .Q_out(Q4));

    // Final Remainder Correction: If A4 is negative (A4[4] == 1), add Divisor back to it
    wire [4:0] Rem_corrected;
    wire [4:0] Rem_final;

    adder_5bit corr_add (
        .A(A4), 
        .B({1'b0, Divisor[3], Divisor[2], Divisor[1], Divisor[0]}), 
        .S(Rem_corrected)
    );

    mux2to1_5bit corr_mux (
        .in0(A4), 
        .in1(Rem_corrected), 
        .sel(A4[4]), 
        .out(Rem_final)
    );

    // Output mapping
    buf (Remainder[0], Rem_final[0]);
    buf (Remainder[1], Rem_final[1]);
    buf (Remainder[2], Rem_final[2]);
    buf (Remainder[3], Rem_final[3]);

    buf (Quotient[0], Q4[0]);
    buf (Quotient[1], Q4[1]);
    buf (Quotient[2], Q4[2]);
    buf (Quotient[3], Q4[3]);

endmodule