`timescale 1ns / 1ps

module tb_divider_4bit;

    reg  [3:0] divnd, divsr;
    wire [3:0] q, r;
    integer i;

    // instantiate the structural divider
    non_restoring_divider_4bit uut (
        .Dividend(divnd),
        .Divisor(divsr),
        .Quotient(q),
        .Remainder(r)
    );

    initial begin
        $dumpfile("waves.vcd");
        $dumpvars;

        // continuous monitor to cross-check hardware math with software math
        $monitor("t=%0t | %2d / %2d -> q:%2d r:%2d (Exp: %2d R %2d)", 
                 $time, divnd, divsr, q, r, (divnd / divsr), (divnd % divsr));

        // --- directed tests ---
        divnd = 0;  divsr = 5;  #10; // Zero test
        divnd = 15; divsr = 15; #10; // Same number
        divnd = 10; divsr = 3;  #10; // 10 / 3 = 3 rem 1
        divnd = 8;  divsr = 2;  #10; // 8 / 2 = 4 rem 0
        divnd = 15; divsr = 4;  #10; // 15 / 4 = 3 rem 3
        divnd = 14; divsr = 1;  #10; // Divide by 1

        // --- random tests ---
        for (i = 0; i < 10; i = i + 1) begin
            divnd = $random % 16;
            
            // Randomly generate divisor (1 to 15) to prevent dividing by zero!
            divsr = ($random % 15) + 1; 
            #10;
        end

        $display("done.");
        $finish;
    end

endmodule