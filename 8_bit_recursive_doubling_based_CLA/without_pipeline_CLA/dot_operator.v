module dot_operator (
    input  wire g_curr, p_curr, 
    input  wire g_prev, p_prev, 
    output wire g_out,  p_out
);
    
    mux_4x1 mux_g (
        .i0(1'b0),   .i1(1'b1),   .i2(g_prev), .i3(1'b1),
        .s1(p_curr), .s0(g_curr),
        .y(g_out)
    );

    mux_4x1 mux_p (
        .i0(1'b0),   .i1(1'b0),   .i2(p_prev), .i3(1'b0),
        .s1(p_curr), .s0(g_curr),
        .y(p_out)
    );
endmodule
