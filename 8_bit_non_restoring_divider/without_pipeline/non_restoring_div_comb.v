module non_restoring_div_comb (
    input  wire [7:0] dividend,
    input  wire [7:0] divisor,
    output wire [7:0] quotient,
    output wire [7:0] remainder
);
    wire [8:0] div_ext; 
    assign div_ext = {1'b0, divisor};
    wire [8:0] r0;
    wire [7:0] q0;
    assign r0 = 9'b0;
    assign q0 = dividend;
    wire [8:0] r1, r2, r3, r4, r5, r6, r7, r8;
    wire [7:0] q1, q2, q3, q4, q5, q6, q7, q8;

    div_iteration stage1 (.rem_in(r0), .quo_in(q0), .divisor(div_ext), .rem_out(r1), .quo_out(q1));
    div_iteration stage2 (.rem_in(r1), .quo_in(q1), .divisor(div_ext), .rem_out(r2), .quo_out(q2));
    div_iteration stage3 (.rem_in(r2), .quo_in(q2), .divisor(div_ext), .rem_out(r3), .quo_out(q3));
    div_iteration stage4 (.rem_in(r3), .quo_in(q3), .divisor(div_ext), .rem_out(r4), .quo_out(q4));
    div_iteration stage5 (.rem_in(r4), .quo_in(q4), .divisor(div_ext), .rem_out(r5), .quo_out(q5));
    div_iteration stage6 (.rem_in(r5), .quo_in(q5), .divisor(div_ext), .rem_out(r6), .quo_out(q6));
    div_iteration stage7 (.rem_in(r6), .quo_in(q6), .divisor(div_ext), .rem_out(r7), .quo_out(q7));
    div_iteration stage8 (.rem_in(r7), .quo_in(q7), .divisor(div_ext), .rem_out(r8), .quo_out(q8));
    assign quotient = q8;
    final_correction fix (.rem_in(r8), .divisor(div_ext), .rem_final(remainder));

endmodule
