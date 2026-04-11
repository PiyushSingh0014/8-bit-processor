// basic building blocks for the CLA
module pg_cell (input a, b, output p, g);
    xor (p, a, b);
    and (g, a, b);
endmodule

// combines two prop/gen pairs
module black_cell (
    input p_upper, g_upper, 
    input p_lower, g_lower, 
    output p_out, g_out
);
    wire w1;
    and (p_out, p_upper, p_lower);
    and (w1, p_upper, g_lower);
    or  (g_out, g_upper, w1);
endmodule

// merges the initial carry-in
module carry_resolve (input p, g, cin, output cout);
    wire w1;
    and (w1, p, cin);
    or  (cout, g, w1);
endmodule

// top level 4-bit recursive doubling cla
module cla_4bit_rd (
    input [3:0] A,
    input [3:0] B,
    input Cin,
    output [3:0] Sum,
    output Cout
);

    // internal wires for the prefix tree
    wire [3:0] p0, g0; // stage 0
    wire [3:0] p1, g1; // stage 1
    wire [3:0] p2, g2; // stage 2
    wire [3:0] c;      // resolved carries

    // --- stage 0: bitwise p and g ---
    pg_cell pg0 (A[0], B[0], p0[0], g0[0]);
    pg_cell pg1 (A[1], B[1], p0[1], g0[1]);
    pg_cell pg2 (A[2], B[2], p0[2], g0[2]);
    pg_cell pg3 (A[3], B[3], p0[3], g0[3]);

    // --- stage 1: distance 1 ---
    // bit 0 just passes through
    buf (p1[0], p0[0]); 
    buf (g1[0], g0[0]);
    
    // bits 1 to 3 look back by 1
    black_cell bc1_1 (p0[1], g0[1], p0[0], g0[0], p1[1], g1[1]);
    black_cell bc1_2 (p0[2], g0[2], p0[1], g0[1], p1[2], g1[2]);
    black_cell bc1_3 (p0[3], g0[3], p0[2], g0[2], p1[3], g1[3]);

    // --- stage 2: distance 2 ---
    // bits 0 and 1 pass through
    buf (p2[0], p1[0]); buf (g2[0], g1[0]);
    buf (p2[1], p1[1]); buf (g2[1], g1[1]);
    
    // bits 2 and 3 look back by 2
    black_cell bc2_2 (p1[2], g1[2], p1[0], g1[0], p2[2], g2[2]);
    black_cell bc2_3 (p1[3], g1[3], p1[1], g1[1], p2[3], g2[3]);

    // --- carry resolution (add Cin) ---
    carry_resolve cr0 (p2[0], g2[0], Cin, c[0]);
    carry_resolve cr1 (p2[1], g2[1], Cin, c[1]);
    carry_resolve cr2 (p2[2], g2[2], Cin, c[2]);
    carry_resolve cr3 (p2[3], g2[3], Cin, c[3]);

    // final carry out
    buf (Cout, c[3]);

    // --- final sum generation ---
    // sum is just bitwise P XOR the carry from the previous bit
    xor (Sum[0], p0[0], Cin);
    xor (Sum[1], p0[1], c[0]);
    xor (Sum[2], p0[2], c[1]);
    xor (Sum[3], p0[3], c[2]);

endmodule