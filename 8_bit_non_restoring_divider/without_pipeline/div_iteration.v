module div_iteration (
    input  wire [8:0] rem_in,   
    input  wire [7:0] quo_in,   
    input  wire [8:0] divisor,  
    output wire [8:0] rem_out,  
    output wire [7:0] quo_out   
);

    wire [8:0] rem_shifted;
    wire [8:0] alu_out;
    wire       old_sign;
    assign old_sign = rem_in[8];
    assign rem_shifted = {rem_in[7:0], quo_in[7]};
    assign alu_out = (old_sign) ? (rem_shifted + divisor) : (rem_shifted - divisor);
    assign rem_out = alu_out;
    assign quo_out = {quo_in[6:0], ~alu_out[8]};

endmodule
