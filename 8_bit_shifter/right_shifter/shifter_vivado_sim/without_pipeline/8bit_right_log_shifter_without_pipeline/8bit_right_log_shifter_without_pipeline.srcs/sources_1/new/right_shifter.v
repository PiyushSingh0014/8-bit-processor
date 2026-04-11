`timescale 1ns / 1ps

// ==============================================================================
// 1. Structural Primitives
// ==============================================================================

// 1-bit 2-to-1 Multiplexer
// out = in0 if sel==0
// out = in1 if sel==1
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

// ==============================================================================
// 2. Top Level: 8-bit Right Logarithmic Shifter (Combinational)
// ==============================================================================
module right_log_shifter_8bit (
    input  [7:0] in,
    input  [2:0] shift,
    output [7:0] out
);

    // Wires to connect the stages
    wire [7:0] w0; // Output of Stage 0 (Shift Right by 1)
    wire [7:0] w1; // Output of Stage 1 (Shift Right by 2)

    // -----------------------------------------------------
    // STAGE 0: Shift Right by 1 (Controlled by shift[0])
    // -----------------------------------------------------
    // If shift[0] is 1, bit N gets the value of bit N+1. 
    // The highest bit (7) gets padded with a 0.
    mux2to1 stg0_m7 (in[7], 1'b0,  shift[0], w0[7]);
    mux2to1 stg0_m6 (in[6], in[7], shift[0], w0[6]);
    mux2to1 stg0_m5 (in[5], in[6], shift[0], w0[5]);
    mux2to1 stg0_m4 (in[4], in[5], shift[0], w0[4]);
    mux2to1 stg0_m3 (in[3], in[4], shift[0], w0[3]);
    mux2to1 stg0_m2 (in[2], in[3], shift[0], w0[2]);
    mux2to1 stg0_m1 (in[1], in[2], shift[0], w0[1]);
    mux2to1 stg0_m0 (in[0], in[1], shift[0], w0[0]);

    // -----------------------------------------------------
    // STAGE 1: Shift Right by 2 (Controlled by shift[1])
    // -----------------------------------------------------
    // If shift[1] is 1, bit N gets the value of bit N+2.
    // The highest 2 bits get padded with 0.
    mux2to1 stg1_m7 (w0[7], 1'b0,  shift[1], w1[7]);
    mux2to1 stg1_m6 (w0[6], 1'b0,  shift[1], w1[6]);
    mux2to1 stg1_m5 (w0[5], w0[7], shift[1], w1[5]);
    mux2to1 stg1_m4 (w0[4], w0[6], shift[1], w1[4]);
    mux2to1 stg1_m3 (w0[3], w0[5], shift[1], w1[3]);
    mux2to1 stg1_m2 (w0[2], w0[4], shift[1], w1[2]);
    mux2to1 stg1_m1 (w0[1], w0[3], shift[1], w1[1]);
    mux2to1 stg1_m0 (w0[0], w0[2], shift[1], w1[0]);

    // -----------------------------------------------------
    // STAGE 2: Shift Right by 4 (Controlled by shift[2])
    // -----------------------------------------------------
    // If shift[2] is 1, bit N gets the value of bit N+4.
    // The highest 4 bits get padded with 0.
    mux2to1 stg2_m7 (w1[7], 1'b0,  shift[2], out[7]);
    mux2to1 stg2_m6 (w1[6], 1'b0,  shift[2], out[6]);
    mux2to1 stg2_m5 (w1[5], 1'b0,  shift[2], out[5]);
    mux2to1 stg2_m4 (w1[4], 1'b0,  shift[2], out[4]);
    mux2to1 stg2_m3 (w1[3], w1[7], shift[2], out[3]);
    mux2to1 stg2_m2 (w1[2], w1[6], shift[2], out[2]);
    mux2to1 stg2_m1 (w1[1], w1[5], shift[2], out[1]);
    mux2to1 stg2_m0 (w1[0], w1[4], shift[2], out[0]);

endmodule