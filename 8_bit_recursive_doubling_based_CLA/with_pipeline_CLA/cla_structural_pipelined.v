module cla_structural_pipelined (
    input  wire clk, rst,
    input  wire [7:0] A, B,
    input  wire Cin,
    output wire [7:0] Sum,
    output wire Cout
);

   
    // Stage 0 
    wire [7:0] g0, p0;

    //Stage 1 
    wire [7:0] g1_comb, p1_comb; 
    wire [7:0] g1_reg,  p1_reg;  
    wire [7:0] p0_d1;            
    wire       Cin_d1;           

    //Stage 2
    wire [7:0] g2_comb, p2_comb; 
    wire [7:0] g2_reg,  p2_reg;  
    wire [7:0] p0_d2;          
    wire       Cin_d2;           

    // Stage 3
    wire [7:0] g3_comb, p3_comb; 
    wire [7:0] g3_reg,  p3_reg;  
    wire [7:0] p0_d3;            
    wire       Cin_d3;           
    wire [7:0] Carries;        

    and (g0[0], A[0], B[0]); xor (p0[0], A[0], B[0]);
    and (g0[1], A[1], B[1]); xor (p0[1], A[1], B[1]);
    and (g0[2], A[2], B[2]); xor (p0[2], A[2], B[2]);
    and (g0[3], A[3], B[3]); xor (p0[3], A[3], B[3]);
    and (g0[4], A[4], B[4]); xor (p0[4], A[4], B[4]);
    and (g0[5], A[5], B[5]); xor (p0[5], A[5], B[5]);
    and (g0[6], A[6], B[6]); xor (p0[6], A[6], B[6]);
    and (g0[7], A[7], B[7]); xor (p0[7], A[7], B[7]);

  
    buffer_cell b1_0 (.g_in(g0[0]), .p_in(p0[0]), .g_out(g1_comb[0]), .p_out(p1_comb[0]));
   
    dot_operator d1_1 (.g_curr(g0[1]), .p_curr(p0[1]), .g_prev(g0[0]), .p_prev(p0[0]), .g_out(g1_comb[1]), .p_out(p1_comb[1]));
    dot_operator d1_2 (.g_curr(g0[2]), .p_curr(p0[2]), .g_prev(g0[1]), .p_prev(p0[1]), .g_out(g1_comb[2]), .p_out(p1_comb[2]));
    dot_operator d1_3 (.g_curr(g0[3]), .p_curr(p0[3]), .g_prev(g0[2]), .p_prev(p0[2]), .g_out(g1_comb[3]), .p_out(p1_comb[3]));
    dot_operator d1_4 (.g_curr(g0[4]), .p_curr(p0[4]), .g_prev(g0[3]), .p_prev(p0[3]), .g_out(g1_comb[4]), .p_out(p1_comb[4]));
    dot_operator d1_5 (.g_curr(g0[5]), .p_curr(p0[5]), .g_prev(g0[4]), .p_prev(p0[4]), .g_out(g1_comb[5]), .p_out(p1_comb[5]));
    dot_operator d1_6 (.g_curr(g0[6]), .p_curr(p0[6]), .g_prev(g0[5]), .p_prev(p0[5]), .g_out(g1_comb[6]), .p_out(p1_comb[6]));
    dot_operator d1_7 (.g_curr(g0[7]), .p_curr(p0[7]), .g_prev(g0[6]), .p_prev(p0[6]), .g_out(g1_comb[7]), .p_out(p1_comb[7]));


    d_register #(.WIDTH(8)) reg_g1 (.clk(clk), .rst(rst), .d(g1_comb), .q(g1_reg));
    d_register #(.WIDTH(8)) reg_p1 (.clk(clk), .rst(rst), .d(p1_comb), .q(p1_reg));
   
    d_register #(.WIDTH(8)) reg_p0_1  (.clk(clk), .rst(rst), .d(p0),  .q(p0_d1));
    d_register #(.WIDTH(1)) reg_cin_1 (.clk(clk), .rst(rst), .d(Cin), .q(Cin_d1));

    buffer_cell b2_0 (.g_in(g1_reg[0]), .p_in(p1_reg[0]), .g_out(g2_comb[0]), .p_out(p2_comb[0]));
    buffer_cell b2_1 (.g_in(g1_reg[1]), .p_in(p1_reg[1]), .g_out(g2_comb[1]), .p_out(p2_comb[1]));

    dot_operator d2_2 (.g_curr(g1_reg[2]), .p_curr(p1_reg[2]), .g_prev(g1_reg[0]), .p_prev(p1_reg[0]), .g_out(g2_comb[2]), .p_out(p2_comb[2]));
    dot_operator d2_3 (.g_curr(g1_reg[3]), .p_curr(p1_reg[3]), .g_prev(g1_reg[1]), .p_prev(p1_reg[1]), .g_out(g2_comb[3]), .p_out(p2_comb[3]));
    dot_operator d2_4 (.g_curr(g1_reg[4]), .p_curr(p1_reg[4]), .g_prev(g1_reg[2]), .p_prev(p1_reg[2]), .g_out(g2_comb[4]), .p_out(p2_comb[4]));
    dot_operator d2_5 (.g_curr(g1_reg[5]), .p_curr(p1_reg[5]), .g_prev(g1_reg[3]), .p_prev(p1_reg[3]), .g_out(g2_comb[5]), .p_out(p2_comb[5]));
    dot_operator d2_6 (.g_curr(g1_reg[6]), .p_curr(p1_reg[6]), .g_prev(g1_reg[4]), .p_prev(p1_reg[4]), .g_out(g2_comb[6]), .p_out(p2_comb[6]));
    dot_operator d2_7 (.g_curr(g1_reg[7]), .p_curr(p1_reg[7]), .g_prev(g1_reg[5]), .p_prev(p1_reg[5]), .g_out(g2_comb[7]), .p_out(p2_comb[7]));

    d_register #(.WIDTH(8)) reg_g2 (.clk(clk), .rst(rst), .d(g2_comb), .q(g2_reg));
    d_register #(.WIDTH(8)) reg_p2 (.clk(clk), .rst(rst), .d(p2_comb), .q(p2_reg));

    d_register #(.WIDTH(8)) reg_p0_2  (.clk(clk), .rst(rst), .d(p0_d1),  .q(p0_d2));
    d_register #(.WIDTH(1)) reg_cin_2 (.clk(clk), .rst(rst), .d(Cin_d1), .q(Cin_d2));

    buffer_cell b3_0 (.g_in(g2_reg[0]), .p_in(p2_reg[0]), .g_out(g3_comb[0]), .p_out(p3_comb[0]));
    buffer_cell b3_1 (.g_in(g2_reg[1]), .p_in(p2_reg[1]), .g_out(g3_comb[1]), .p_out(p3_comb[1]));
    buffer_cell b3_2 (.g_in(g2_reg[2]), .p_in(p2_reg[2]), .g_out(g3_comb[2]), .p_out(p3_comb[2]));
    buffer_cell b3_3 (.g_in(g2_reg[3]), .p_in(p2_reg[3]), .g_out(g3_comb[3]), .p_out(p3_comb[3]));


    dot_operator d3_4 (.g_curr(g2_reg[4]), .p_curr(p2_reg[4]), .g_prev(g2_reg[0]), .p_prev(p2_reg[0]), .g_out(g3_comb[4]), .p_out(p3_comb[4]));
    dot_operator d3_5 (.g_curr(g2_reg[5]), .p_curr(p2_reg[5]), .g_prev(g2_reg[1]), .p_prev(p2_reg[1]), .g_out(g3_comb[5]), .p_out(p3_comb[5]));
    dot_operator d3_6 (.g_curr(g2_reg[6]), .p_curr(p2_reg[6]), .g_prev(g2_reg[2]), .p_prev(p2_reg[2]), .g_out(g3_comb[6]), .p_out(p3_comb[6]));
    dot_operator d3_7 (.g_curr(g2_reg[7]), .p_curr(p2_reg[7]), .g_prev(g2_reg[3]), .p_prev(p2_reg[3]), .g_out(g3_comb[7]), .p_out(p3_comb[7]));

    d_register #(.WIDTH(8)) reg_g3 (.clk(clk), .rst(rst), .d(g3_comb), .q(g3_reg));
    d_register #(.WIDTH(8)) reg_p3 (.clk(clk), .rst(rst), .d(p3_comb), .q(p3_reg));

  
    d_register #(.WIDTH(8)) reg_p0_3  (.clk(clk), .rst(rst), .d(p0_d2),  .q(p0_d3));
    d_register #(.WIDTH(1)) reg_cin_3 (.clk(clk), .rst(rst), .d(Cin_d2), .q(Cin_d3));

   
    wire [6:0] p3_Cin_and;

    wire p0_Cin_and;
    and (p0_Cin_and, p0_d3[0], Cin_d3);
    or  (Carries[0], g3_reg[0], p0_Cin_and); 

    
    and (p3_Cin_and[0], p3_reg[1], Cin_d3);
    or  (Carries[1],    g3_reg[1], p3_Cin_and[0]);

    and (p3_Cin_and[1], p3_reg[2], Cin_d3);
    or  (Carries[2],    g3_reg[2], p3_Cin_and[1]);

    and (p3_Cin_and[2], p3_reg[3], Cin_d3);
    or  (Carries[3],    g3_reg[3], p3_Cin_and[2]);

    and (p3_Cin_and[3], p3_reg[4], Cin_d3);
    or  (Carries[4],    g3_reg[4], p3_Cin_and[3]);

    and (p3_Cin_and[4], p3_reg[5], Cin_d3);
    or  (Carries[5],    g3_reg[5], p3_Cin_and[4]);

    and (p3_Cin_and[5], p3_reg[6], Cin_d3);
    or  (Carries[6],    g3_reg[6], p3_Cin_and[5]);

    xor (Sum[0], p0_d3[0], Cin_d3);
    xor (Sum[1], p0_d3[1], Carries[0]);
    xor (Sum[2], p0_d3[2], Carries[1]);
    xor (Sum[3], p0_d3[3], Carries[2]);
    xor (Sum[4], p0_d3[4], Carries[3]);
    xor (Sum[5], p0_d3[5], Carries[4]);
    xor (Sum[6], p0_d3[6], Carries[5]);
    xor (Sum[7], p0_d3[7], Carries[6]);

    wire p_last_Cin;
    and (p_last_Cin, p3_reg[7], Cin_d3);
    or  (Cout,       g3_reg[7], p_last_Cin);

endmodule

