module wallace_without_pipeline(
    input [7:0] A, B,
    output [15:0] Product
);


    wire [15:0] pp0, pp1, pp2, pp3, pp4, pp5, pp6, pp7;
   

    assign pp0 = {8'b0, (B[0] ? A : 8'b0)};
    assign pp1 = {7'b0, (B[1] ? A : 8'b0), 1'b0};
    assign pp2 = {6'b0, (B[2] ? A : 8'b0), 2'b0};
    assign pp3 = {5'b0, (B[3] ? A : 8'b0), 3'b0};
    assign pp4 = {4'b0, (B[4] ? A : 8'b0), 4'b0};
    assign pp5 = {3'b0, (B[5] ? A : 8'b0), 5'b0};
    assign pp6 = {2'b0, (B[6] ? A : 8'b0), 6'b0};
    assign pp7 = {1'b0, (B[7] ? A : 8'b0), 7'b0};


    wire [15:0] s1_l1, c1_l1;
    csa_row row1_1 (pp0, pp1, pp2, s1_l1, c1_l1);
   

    wire [15:0] s2_l1, c2_l1;
    csa_row row1_2 (pp3, pp4, pp5, s2_l1, c2_l1);


    wire [15:0] s1_l2, c1_l2;
    wire [15:0] s2_l2, c2_l2;

    csa_row row2_1 (s1_l1, {c1_l1[14:0], 1'b0}, s2_l1, s1_l2, c1_l2);
    csa_row row2_2 ({c2_l1[14:0], 1'b0}, pp6, pp7, s2_l2, c2_l2);


    wire [15:0] s1_l3, c1_l3;
   
    csa_row row3_1 (s1_l2, {c1_l2[14:0], 1'b0}, s2_l2, s1_l3, c1_l3);
   

    wire [15:0] s_final, c_final_raw;
   
    csa_row row4_1 (s1_l3, {c1_l3[14:0], 1'b0}, {c2_l2[14:0], 1'b0}, s_final, c_final_raw);


    rca_16bit final_adder (
        .a(s_final),
        .b({c_final_raw[14:0], 1'b0}),
        .sum(Product)
    );

endmodule
