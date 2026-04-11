`timescale 1ns / 1ps

// ==============================================================================
// Structural Building Blocks
// ==============================================================================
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
// Top Level: 4x4 Combinational Wallace Tree
// ==============================================================================
module wallace_4x4_unpipelined (
    input  [3:0] A,
    input  [3:0] B,
    output [7:0] Prod
);

    // Wires for the 16 partial products
    wire [3:0] pp0, pp1, pp2, pp3;

    // -----------------------------------------------------
    // STAGE 0: Generate Partial Products (AND Array)
    // -----------------------------------------------------
    and (pp0[0], A[0], B[0]); and (pp0[1], A[1], B[0]); and (pp0[2], A[2], B[0]); and (pp0[3], A[3], B[0]);
    and (pp1[0], A[0], B[1]); and (pp1[1], A[1], B[1]); and (pp1[2], A[2], B[1]); and (pp1[3], A[3], B[1]);
    and (pp2[0], A[0], B[2]); and (pp2[1], A[1], B[2]); and (pp2[2], A[2], B[2]); and (pp2[3], A[3], B[2]);
    and (pp3[0], A[0], B[3]); and (pp3[1], A[1], B[3]); and (pp3[2], A[2], B[3]); and (pp3[3], A[3], B[3]);

    // -----------------------------------------------------
    // STAGE 1: Reduction 
    // -----------------------------------------------------
    wire s1_1, c1_2;
    wire s1_2, c1_3;
    wire s1_3, c1_4;
    wire s1_4, c1_5;
    wire s1_5, c1_6;

    half_adder stg1_ha_c1 (pp0[1], pp1[0], s1_1, c1_2);
    full_adder stg1_fa_c2 (pp0[2], pp1[1], pp2[0], s1_2, c1_3);
    full_adder stg1_fa_c3 (pp0[3], pp1[2], pp2[1], s1_3, c1_4);
    full_adder stg1_fa_c4 (pp1[3], pp2[2], pp3[1], s1_4, c1_5);
    half_adder stg1_ha_c5 (pp2[3], pp3[2], s1_5, c1_6);

    // -----------------------------------------------------
    // STAGE 2: Reduction 
    // -----------------------------------------------------
    wire s2_2, c2_3;
    wire s2_3, c2_4;
    wire s2_4, c2_5;
    wire s2_5, c2_6;
    wire s2_6, c2_7;

    half_adder stg2_ha_c2 (s1_2, c1_2, s2_2, c2_3);
    full_adder stg2_fa_c3 (s1_3, c1_3, pp3[0], s2_3, c2_4);
    half_adder stg2_ha_c4 (s1_4, c1_4, s2_4, c2_5);
    half_adder stg2_ha_c5 (s1_5, c1_5, s2_5, c2_6);
    half_adder stg2_ha_c6 (pp3[3], c1_6, s2_6, c2_7);

    // -----------------------------------------------------
    // FINAL STAGE: Ripple Carry Adder (RCA)
    // -----------------------------------------------------
    // Bypassed bits mapped directly to output
    buf (Prod[0], pp0[0]);
    buf (Prod[1], s1_1);
    buf (Prod[2], s2_2);

    wire c_rca4, c_rca5, c_rca6, c_rca7;
    wire unused_cout; // Catch the final carry so Vivado doesn't crash on a trailing comma

    half_adder rca_c3 (s2_3, c2_3, Prod[3], c_rca4);
    full_adder rca_c4 (s2_4, c2_4, c_rca4, Prod[4], c_rca5);
    full_adder rca_c5 (s2_5, c2_5, c_rca5, Prod[5], c_rca6);
    full_adder rca_c6 (s2_6, c2_6, c_rca6, Prod[6], c_rca7);
    half_adder rca_c7 (c2_7, c_rca7, Prod[7], unused_cout); 

endmodule