`timescale 1ns / 1ps

module tb_fetch;

    reg clk;
    reg reset;
    reg [31:0] tb_instruction;
    reg [5:0] inspect_addr;
    
    wire [31:0] inspect_data;
    wire [5:0] current_pc;

    // Instantiate the Fetch Unit
    fetch uut (
        .clk(clk),
        .reset(reset),
        .tb_instruction(tb_instruction),
        .inspect_addr(inspect_addr),
        .inspect_data(inspect_data),
        .current_pc(current_pc)
    );

    // Clock generation (10ns period)
    initial clk = 0;
    always #5 clk = ~clk;

    integer i;

    initial begin
        // Initialize
        reset = 1;
        tb_instruction = 0;
        inspect_addr = 0;

        // Reset the counter
        #15 reset = 0;

        // --- LOADING PHASE ---
        // Send 64 instructions, one per cycle
        $display("Starting Loading Phase...");
        for (i = 0; i < 64; i = i + 1) begin
            @(posedge clk);
            // Example: instruction is just the address shifted or patterned
            tb_instruction = (i * 32'h1111_1111); 
        end

        // --- INSPECTION PHASE ---
        // Now that memory is full, let's look at specific addresses
        #20;
        $display("Starting Inspection Phase...");
        
        inspect_addr = 6'd0;  #10;
        $display("Address: %d | Stored Instruction: %h", inspect_addr, inspect_data);
        
        inspect_addr = 6'd10; #10;
        $display("Address: %d | Stored Instruction: %h", inspect_addr, inspect_data);
        
        inspect_addr = 6'd63; #10;
        $display("Address: %d | Stored Instruction: %h", inspect_addr, inspect_data);

        #50;
        $finish;
    end

endmodule