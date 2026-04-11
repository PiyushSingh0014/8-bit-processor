`timescale 1ns / 1ps

// ==============================================================================
// 1. Structural Primitives
// ==============================================================================

// Standard 1-bit D-Flip-Flop
module dff (input clk, input d, output reg q);
    always @(posedge clk) q <= d;
endmodule

// 8-bit Pipeline Register
module dff_8bit (input clk, input [7:0] d, output [7:0] q);
    dff d0(clk, d[0], q[0]); dff d1(clk, d[1], q[1]);
    dff d2(clk, d[2], q[2]); dff d3(clk, d[3], q[3]);
    dff d4(clk, d[4], q[4]); dff d5(clk, d[5], q[5]);
    dff d6(clk, d[6], q[6]); dff d7(clk, d[7], q[7]);
endmodule

// 1-bit 2-to-1 Multiplexer
module mux2to1 (input in0, input in1, input sel, output out);
    wire sel_n, w1, w2;
    not (sel_n, sel);
    and (w1, in0, sel_n);
    and (w2, in1, sel);
    or  (out, w1, w2);
endmodule

// ==============================================================================
// 2. Top Level: 8-bit Pipelined Right Logarithmic Shifter
// ==============================================================================
module right_log_shifter_8bit_pipe (
    input  clk,
    input  [7:0] in,
    input  [2:0] shift,
    output [7:0] out
);

    // Intermediate wires for combinational logic
    wire [7:0] s0_comb, s1_comb, s2_comb;
    // Intermediate wires for registered outputs
    wire [7:0] s0_reg, s1_reg;
    // We also need to pipeline the shift control bits so they stay in sync
    wire [2:0] shift_r1, shift_r2;

    // -----------------------------------------------------
    // STAGE 0: Shift Right by 1
    // -----------------------------------------------------
    mux2to1 m0_7 (in[7], 1'b0,  shift[0], s0_comb[7]);
    mux2to1 m0_6 (in[6], in[7], shift[0], s0_comb[6]);
    mux2to1 m0_5 (in[5], in[6], shift[0], s0_comb[5]);
    mux2to1 m0_4 (in[4], in[5], shift[0], s0_comb[4]);
    mux2to1 m0_3 (in[3], in[4], shift[0], s0_comb[3]);
    mux2to1 m0_2 (in[2], in[3], shift[0], s0_comb[2]);
    mux2to1 m0_1 (in[1], in[2], shift[0], s0_comb[1]);
    mux2to1 m0_0 (in[0], in[1], shift[0], s0_comb[0]);

    dff_8bit reg0 (clk, s0_comb, s0_reg);
    // Pipeline the remaining shift bits
    dff ds0_1 (clk, shift[1], shift_r1[1]);
    dff ds0_2 (clk, shift[2], shift_r1[2]);

    // -----------------------------------------------------
    // STAGE 1: Shift Right by 2
    // -----------------------------------------------------
    mux2to1 m1_7 (s0_reg[7], 1'b0,    shift_r1[1], s1_comb[7]);
    mux2to1 m1_6 (s0_reg[6], 1'b0,    shift_r1[1], s1_comb[6]);
    mux2to1 m1_5 (s0_reg[5], s0_reg[7], shift_r1[1], s1_comb[5]);
    mux2to1 m1_4 (s0_reg[4], s0_reg[6], shift_r1[1], s1_comb[4]);
    mux2to1 m1_3 (s0_reg[3], s0_reg[5], shift_r1[1], s1_comb[3]);
    mux2to1 m1_2 (s0_reg[2], s0_reg[4], shift_r1[1], s1_comb[2]);
    mux2to1 m1_1 (s0_reg[1], s0_reg[3], shift_r1[1], s1_comb[1]);
    mux2to1 m1_0 (s0_reg[0], s0_reg[2], shift_r1[1], s1_comb[0]);

    dff_8bit reg1 (clk, s1_comb, s1_reg);
    // Pipeline the final shift bit
    dff ds1_2 (clk, shift_r1[2], shift_r2[2]);

    // -----------------------------------------------------
    // STAGE 2: Shift Right by 4
    // -----------------------------------------------------
    mux2to1 m2_7 (s1_reg[7], 1'b0,    shift_r2[2], s2_comb[7]);
    mux2to1 m2_6 (s1_reg[6], 1'b0,    shift_r2[2], s2_comb[6]);
    mux2to1 m2_5 (s1_reg[5], 1'b0,    shift_r2[2], s2_comb[5]);
    mux2to1 m2_4 (s1_reg[4], 1'b0,    shift_r2[2], s2_comb[4]);
    mux2to1 m2_3 (s1_reg[3], s1_reg[7], shift_r2[2], s2_comb[3]);
    mux2to1 m2_2 (s1_reg[2], s1_reg[6], shift_r2[2], s2_comb[2]);
    mux2to1 m2_1 (s1_reg[1], s1_reg[5], shift_r2[2], s2_comb[1]);
    mux2to1 m2_0 (s1_reg[0], s1_reg[4], shift_r2[2], s2_comb[0]);

    dff_8bit reg_out (clk, s2_comb, out);

endmodule