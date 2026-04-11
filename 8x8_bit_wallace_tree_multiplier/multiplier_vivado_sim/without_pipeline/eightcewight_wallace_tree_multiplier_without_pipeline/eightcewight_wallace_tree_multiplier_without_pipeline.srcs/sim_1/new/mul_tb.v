`timescale 1ns / 1ps

module tb_wallace_8x8;

    reg [7:0] A, B;
    wire [15:0] Prod;
    integer i;

    // instantiate the multiplier
    wallace_8x8_unpipelined uut (
        .A(A),
        .B(B),
        .Prod(Prod)
    );

    initial begin
        $dumpfile("waves.vcd");
        $dumpvars(0, tb_wallace_8x8);

        // continuous monitor to check if hardware matches behavioral math
        $monitor("time=%0t | A=%3d, B=%3d | Prod=%5d (Expected=%5d)", $time, A, B, Prod, ({8'd0, A} * B));

        // --- directed tests ---
        A = 0; B = 0; #10;
        
        A = 1; B = 1; #10;
        A = 150; B = 1; #10;
        
        // max values
        A = 255; B = 255; #10;
        
        // alternating bits
        A = 8'hAA; B = 8'h55; #10; 
        A = 8'hF0; B = 8'h0F; #10; 

        // --- random tests ---
        for (i = 0; i < 15; i = i + 1) begin
            A = $random;
            B = $random;
            #10;
        end

        $display("done.");
        $finish;
    end

endmodule