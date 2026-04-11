`timescale 1ns / 1ps

module tb_divider;

    reg  [7:0] Dividend;
    reg  [7:0] Divisor;
    wire [7:0] Quotient;
    wire [7:0] Remainder;

    integer i;

    // instantiate the structural divider
    non_restoring_divider_8bit uut (
        .Dividend(Dividend),
        .Divisor(Divisor),
        .Quotient(Quotient),
        .Remainder(Remainder)
    );

    initial begin
        $dumpfile("waves.vcd");
        $dumpvars(0, tb_divider);

        $display("=========================================================================");
        $display(" Time | Dividend | Divisor | Quot | Rem || Exp Q | Exp R | Status");
        $display("=========================================================================");
        
        $monitor("%5t |      %3d |     %3d |  %3d | %3d ||   %3d |   %3d | %s", 
                 $time, Dividend, Divisor, Quotient, Remainder, 
                 (Dividend / Divisor), (Dividend % Divisor),
                 ((Quotient == Dividend / Divisor) && (Remainder == Dividend % Divisor)) ? "PASS" : "FAIL");

        // --- directed edge cases ---
        Dividend = 8'd0;   Divisor = 8'd5;   #10; // 0 divided by something
        
        Dividend = 8'd15;  Divisor = 8'd15;  #10; // Result = 1, Rem = 0
        Dividend = 8'd150; Divisor = 8'd1;   #10; // Divide by 1
        
        Dividend = 8'd255; Divisor = 8'd2;   #10; // Odd division
        Dividend = 8'd255; Divisor = 8'd255; #10; // Max values

        Dividend = 8'd100; Divisor = 8'd3;   #10; // 100 / 3 = 33, rem 1
        Dividend = 8'd42;  Divisor = 8'd10;  #10; // 42 / 10 = 4, rem 2

        // --- random testing loop ---
        for (i = 0; i < 10; i = i + 1) begin
            Dividend = $random;
            
            // Randomly generate divisor, but prevent divide-by-zero
            Divisor = $random;
            if (Divisor == 0) Divisor = 8'd1; 
            
            #10;
        end

        $display("done.");
        $finish;
    end

endmodule