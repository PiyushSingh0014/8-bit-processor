`timescale 1ns / 1ps

module mul_tb;

    reg [3:0] A, B;
    wire [7:0] Prod;
    integer i;

    // instantiate the multiplier
    wallace_4x4_unpipelined uut (
        .A(A),
        .B(B),
        .Prod(Prod)
    );

    initial begin
        $dumpfile("waves.vcd");
        $dumpvars(0, mul_tb);

        // Continuous monitor to check if hardware matches behavioral math.
        // We pad A with 4 zeros to force Verilog to do an 8-bit multiplication!
        $monitor("time=%0t | A=%2d, B=%2d | Prod=%3d (Expected=%3d)", 
                 $time, A, B, Prod, ({4'd0, A} * B));

        // --- directed tests ---
        A = 0; B = 0; #10;
        
        A = 1; B = 1; #10;
        
        // max values (15 * 15 = 225)
        A = 15; B = 15; #10;
        
        // alternating bits
        A = 4'b1010; B = 4'b0101; #10; // 10 * 5 = 50
        A = 4'b1100; B = 4'b0011; #10; // 12 * 3 = 36

        // --- random tests ---
        // restrict random numbers to 4 bits (0 to 15) using modulo 16
        for (i = 0; i < 10; i = i + 1) begin
            A = $random % 16;
            B = $random % 16;
            #10;
        end

        $display("done.");
        $finish;
    end

endmodule