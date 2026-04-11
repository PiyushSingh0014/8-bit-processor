`timescale 1ns / 1ps

module tb_decode;

    reg  [31:0] instruct_in;
    reg  [7:0]  regA;
    reg  [7:0]  regB;
    
    wire [4:0]  read_addr1;
    wire [4:0]  read_addr2;
    wire [7:0]  A;
    wire [7:0]  B;

    // Instantiate the Decode Unit
    decode uut (
        .instruct_in(instruct_in),
        .regA(regA),
        .regB(regB),
        .read_addr1(read_addr1),
        .read_addr2(read_addr2),
        .A(A),
        .B(B)
    );

    initial begin
        $dumpfile("waves.vcd");
        $dumpvars;

        // --- TEST 1: Valid Opcode (000100) ---
        // Opcode [31:26] = 000100
        // Rs     [25:21] = 00010 (Reg 2)
        // Rt     [20:16] = 00101 (Reg 5)
        // Rest   [15:0]  = 0000_0000_0000_0000
        // Binary: 0001_0000_0100_0101_0000_0000_0000_0000 -> Hex: 10450000
        
        instruct_in = 32'h10450000;
        
        // Simulate what the Register file WOULD output based on those addresses
        regA = 8'hAA; // Fake data inside Reg 2
        regB = 8'hBB; // Fake data inside Reg 5
        #10;
        
        $display("--- Test 1 (Valid Opcode 000100) ---");
        $display("Extracted Address 1: %d (Expected: 2)", read_addr1);
        $display("Extracted Address 2: %d (Expected: 5)", read_addr2);
        $display("Operand A: %h (Expected: AA)", A);
        $display("Operand B: %h (Expected: BB)\n", B);

        // --- TEST 2: Another Valid Opcode (010000) ---
        // Opcode [31:26] = 010000
        // Rs     [25:21] = 01010 (Reg 10)
        // Rt     [20:16] = 01111 (Reg 15)
        // Binary: 0100_0001_0100_1111_0000_0000_0000_0000 -> Hex: 414F0000
        
        instruct_in = 32'h414F0000;
        regA = 8'h12; 
        regB = 8'h34; 
        #10;
        
        $display("--- Test 2 (Valid Opcode 010000) ---");
        $display("Extracted Address 1: %d (Expected: 10)", read_addr1);
        $display("Extracted Address 2: %d (Expected: 15)", read_addr2);
        $display("Operand A: %h (Expected: 12)", A);
        $display("Operand B: %h (Expected: 34)\n", B);

        // --- TEST 3: Invalid Opcode (111111) ---
        // Should trigger the 'else' block and output zeros
        instruct_in = 32'hFC000000; 
        regA = 8'h99; 
        regB = 8'h88; 
        #10;
        
        $display("--- Test 3 (Invalid Opcode) ---");
        $display("Operand A: %h (Expected: 00)", A);
        $display("Operand B: %h (Expected: 00)", B);

        $finish;
    end

endmodule
