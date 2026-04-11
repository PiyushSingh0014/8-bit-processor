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

// bitwise p and g
module pg_cell (input a, b, output p, g);
    xor (p, a, b);
    and (g, a, b);
endmodule

// black cell for prefix tree
module black_cell (
    input p_up, g_up, 
    input p_dn, g_dn, 
    output p_out, g_out
);
    wire w1;
    and (p_out, p_up, p_dn);
    and (w1, p_up, g_dn);
    or  (g_out, g_up, w1);
endmodule

// initial carry integration
module carry_resolve (input p, g, cin, output cout);
    wire w1;
    and (w1, p, cin);
    or  (cout, g, w1);
endmodule


// top level 8-bit pipelined CLA
module cla_8bit_pipelined (
    input clk,
    input [7:0] A,
    input [7:0] B,
    input Cin,
    output [7:0] Sum,
    output Cout
);

    // internal wires
    wire [7:0] p0, g0;
    wire [7:0] p0_r, g0_r; // stage 1 pipeline regs
    wire cin_r1;

    wire [7:0] p1, g1;
    wire [7:0] p2, g2;
    wire [7:0] p2_r, g2_r; // stage 2 pipeline regs
    wire [7:0] p0_rr;      // delayed p0 for final sum
    wire cin_r2;

    wire [7:0] p3, g3;
    wire [7:0] c;
    wire [7:0] sum_comb;
    wire cout_comb;

    // ==========================================
    // LOGIC BLOCK 1: Bitwise P/G
    // ==========================================
    pg_cell pg0 (A[0], B[0], p0[0], g0[0]);
    pg_cell pg1 (A[1], B[1], p0[1], g0[1]);
    pg_cell pg2 (A[2], B[2], p0[2], g0[2]);
    pg_cell pg3 (A[3], B[3], p0[3], g0[3]);
    pg_cell pg4 (A[4], B[4], p0[4], g0[4]);
    pg_cell pg5 (A[5], B[5], p0[5], g0[5]);
    pg_cell pg6 (A[6], B[6], p0[6], g0[6]);
    pg_cell pg7 (A[7], B[7], p0[7], g0[7]);

    // --- PIPELINE STAGE 1 REGS ---
    dff d_p0_0 (clk, p0[0], p0_r[0]); dff d_g0_0 (clk, g0[0], g0_r[0]);
    dff d_p0_1 (clk, p0[1], p0_r[1]); dff d_g0_1 (clk, g0[1], g0_r[1]);
    dff d_p0_2 (clk, p0[2], p0_r[2]); dff d_g0_2 (clk, g0[2], g0_r[2]);
    dff d_p0_3 (clk, p0[3], p0_r[3]); dff d_g0_3 (clk, g0[3], g0_r[3]);
    dff d_p0_4 (clk, p0[4], p0_r[4]); dff d_g0_4 (clk, g0[4], g0_r[4]);
    dff d_p0_5 (clk, p0[5], p0_r[5]); dff d_g0_5 (clk, g0[5], g0_r[5]);
    dff d_p0_6 (clk, p0[6], p0_r[6]); dff d_g0_6 (clk, g0[6], g0_r[6]);
    dff d_p0_7 (clk, p0[7], p0_r[7]); dff d_g0_7 (clk, g0[7], g0_r[7]);
    dff d_cin1 (clk, Cin, cin_r1);


    // ==========================================
    // LOGIC BLOCK 2: Tree Levels 1 & 2
    // ==========================================
    // Level 1: Distance 1
    buf (p1[0], p0_r[0]); buf (g1[0], g0_r[0]);
    black_cell bc1_1 (p0_r[1], g0_r[1], p0_r[0], g0_r[0], p1[1], g1[1]);
    black_cell bc1_2 (p0_r[2], g0_r[2], p0_r[1], g0_r[1], p1[2], g1[2]);
    black_cell bc1_3 (p0_r[3], g0_r[3], p0_r[2], g0_r[2], p1[3], g1[3]);
    black_cell bc1_4 (p0_r[4], g0_r[4], p0_r[3], g0_r[3], p1[4], g1[4]);
    black_cell bc1_5 (p0_r[5], g0_r[5], p0_r[4], g0_r[4], p1[5], g1[5]);
    black_cell bc1_6 (p0_r[6], g0_r[6], p0_r[5], g0_r[5], p1[6], g1[6]);
    black_cell bc1_7 (p0_r[7], g0_r[7], p0_r[6], g0_r[6], p1[7], g1[7]);

    // Level 2: Distance 2
    buf (p2[0], p1[0]); buf (g2[0], g1[0]);
    buf (p2[1], p1[1]); buf (g2[1], g1[1]);
    black_cell bc2_2 (p1[2], g1[2], p1[0], g1[0], p2[2], g2[2]);
    black_cell bc2_3 (p1[3], g1[3], p1[1], g1[1], p2[3], g2[3]);
    black_cell bc2_4 (p1[4], g1[4], p1[2], g1[2], p2[4], g2[4]);
    black_cell bc2_5 (p1[5], g1[5], p1[3], g1[3], p2[5], g2[5]);
    black_cell bc2_6 (p1[6], g1[6], p1[4], g1[4], p2[6], g2[6]);
    black_cell bc2_7 (p1[7], g1[7], p1[5], g1[5], p2[7], g2[7]);

    // --- PIPELINE STAGE 2 REGS ---
    dff d_p2_0 (clk, p2[0], p2_r[0]); dff d_g2_0 (clk, g2[0], g2_r[0]);
    dff d_p2_1 (clk, p2[1], p2_r[1]); dff d_g2_1 (clk, g2[1], g2_r[1]);
    dff d_p2_2 (clk, p2[2], p2_r[2]); dff d_g2_2 (clk, g2[2], g2_r[2]);
    dff d_p2_3 (clk, p2[3], p2_r[3]); dff d_g2_3 (clk, g2[3], g2_r[3]);
    dff d_p2_4 (clk, p2[4], p2_r[4]); dff d_g2_4 (clk, g2[4], g2_r[4]);
    dff d_p2_5 (clk, p2[5], p2_r[5]); dff d_g2_5 (clk, g2[5], g2_r[5]);
    dff d_p2_6 (clk, p2[6], p2_r[6]); dff d_g2_6 (clk, g2[6], g2_r[6]);
    dff d_p2_7 (clk, p2[7], p2_r[7]); dff d_g2_7 (clk, g2[7], g2_r[7]);
    
    // pass cin and original p0 along to the next stage
    dff d_cin2 (clk, cin_r1, cin_r2);
    dff d_p0_r0 (clk, p0_r[0], p0_rr[0]);
    dff d_p0_r1 (clk, p0_r[1], p0_rr[1]);
    dff d_p0_r2 (clk, p0_r[2], p0_rr[2]);
    dff d_p0_r3 (clk, p0_r[3], p0_rr[3]);
    dff d_p0_r4 (clk, p0_r[4], p0_rr[4]);
    dff d_p0_r5 (clk, p0_r[5], p0_rr[5]);
    dff d_p0_r6 (clk, p0_r[6], p0_rr[6]);
    dff d_p0_r7 (clk, p0_r[7], p0_rr[7]);


    // ==========================================
    // LOGIC BLOCK 3: Tree Level 3 & Sum
    // ==========================================
    // Level 3: Distance 4
    buf (p3[0], p2_r[0]); buf (g3[0], g2_r[0]);
    buf (p3[1], p2_r[1]); buf (g3[1], g2_r[1]);
    buf (p3[2], p2_r[2]); buf (g3[2], g2_r[2]);
    buf (p3[3], p2_r[3]); buf (g3[3], g2_r[3]);
    black_cell bc3_4 (p2_r[4], g2_r[4], p2_r[0], g2_r[0], p3[4], g3[4]);
    black_cell bc3_5 (p2_r[5], g2_r[5], p2_r[1], g2_r[1], p3[5], g3[5]);
    black_cell bc3_6 (p2_r[6], g2_r[6], p2_r[2], g2_r[2], p3[6], g3[6]);
    black_cell bc3_7 (p2_r[7], g2_r[7], p2_r[3], g2_r[3], p3[7], g3[7]);

    // Carry Resolve
    carry_resolve cr0 (p3[0], g3[0], cin_r2, c[0]);
    carry_resolve cr1 (p3[1], g3[1], cin_r2, c[1]);
    carry_resolve cr2 (p3[2], g3[2], cin_r2, c[2]);
    carry_resolve cr3 (p3[3], g3[3], cin_r2, c[3]);
    carry_resolve cr4 (p3[4], g3[4], cin_r2, c[4]);
    carry_resolve cr5 (p3[5], g3[5], cin_r2, c[5]);
    carry_resolve cr6 (p3[6], g3[6], cin_r2, c[6]);
    carry_resolve cr7 (p3[7], g3[7], cin_r2, c[7]);

    // Sum calculation (using the double-delayed p0_rr to stay synced)
    xor (sum_comb[0], p0_rr[0], cin_r2);
    xor (sum_comb[1], p0_rr[1], c[0]);
    xor (sum_comb[2], p0_rr[2], c[1]);
    xor (sum_comb[3], p0_rr[3], c[2]);
    xor (sum_comb[4], p0_rr[4], c[3]);
    xor (sum_comb[5], p0_rr[5], c[4]);
    xor (sum_comb[6], p0_rr[6], c[5]);
    xor (sum_comb[7], p0_rr[7], c[6]);
    
    buf (cout_comb, c[7]);

    // --- PIPELINE STAGE 3 REGS (Outputs) ---
    dff d_sum0 (clk, sum_comb[0], Sum[0]);
    dff d_sum1 (clk, sum_comb[1], Sum[1]);
    dff d_sum2 (clk, sum_comb[2], Sum[2]);
    dff d_sum3 (clk, sum_comb[3], Sum[3]);
    dff d_sum4 (clk, sum_comb[4], Sum[4]);
    dff d_sum5 (clk, sum_comb[5], Sum[5]);
    dff d_sum6 (clk, sum_comb[6], Sum[6]);
    dff d_sum7 (clk, sum_comb[7], Sum[7]);
    dff d_cout (clk, cout_comb,   Cout);

endmodule