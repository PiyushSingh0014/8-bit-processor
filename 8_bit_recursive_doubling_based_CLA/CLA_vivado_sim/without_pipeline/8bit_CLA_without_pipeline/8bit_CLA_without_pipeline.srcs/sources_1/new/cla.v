// -----------------------------------------------------------
// 1. Structural 4:1 MUX (The Universal Building Block)
// -----------------------------------------------------------
module mux4to1 (
    input i0, i1, i2, i3, // Data inputs
    input s1, s0,         // Select lines (s1 is MSB)
    output y
);
    wire s1_n, s0_n;
    wire w0, w1, w2, w3;

    // Inverters for select lines
    not n1 (s1_n, s1);
    not n0 (s0_n, s0);

    // AND gates for each minterm
    and a0 (w0, i0, s1_n, s0_n);
    and a1 (w1, i1, s1_n, s0);
    and a2 (w2, i2, s1,   s0_n);
    and a3 (w3, i3, s1,   s0);

    // Final OR gate
    or o1 (y, w0, w1, w2, w3);
endmodule

// -----------------------------------------------------------
// MUX-Based Sub-Modules
// -----------------------------------------------------------

// 2. Bitwise Propagate and Generate Cell
module pg_cell (
    input a, b,
    output p, g
);
    // P = A XOR B. S1=a, S0=b
    mux4to1 mux_p (1'b0, 1'b1, 1'b1, 1'b0, a, b, p);
    
    // G = A AND B. S1=a, S0=b
    mux4to1 mux_g (1'b0, 1'b0, 1'b0, 1'b1, a, b, g);
endmodule

// 3. Black Cell (Recursive Doubling Combiner)
module black_cell (
    input pik, gik, // Upper bits
    input pkj, gkj, // Lower bits
    output pout, gout
);
    // Pout = pik AND pkj. S1=pik, S0=pkj
    mux4to1 mux_p (1'b0, 1'b0, 1'b0, 1'b1, pik, pkj, pout);

    // Gout = gik OR (pik AND gkj). S1=pik, S0=gik
    // If pik=0, gik=0 -> 0  (i0)
    // If pik=0, gik=1 -> 1  (i1)
    // If pik=1, gik=0 -> gkj (i2)
    // If pik=1, gik=1 -> 1  (i3)
    mux4to1 mux_g (1'b0, 1'b1, gkj, 1'b1, pik, gik, gout);
endmodule

// 4. Carry Resolve Cell
module carry_resolve (
    input p, g, cin,
    output cout
);
    // Cout = g OR (p AND cin). S1=p, S0=g
    // Same logic mapping as the Gout in the black cell
    mux4to1 mux_c (1'b0, 1'b1, cin, 1'b1, p, g, cout);
endmodule

// 5. Sum Cell
module sum_cell (
    input p, cin,
    output sum
);
    // Sum = p XOR cin. S1=p, S0=cin
    mux4to1 mux_s (1'b0, 1'b1, 1'b1, 1'b0, p, cin, sum);
endmodule

// -----------------------------------------------------------
// Top Level: 8-Bit Recursive Doubling CLA (Kogge-Stone)
// (This remains structurally identical, only the sub-modules changed)
// -----------------------------------------------------------
module recursive_doubling_cla_8bit_mux (
    input  [7:0] A,
    input  [7:0] B,
    input        Cin,
    output [7:0] Sum,
    output       Cout
);

    wire [7:0] p0, g0; 
    wire [7:0] p1, g1; 
    wire [7:0] p2, g2; 
    wire [7:0] p3, g3; 
    wire [7:0] c;      

    // LEVEL 0: Bitwise P and G
    pg_cell pg0 (A[0], B[0], p0[0], g0[0]);
    pg_cell pg1 (A[1], B[1], p0[1], g0[1]);
    pg_cell pg2 (A[2], B[2], p0[2], g0[2]);
    pg_cell pg3 (A[3], B[3], p0[3], g0[3]);
    pg_cell pg4 (A[4], B[4], p0[4], g0[4]);
    pg_cell pg5 (A[5], B[5], p0[5], g0[5]);
    pg_cell pg6 (A[6], B[6], p0[6], g0[6]);
    pg_cell pg7 (A[7], B[7], p0[7], g0[7]);

    // LEVEL 1: Distance 1 
    buf b_p1_0 (p1[0], p0[0]); buf b_g1_0 (g1[0], g0[0]);
    black_cell bc1_1 (p0[1], g0[1], p0[0], g0[0], p1[1], g1[1]);
    black_cell bc1_2 (p0[2], g0[2], p0[1], g0[1], p1[2], g1[2]);
    black_cell bc1_3 (p0[3], g0[3], p0[2], g0[2], p1[3], g1[3]);
    black_cell bc1_4 (p0[4], g0[4], p0[3], g0[3], p1[4], g1[4]);
    black_cell bc1_5 (p0[5], g0[5], p0[4], g0[4], p1[5], g1[5]);
    black_cell bc1_6 (p0[6], g0[6], p0[5], g0[5], p1[6], g1[6]);
    black_cell bc1_7 (p0[7], g0[7], p0[6], g0[6], p1[7], g1[7]);

    // LEVEL 2: Distance 2
    buf b_p2_0 (p2[0], p1[0]); buf b_g2_0 (g2[0], g1[0]);
    buf b_p2_1 (p2[1], p1[1]); buf b_g2_1 (g2[1], g1[1]);
    black_cell bc2_2 (p1[2], g1[2], p1[0], g1[0], p2[2], g2[2]);
    black_cell bc2_3 (p1[3], g1[3], p1[1], g1[1], p2[3], g2[3]);
    black_cell bc2_4 (p1[4], g1[4], p1[2], g1[2], p2[4], g2[4]);
    black_cell bc2_5 (p1[5], g1[5], p1[3], g1[3], p2[5], g2[5]);
    black_cell bc2_6 (p1[6], g1[6], p1[4], g1[4], p2[6], g2[6]);
    black_cell bc2_7 (p1[7], g1[7], p1[5], g1[5], p2[7], g2[7]);

    // LEVEL 3: Distance 4
    buf b_p3_0 (p3[0], p2[0]); buf b_g3_0 (g3[0], g2[0]);
    buf b_p3_1 (p3[1], p2[1]); buf b_g3_1 (g3[1], g2[1]);
    buf b_p3_2 (p3[2], p2[2]); buf b_g3_2 (g3[2], g2[2]);
    buf b_p3_3 (p3[3], p2[3]); buf b_g3_3 (g3[3], g2[3]);
    black_cell bc3_4 (p2[4], g2[4], p2[0], g2[0], p3[4], g3[4]);
    black_cell bc3_5 (p2[5], g2[5], p2[1], g2[1], p3[5], g3[5]);
    black_cell bc3_6 (p2[6], g2[6], p2[2], g2[2], p3[6], g3[6]);
    black_cell bc3_7 (p2[7], g2[7], p2[3], g2[3], p3[7], g3[7]);

    // CARRY RESOLUTION
    carry_resolve cr0 (p3[0], g3[0], Cin, c[0]);
    carry_resolve cr1 (p3[1], g3[1], Cin, c[1]);
    carry_resolve cr2 (p3[2], g3[2], Cin, c[2]);
    carry_resolve cr3 (p3[3], g3[3], Cin, c[3]);
    carry_resolve cr4 (p3[4], g3[4], Cin, c[4]);
    carry_resolve cr5 (p3[5], g3[5], Cin, c[5]);
    carry_resolve cr6 (p3[6], g3[6], Cin, c[6]);
    carry_resolve cr7 (p3[7], g3[7], Cin, c[7]);

    buf b_cout (Cout, c[7]);

    // SUM CALCULATION
    sum_cell sc0 (p0[0], Cin,  Sum[0]);
    sum_cell sc1 (p0[1], c[0], Sum[1]);
    sum_cell sc2 (p0[2], c[1], Sum[2]);
    sum_cell sc3 (p0[3], c[2], Sum[3]);
    sum_cell sc4 (p0[4], c[3], Sum[4]);
    sum_cell sc5 (p0[5], c[4], Sum[5]);
    sum_cell sc6 (p0[6], c[5], Sum[6]);
    sum_cell sc7 (p0[7], c[6], Sum[7]);

endmodule