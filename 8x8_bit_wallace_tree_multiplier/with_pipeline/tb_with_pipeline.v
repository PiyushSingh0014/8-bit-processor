

module tb_with_pipeline;

    // Inputs
    reg clk;
    reg rst;
    reg [7:0] A;
    reg [7:0] B;

    // Outputs
    wire [15:0] Product;

    // Instantiate Unit Under Test (UUT)
    // NOTE: Ensure your design module is named 'wallace_with_pipeline'
    // If you named it 'wallace_8x8_pipe', change the name below to match.
    wallace_with_pipeline uut (
        .clk(clk),
        .rst(rst),
        .A(A),
        .B(B),
        .Product(Product)
    );

    // Clock Generation: 10ns period
    always #5 clk = ~clk;

    // --- WAVEFORM GENERATION (Cadence Specific) ---
    initial begin
        $shm_open("waves_pipe.shm"); // Different folder name for pipeline waves
        $shm_probe("AS");            // Record all signals
    end

    // --- STIMULUS ---
    initial begin
        $display("-----------------------------------------------------");
        $display("            PIPELINED WALLACE TREE TEST              ");
        $display("             (Latency = 3 Clock Cycles)              ");
        $display("-----------------------------------------------------");

        // Initialize
        clk = 0;
        rst = 1; // Assert Reset
        A = 0; B = 0;

        // Apply Reset
        #15;
        rst = 0; // Release Reset
        $display("Time=%0t: Reset Released", $time);

        // --- CYCLE 1 Input ---
        @(posedge clk);
        A = 8'd10; B = 8'd10;
        $display("Time=%0t: Input A=10, B=10 [Result expected @ Cycle 4]", $time);

        // --- CYCLE 2 Input ---
        @(posedge clk);
        A = 8'd20; B = 8'd5;
        $display("Time=%0t: Input A=20, B=5  [Result expected @ Cycle 5]", $time);

        // --- CYCLE 3 Input ---
        @(posedge clk);
        A = 8'd2; B = 8'd3;
        $display("Time=%0t: Input A=2,  B=3  [Result expected @ Cycle 6]", $time);

        // --- CYCLE 4 (Check Output for Cycle 1) ---
        @(posedge clk);
        #1; // Small delay to read stable output
        $display("Time=%0t: Output=%d (Expected 100)", $time, Product);

        // --- CYCLE 5 (Check Output for Cycle 2) ---
        @(posedge clk);
        #1;
        $display("Time=%0t: Output=%d (Expected 100)", $time, Product);

        // --- CYCLE 6 (Check Output for Cycle 3) ---
        @(posedge clk);
        #1;
        $display("Time=%0t: Output=%d (Expected 6)", $time, Product);

        // End
        #20;
        $display("-----------------------------------------------------");
        $stop;
    end

endmodule

