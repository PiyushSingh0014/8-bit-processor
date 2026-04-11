module tb_processor_top;
    reg clk;
    reg reset;
    reg load_en;
    reg [31:0] load_inst;

    processor_top uut (
        .clk(clk), .reset(reset),
        .load_en(load_en), .load_inst(load_inst)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0; reset = 1; load_en = 0; load_inst = 0;
        #10 reset = 0;
       
        // --- PHASE 1: LOAD INSTRUCTIONS ---
        load_en = 1;
        load_inst = 32'h00200001; #10; // MOV R1, #01 (A)
        load_inst = 32'h00400002; #10; // MOV R2, #02 (B)
        load_inst = 32'h00600004; #10; // MOV R3, #04 (C)
        load_inst = 32'h00800008; #10; // MOV R4, #08 (D)
        load_inst = 32'h00A00010; #10; // MOV R5, #10 (E)
        load_inst = 32'h00C00020; #10; // MOV R6, #20 (F)
        load_inst = 32'h28070022; #10; // XOR R7, R1, R2
        load_inst = 32'h28080064; #10; // XOR R8, R3, R4
        load_inst = 32'h280900A6; #10; // XOR R9, R5, R6
        load_inst = 32'h240A00E8; #10; // OR R10, R7, R8
        load_inst = 32'h240B0149; #10; // OR R11, R10, R9
        load_inst = 32'h380C000B; #10; // NOT R12, R11
       
        // --- PHASE 2: RUN PROCESSOR ---
        load_en = 0;
        reset = 1; #10; // Reset PC to 0 to start execution
        reset = 0;
       
        // Let processor run for 15 clock cycles to finish all instructions
        #150;
       
        $finish;
    end
endmodule
