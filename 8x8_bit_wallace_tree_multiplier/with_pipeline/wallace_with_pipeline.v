module wallace_with_pipeline(
    input clk, rst,
    input [7:0] A, B,
    output [15:0] Product
);

    // --- STAGE 1: PP Gen & First Reduction ---
    wire [15:0] pp0, pp1, pp2, pp3, pp4, pp5, pp6, pp7;
    assign pp0 = {8'b0, (B[0] ? A : 8'b0)};
    assign pp1 = {7'b0, (B[1] ? A : 8'b0), 1'b0};
    assign pp2 = {6'b0, (B[2] ? A : 8'b0), 2'b0};
    assign pp3 = {5'b0, (B[3] ? A : 8'b0), 3'b0};
    assign pp4 = {4'b0, (B[4] ? A : 8'b0), 4'b0};
    assign pp5 = {3'b0, (B[5] ? A : 8'b0), 5'b0};
    assign pp6 = {2'b0, (B[6] ? A : 8'b0), 6'b0};
    assign pp7 = {1'b0, (B[7] ? A : 8'b0), 7'b0};

    wire [15:0] s1_l1, c1_l1, s2_l1, c2_l1;
    // Compress 8 rows to 6 rows components
    csa_row row1_1 (pp0, pp1, pp2, s1_l1, c1_l1);
    csa_row row1_2 (pp3, pp4, pp5, s2_l1, c2_l1);
    // Note: pp6 and pp7 are passed through

    // --- PIPELINE REGISTER 1 ---
    wire [15:0] reg1_s1, reg1_c1, reg1_s2, reg1_c2, reg1_pp6, reg1_pp7;
    pipe_reg_16 r1_0 (clk, rst, s1_l1, reg1_s1);
    pipe_reg_16 r1_1 (clk, rst, c1_l1, reg1_c1);
    pipe_reg_16 r1_2 (clk, rst, s2_l1, reg1_s2);
    pipe_reg_16 r1_3 (clk, rst, c2_l1, reg1_c2);
    pipe_reg_16 r1_4 (clk, rst, pp6,   reg1_pp6);
    pipe_reg_16 r1_5 (clk, rst, pp7,   reg1_pp7);

    // --- STAGE 2: Remaining Compression (6 rows -> 2 rows) ---
    // Layer 2
    wire [15:0] s1_l2, c1_l2, s2_l2, c2_l2;
    csa_row row2_1 (reg1_s1, {reg1_c1[14:0], 1'b0}, reg1_s2, s1_l2, c1_l2);
    csa_row row2_2 ({reg1_c2[14:0], 1'b0}, reg1_pp6, reg1_pp7, s2_l2, c2_l2);

    // Layer 3
    wire [15:0] s1_l3, c1_l3;
    csa_row row3_1 (s1_l2, {c1_l2[14:0], 1'b0}, s2_l2, s1_l3, c1_l3);

    // Layer 4 (Final compression to 2 rows)
    wire [15:0] s_final_node, c_final_node_raw;
    csa_row row4_1 (s1_l3, {c1_l3[14:0], 1'b0}, {c2_l2[14:0], 1'b0}, s_final_node, c_final_node_raw);

    // --- PIPELINE REGISTER 2 ---
    wire [15:0] reg2_sum, reg2_carry;
    pipe_reg_16 r2_0 (clk, rst, s_final_node, reg2_sum);
    // Shift carry before storing to align for final add
    pipe_reg_16 r2_1 (clk, rst, {c_final_node_raw[14:0], 1'b0}, reg2_carry);

    // --- STAGE 3: Final Addition ---
    wire [15:0] final_sum;
    rca_16bit adder_st3 (reg2_sum, reg2_carry, final_sum);

    // --- PIPELINE REGISTER 3 (Output) ---
    pipe_reg_16 r3_out (clk, rst, final_sum, Product);

endmodule
