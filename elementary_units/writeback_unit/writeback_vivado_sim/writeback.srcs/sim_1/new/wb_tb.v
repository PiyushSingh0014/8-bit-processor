`timescale 1ns / 1ps

module tb_writeback;

    reg  [31:0] instruct_in;
    reg  [7:0]  data_in;
    wire [7:0]  data_out;
    wire [4:0]  reg_addr;
    wire [7:0]  mem_addr;

    // Instantiate the Writeback Unit
    writeback uut (
        .instruct_in(instruct_in),
        .data_in(data_in),
        .data_out(data_out),
        .reg_addr(reg_addr),
        .mem_addr(mem_addr)
    );

    initial begin
        $dumpfile("waves.vcd");
        $dumpvars;

        // --- TEST 1: Register Write (Opcode 000010) ---
        // Opcode: 000010
        // Reg Dest [15:11]: 01010 (Reg 10)
        // Instruct: 0000_1000_0000_0000_0101_0000_0000_0000 -> 08005000
        instruct_in = 32'h08005000;
        data_in = 8'hFF;
        #10;
        $display("--- Opcode 000010 (Register Write) ---");
        $display("Data Out: %h", data_out);
        $display("Reg Addr: %b (Expected: 01010)", reg_addr);
        $display("Mem Addr: %b (Expected: xxxxxxxx)\n", mem_addr);

        // --- TEST 2: Memory Write (Opcode 010000) ---
        // Opcode: 010000
        // Mem Dest [7:0]: 10101010 (Mem Addr AA)
        // Instruct: 0100_0000_0000_0000_0000_0000_1010_1010 -> 400000AA
        instruct_in = 32'h400000AA;
        data_in = 8'h42;
        #10;
        $display("--- Opcode 010000 (Memory Write) ---");
        $display("Data Out: %h", data_out);
        $display("Reg Addr: %b (Expected: xxxxx)", reg_addr);
        $display("Mem Addr: %b (Expected: 10101010)\n", mem_addr);

        // --- TEST 3: Invalid Opcode (111111) ---
        instruct_in = 32'hFC000000;
        data_in = 8'h00;
        #10;
        $display("--- Opcode 111111 (Invalid) ---");
        $display("Reg Addr: %b (Expected: xxxxx)", reg_addr);
        $display("Mem Addr: %b (Expected: xxxxxxxx)\n", mem_addr);

        $finish;
    end

endmodule