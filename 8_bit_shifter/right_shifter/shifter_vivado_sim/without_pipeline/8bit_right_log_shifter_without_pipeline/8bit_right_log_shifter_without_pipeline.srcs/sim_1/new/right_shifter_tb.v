`timescale 1ns / 1ps

module tb_right_shifter;

    reg  [7:0] data_in;
    reg  [2:0] shift_val;
    wire [7:0] data_out;
    integer i;

    // instantiate the shifter
    right_log_shifter_8bit uut (
        .in(data_in),
        .shift(shift_val),
        .out(data_out)
    );

    initial begin
        $dumpfile("waves.vcd");
        $dumpvars;

        // Monitor in binary so we can see the bits sliding right
        // We use (data_in >> shift_val) to self-check against the expected behavioral result
        $monitor("t=%0t | in: %b | shift: %d | out: %b (Exp: %b) | %s", 
                 $time, data_in, shift_val, data_out, (data_in >> shift_val),
                 (data_out == (data_in >> shift_val)) ? "PASS" : "FAIL");

        // --- directed tests ---
        // Let's slide a single '1' from the MSB across to the right
        data_in = 8'b10000000;
        
        shift_val = 0; #10;
        shift_val = 1; #10;
        shift_val = 2; #10;
        shift_val = 4; #10;
        shift_val = 7; #10;

        // Let's shift a solid block to see the top pad with 0s
        data_in = 8'b11111111;
        shift_val = 3; #10;
        shift_val = 5; #10;

        // --- random tests ---
        // Throw completely random data and shift amounts at it
        for (i = 0; i < 10; i = i + 1) begin
            data_in = $random;
            shift_val = $random % 8; // Restrict shift amount between 0 and 7
            #10;
        end

        $display("done.");
        $finish;
    end

endmodule