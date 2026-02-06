
module cla_structural_non_pipelined (
    input  wire [7:0] A, B,
    input  wire Cin,
    output wire [7:0] Sum,
    output wire Cout
);

  
    wire [7:0] g0, p0;
    wire [7:0] g1, p1;
    wire [7:0] g2, p2;
    wire [7:0] g3, p3;
    wire [7:0] Carries; 

   
    // PRE-PROCESSING (Bitwise Gen/Prop)
    
    and (g0[0], A[0], B[0]); xor (p0[0], A[0], B[0]);
    and (g0[1], A[1], B[1]); xor (p0[1], A[1], B[1]);
    and (g0[2], A[2], B[2]); xor (p0[2], A[2], B[2]);
    and (g0[3], A[3], B[3]); xor (p0[3], A[3], B[3]);
    and (g0[4], A[4], B[4]); xor (p0[4], A[4], B[4]);
    and (g0[5], A[5], B[5]); xor (p0[5], A[5], B[5]);
    and (g0[6], A[6], B[6]); xor (p0[6], A[6], B[6]);
    and (g0[7], A[7], B[7]); xor (p0[7], A[7], B[7]);

    
    //  STAGE 1 (Stride 1) - Using MUX Dot Operators
   
    buffer_cell  b1_0 (.g_in(g0[0]), .p_in(p0[0]), .g_out(g1[0]), .p_out(p1[0]));
    dot_operator d1_1 (.g_curr(g0[1]), .p_curr(p0[1]), .g_prev(g0[0]), .p_prev(p0[0]), .g_out(g1[1]), .p_out(p1[1]));
    dot_operator d1_2 (.g_curr(g0[2]), .p_curr(p0[2]), .g_prev(g0[1]), .p_prev(p0[1]), .g_out(g1[2]), .p_out(p1[2]));
    dot_operator d1_3 (.g_curr(g0[3]), .p_curr(p0[3]), .g_prev(g0[2]), .p_prev(p0[2]), .g_out(g1[3]), .p_out(p1[3]));
    dot_operator d1_4 (.g_curr(g0[4]), .p_curr(p0[4]), .g_prev(g0[3]), .p_prev(p0[3]), .g_out(g1[4]), .p_out(p1[4]));
    dot_operator d1_5 (.g_curr(g0[5]), .p_curr(p0[5]), .g_prev(g0[4]), .p_prev(p0[4]), .g_out(g1[5]), .p_out(p1[5]));
    dot_operator d1_6 (.g_curr(g0[6]), .p_curr(p0[6]), .g_prev(g0[5]), .p_prev(p0[5]), .g_out(g1[6]), .p_out(p1[6]));
    dot_operator d1_7 (.g_curr(g0[7]), .p_curr(p0[7]), .g_prev(g0[6]), .p_prev(p0[6]), .g_out(g1[7]), .p_out(p1[7]));

   
    //  STAGE 2 (Stride 2)
  
    buffer_cell  b2_0 (.g_in(g1[0]), .p_in(p1[0]), .g_out(g2[0]), .p_out(p2[0]));
    buffer_cell  b2_1 (.g_in(g1[1]), .p_in(p1[1]), .g_out(g2[1]), .p_out(p2[1]));
    dot_operator d2_2 (.g_curr(g1[2]), .p_curr(p1[2]), .g_prev(g1[0]), .p_prev(p1[0]), .g_out(g2[2]), .p_out(p2[2]));
    dot_operator d2_3 (.g_curr(g1[3]), .p_curr(p1[3]), .g_prev(g1[1]), .p_prev(p1[1]), .g_out(g2[3]), .p_out(p2[3]));
    dot_operator d2_4 (.g_curr(g1[4]), .p_curr(p1[4]), .g_prev(g1[2]), .p_prev(p1[2]), .g_out(g2[4]), .p_out(p2[4]));
    dot_operator d2_5 (.g_curr(g1[5]), .p_curr(p1[5]), .g_prev(g1[3]), .p_prev(p1[3]), .g_out(g2[5]), .p_out(p2[5]));
    dot_operator d2_6 (.g_curr(g1[6]), .p_curr(p1[6]), .g_prev(g1[4]), .p_prev(p1[4]), .g_out(g2[6]), .p_out(p2[6]));
    dot_operator d2_7 (.g_curr(g1[7]), .p_curr(p1[7]), .g_prev(g1[5]), .p_prev(p1[5]), .g_out(g2[7]), .p_out(p2[7]));

    
    //  STAGE 3 (Stride 4)
   
    buffer_cell  b3_0 (.g_in(g2[0]), .p_in(p2[0]), .g_out(g3[0]), .p_out(p3[0]));
    buffer_cell  b3_1 (.g_in(g2[1]), .p_in(p2[1]), .g_out(g3[1]), .p_out(p3[1]));
    buffer_cell  b3_2 (.g_in(g2[2]), .p_in(p2[2]), .g_out(g3[2]), .p_out(p3[2]));
    buffer_cell  b3_3 (.g_in(g2[3]), .p_in(p2[3]), .g_out(g3[3]), .p_out(p3[3]));
    dot_operator d3_4 (.g_curr(g2[4]), .p_curr(p2[4]), .g_prev(g2[0]), .p_prev(p2[0]), .g_out(g3[4]), .p_out(p3[4]));
    dot_operator d3_5 (.g_curr(g2[5]), .p_curr(p2[5]), .g_prev(g2[1]), .p_prev(p2[1]), .g_out(g3[5]), .p_out(p3[5]));
    dot_operator d3_6 (.g_curr(g2[6]), .p_curr(p2[6]), .g_prev(g2[2]), .p_prev(p2[2]), .g_out(g3[6]), .p_out(p3[6]));
    dot_operator d3_7 (.g_curr(g2[7]), .p_curr(p2[7]), .g_prev(g2[3]), .p_prev(p2[3]), .g_out(g3[7]), .p_out(p3[7]));

   
    //  POST-PROCESSING (Sum & Carry)
   
    wire [6:0] p3_Cin_and;

   
    wire p0_Cin_and;
    and (p0_Cin_and, p0[0], Cin);
    or  (Carries[0], g0[0], p0_Cin_and);

    
    and (p3_Cin_and[0], p3[1], Cin);  
    or  (Carries[1],    g3[1], p3_Cin_and[0]);

    
    and (p3_Cin_and[1], p3[2], Cin);
    or  (Carries[2],    g3[2], p3_Cin_and[1]);

    
    and (p3_Cin_and[2], p3[3], Cin);
    or  (Carries[3],    g3[3], p3_Cin_and[2]);

   
    and (p3_Cin_and[3], p3[4], Cin);
    or  (Carries[4],    g3[4], p3_Cin_and[3]);

    
    and (p3_Cin_and[4], p3[5], Cin);
    or  (Carries[5],    g3[5], p3_Cin_and[4]);

    
    and (p3_Cin_and[5], p3[6], Cin);
    or  (Carries[6],    g3[6], p3_Cin_and[5]);

    
    xor (Sum[0], p0[0], Cin);
    xor (Sum[1], p0[1], Carries[0]);
    xor (Sum[2], p0[2], Carries[1]);
    xor (Sum[3], p0[3], Carries[2]);
    xor (Sum[4], p0[4], Carries[3]);
    xor (Sum[5], p0[5], Carries[4]);
    xor (Sum[6], p0[6], Carries[5]);
    xor (Sum[7], p0[7], Carries[6]);

   

    wire p_last_Cin;
    and (p_last_Cin, p3[7], Cin);
    or  (Cout, g3[7], p_last_Cin);

endmodule
