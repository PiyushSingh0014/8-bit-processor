`timescale 1ns / 1ps

module tb_simple_cla;

    // 1. Declare signals
    reg [7:0] A;
    reg [7:0] B;
    reg Cin;

    wire [7:0] Sum;
    wire Cout;

    // 2. Instantiate the design (Unit Under Test)
    recursive_doubling_cla_8bit_mux uut (
        .A(A),
        .B(B),
        .Cin(Cin),
        .Sum(Sum),
        .Cout(Cout)
    );

    // 3. Apply test vectors manually
    initial begin
        // Standard commands to generate a waveform file (for EDA Playground/ModelSim)
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_simple_cla);

        // Print to console whenever an input or output changes
        $monitor("Time: %0t | A = %3d, B = %3d, Cin = %b --> Sum = %3d, Cout = %b", 
                 $time, A, B, Cin, Sum, Cout);

        // Test 1: Start with everything zero
        A = 8'd0; B = 8'd0; Cin = 1'b0;
        #10; 

        // Test 2: Simple addition
        A = 8'd10; B = 8'd25; Cin = 1'b0;
        #10; 

        // Test 3: Same addition, but with a carry-in
        A = 8'd10; B = 8'd25; Cin = 1'b1;
        #10; 

        // Test 4: Check if Carry-Out works (255 + 1)
        A = 8'd255; B = 8'd1; Cin = 1'b0;
        #10; 

        // Test 5: Check alternating bits (170 + 85 = 255)
        A = 8'b10101010; B = 8'b01010101; Cin = 1'b0;
        #10; 

        // Test 6: Check full carry propagation all the way through
        A = 8'b11111111; B = 8'b11111111; Cin = 1'b1;
        #20; 

        $display("Simulation done.");
        $finish; // Stop the simulation
    end

endmodule