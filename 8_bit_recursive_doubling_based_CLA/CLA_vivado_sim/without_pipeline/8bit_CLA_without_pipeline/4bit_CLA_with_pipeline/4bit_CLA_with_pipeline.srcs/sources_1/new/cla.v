`timescale 1ns / 1ps

// simple D-flip-flop for the pipeline registers
module dff (
    input clk,
    input d,
    output reg q
);
    always @(posedge clk) begin
        q <= d;
    end
endmodule

// bitwise propagate and generate logic
module pg_cell (input a, b, output p, g);
    xor (p, a, b);
    and (g, a, b);
endmodule

// block propagate and generate combiner (dot operator)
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

// merges the initial Cin to get the final carry bit
module carry_resolve (input p, g, cin, output cout);
    wire w1;
    and (w1, p, cin);
    or  (cout, g, w1);
endmodule


// top level 4-bit pipelined CLA
module cla_4bit_pipelined (
    input clk,
    input [3:0] A,
    input [3:0] B,
    input Cin,
    output [3:0] Sum,
    output Cout
);

    // stage 1 wires
    wire [3:0] p0, g0;
    wire [3:0] p0_r, g0_r; 
    wire cin_r1;

    // stage 2 wires
    wire [3:0] p1, g1; 
    wire [3:0] p2, g2; 
    wire [3:0] p2_r, g2_r; 
    wire [3:0] p0_rr;      // we have to delay p0 to match the tree delay
    wire cin_r2;

    // stage 3 wires
    wire [3:0] c;
    wire [3:0] sum_comb;
    wire cout_comb;


    // ==========================================
    // STAGE 1: Bitwise P and G
    // ==========================================
    pg_cell pg0 (A[0], B[0], p0[0], g0[0]);
    pg_cell pg1 (A[1], B[1], p0[1], g0[1]);
    pg_cell pg2 (A[2], B[2], p0[2], g0[2]);
    pg_cell pg3 (A[3], B[3], p0[3], g0[3]);

    // pipeline stage 1 registers
    dff d_p0_0 (clk, p0[0], p0_r[0]); dff d_g0_0 (clk, g0[0], g0_r[0]);
    dff d_p0_1 (clk, p0[1], p0_r[1]); dff d_g0_1 (clk, g0[1], g0_r[1]);
    dff d_p0_2 (clk, p0[2], p0_r[2]); dff d_g0_2 (clk, g0[2], g0_r[2]);
    dff d_p0_3 (clk, p0[3], p0_r[3]); dff d_g0_3 (clk, g0[3], g0_r[3]);
    dff d_cin1 (clk, Cin, cin_r1);


    // ==========================================
    // STAGE 2: Prefix Tree (Recursive Doubling)
    // ==========================================
    // distance 1
    buf (p1[0], p0_r[0]); 
    buf (g1[0], g0_r[0]);
    black_cell bc1_1 (p0_r[1], g0_r[1], p0_r[0], g0_r[0], p1[1], g1[1]);
    black_cell bc1_2 (p0_r[2], g0_r[2], p0_r[1], g0_r[1], p1[2], g1[2]);
    black_cell bc1_3 (p0_r[3], g0_r[3], p0_r[2], g0_r[2], p1[3], g1[3]);

    // distance 2
    buf (p2[0], p1[0]); 
    buf (g2[0], g1[0]);
    buf (p2[1], p1[1]); 
    buf (g2[1], g1[1]);
    black_cell bc2_2 (p1[2], g1[2], p1[0], g1[0], p2[2], g2[2]);
    black_cell bc2_3 (p1[3], g1[3], p1[1], g1[1], p2[3], g2[3]);

    // pipeline stage 2 registers
    dff d_p2_0 (clk, p2[0], p2_r[0]); dff d_g2_0 (clk, g2[0], g2_r[0]);
    dff d_p2_1 (clk, p2[1], p2_r[1]); dff d_g2_1 (clk, g2[1], g2_r[1]);
    dff d_p2_2 (clk, p2[2], p2_r[2]); dff d_g2_2 (clk, g2[2], g2_r[2]);
    dff d_p2_3 (clk, p2[3], p2_r[3]); dff d_g2_3 (clk, g2[3], g2_r[3]);
    
    // pass the original P0 and Cin forward so they arrive at the same time as the tree
    dff d_cin2 (clk, cin_r1, cin_r2);
    dff d_p0_r0 (clk, p0_r[0], p0_rr[0]);
    dff d_p0_r1 (clk, p0_r[1], p0_rr[1]);
    dff d_p0_r2 (clk, p0_r[2], p0_rr[2]);
    dff d_p0_r3 (clk, p0_r[3], p0_rr[3]);


    // ==========================================
    // STAGE 3: Carry Resolve and Sum
    // ==========================================
    carry_resolve cr0 (p2_r[0], g2_r[0], cin_r2, c[0]);
    carry_resolve cr1 (p2_r[1], g2_r[1], cin_r2, c[1]);
    carry_resolve cr2 (p2_r[2], g2_r[2], cin_r2, c[2]);
    carry_resolve cr3 (p2_r[3], g2_r[3], cin_r2, c[3]);

    // calculate sum combinationally
    xor (sum_comb[0], p0_rr[0], cin_r2);
    xor (sum_comb[1], p0_rr[1], c[0]);
    xor (sum_comb[2], p0_rr[2], c[1]);
    xor (sum_comb[3], p0_rr[3], c[2]);
    buf (cout_comb, c[3]);

    // final output registers
    dff d_sum0 (clk, sum_comb[0], Sum[0]);
    dff d_sum1 (clk, sum_comb[1], Sum[1]);
    dff d_sum2 (clk, sum_comb[2], Sum[2]);
    dff d_sum3 (clk, sum_comb[3], Sum[3]);
    dff d_cout (clk, cout_comb,   Cout);

endmodule