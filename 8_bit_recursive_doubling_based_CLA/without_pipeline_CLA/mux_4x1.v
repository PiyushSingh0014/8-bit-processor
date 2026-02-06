
module mux_4x1 (
    input wire i0, i1, i2, i3,  
    input wire s1, s0,          
    output wire y               
);
    assign y = (s1 == 1'b0 && s0 == 1'b0) ? i0 :
               (s1 == 1'b0 && s0 == 1'b1) ? i1 :
               (s1 == 1'b1 && s0 == 1'b0) ? i2 :
                                            i3;
endmodule




