module non_restoring_div_pipe (
    input  wire clk,
    input  wire rst_n,
    input  wire [7:0] dividend,
    input  wire [7:0] divisor,
    output wire [7:0] quotient,
    output wire [7:0] remainder
);

 
    wire [8:0] div_ext = {1'b0, divisor};
    wire [8:0] r0 = 9'b0;
    wire [7:0] q0 = dividend;

    
    wire [8:0] c_r1, c_r2, c_r3, c_r4, c_r5, c_r6, c_r7, c_r8;
    wire [7:0] c_q1, c_q2, c_q3, c_q4, c_q5, c_q6, c_q7, c_q8;


    wire [8:0] p_r1, p_r2, p_r3, p_r4, p_r5, p_r6, p_r7, p_r8;
    wire [7:0] p_q1, p_q2, p_q3, p_q4, p_q5, p_q6, p_q7, p_q8;
    wire [8:0] p_d1, p_d2, p_d3, p_d4, p_d5, p_d6, p_d7, p_d8;

    // --- STAGE 1 ---
    div_iteration s1 (.rem_in(r0), .quo_in(q0), .divisor(div_ext), .rem_out(c_r1), .quo_out(c_q1));
    pipeline_reg  reg1 (.clk(clk), .rst_n(rst_n),
                        .rem_in(c_r1), .quo_in(c_q1), .div_in(div_ext),
                        .rem_out(p_r1), .quo_out(p_q1), .div_out(p_d1));

    // --- STAGE 2 ---
    div_iteration s2 (.rem_in(p_r1), .quo_in(p_q1), .divisor(p_d1), .rem_out(c_r2), .quo_out(c_q2));
    pipeline_reg  reg2 (.clk(clk), .rst_n(rst_n),
                        .rem_in(c_r2), .quo_in(c_q2), .div_in(p_d1),
                        .rem_out(p_r2), .quo_out(p_q2), .div_out(p_d2));

    // --- STAGE 3 ---
    div_iteration s3 (.rem_in(p_r2), .quo_in(p_q2), .divisor(p_d2), .rem_out(c_r3), .quo_out(c_q3));
    pipeline_reg  reg3 (.clk(clk), .rst_n(rst_n),
                        .rem_in(c_r3), .quo_in(c_q3), .div_in(p_d2),
                        .rem_out(p_r3), .quo_out(p_q3), .div_out(p_d3));

    // --- STAGE 4 ---
    div_iteration s4 (.rem_in(p_r3), .quo_in(p_q3), .divisor(p_d3), .rem_out(c_r4), .quo_out(c_q4));
    pipeline_reg  reg4 (.clk(clk), .rst_n(rst_n),
                        .rem_in(c_r4), .quo_in(c_q4), .div_in(p_d3),
                        .rem_out(p_r4), .quo_out(p_q4), .div_out(p_d4));

    // --- STAGE 5 ---
    div_iteration s5 (.rem_in(p_r4), .quo_in(p_q4), .divisor(p_d4), .rem_out(c_r5), .quo_out(c_q5));
    pipeline_reg  reg5 (.clk(clk), .rst_n(rst_n),
                        .rem_in(c_r5), .quo_in(c_q5), .div_in(p_d4),
                        .rem_out(p_r5), .quo_out(p_q5), .div_out(p_d5));

    // --- STAGE 6 ---
    div_iteration s6 (.rem_in(p_r5), .quo_in(p_q5), .divisor(p_d5), .rem_out(c_r6), .quo_out(c_q6));
    pipeline_reg  reg6 (.clk(clk), .rst_n(rst_n),
                        .rem_in(c_r6), .quo_in(c_q6), .div_in(p_d5),
                        .rem_out(p_r6), .quo_out(p_q6), .div_out(p_d6));

    // --- STAGE 7 ---
    div_iteration s7 (.rem_in(p_r6), .quo_in(p_q6), .divisor(p_d6), .rem_out(c_r7), .quo_out(c_q7));
    pipeline_reg  reg7 (.clk(clk), .rst_n(rst_n),
                        .rem_in(c_r7), .quo_in(c_q7), .div_in(p_d6),
                        .rem_out(p_r7), .quo_out(p_q7), .div_out(p_d7));

    // --- STAGE 8 ---
    div_iteration s8 (.rem_in(p_r7), .quo_in(p_q7), .divisor(p_d7), .rem_out(c_r8), .quo_out(c_q8));
    pipeline_reg  reg8 (.clk(clk), .rst_n(rst_n),
                        .rem_in(c_r8), .quo_in(c_q8), .div_in(p_d7),
                        .rem_out(p_r8), .quo_out(p_q8), .div_out(p_d8));

    // --- Final Correction (Combinational logic after last register) ---
    assign quotient = p_q8;
    final_correction fix (.rem_in(p_r8), .divisor(p_d8), .rem_final(remainder));

endmodule
