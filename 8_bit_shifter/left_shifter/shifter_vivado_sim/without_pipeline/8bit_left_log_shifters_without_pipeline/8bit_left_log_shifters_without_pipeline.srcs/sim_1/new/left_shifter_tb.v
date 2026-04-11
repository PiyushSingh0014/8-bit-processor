`timescale 1ns / 1ps

module tb_shifter;

    reg [7:0] data_in;
    reg [2:0] shift_val;
    wire [7:0] data_out;
    integer i;

    // instantiate the dut
    left_log_shifter_8bit uut (
        .in(data_in),
        .shift(shift_val),
        .out(data_out)
    );

    initial begin
        $dumpfile("waves.vcd");
        $dumpvars;

        // Monitor in binary so we can actually see the bits shifting
        // Note: we use an 8-bit mask ( & 8'hFF ) on the expected math to prevent Verilog from expanding it
        $monitor("t=%0t | in: %b | shift: %d | out: %b (Exp: %b)", 
                 $time, data_in, shift_val, data_out, ((data_in << shift_val) & 8'hFF));

        // --- directed tests ---
        // Let's slide a single '1' across the board
        data_in = 8'b00000001;
        
        shift_val = 0; #10;
        shift_val = 1; #10;
        shift_val = 2; #10;
        shift_val = 4; #10;
        shift_val = 7; #10;

        // Let's shift a pattern to see the backfill zeros
        data_in = 8'b11111111;
        shift_val = 3; #10;
        shift_val = 5; #10;

        // --- random tests ---
        for (i = 0; i < 10; i = i + 1) begin
            data_in = $random;
            shift_val = $random % 8; // shift amount between 0 and 7
            #10;
        end

        $display("done.");
        $finish;
    end

endmodule