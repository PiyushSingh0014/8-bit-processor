module final_correction (
    input  wire [8:0] rem_in,
    input  wire [8:0] divisor,
    output wire [7:0] rem_final
);
    wire [8:0] corrected_rem;
    assign corrected_rem = (rem_in[8]) ? (rem_in + divisor) : rem_in;
    assign rem_final = corrected_rem[7:0];
endmodule
