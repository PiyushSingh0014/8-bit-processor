module tb_without_pipeline;
    reg [7:0] A, B;
    wire [15:0] Product;
    reg [15:0] Expected;

    // Instantiate Unit Under Test (UUT)
    wallace_without_pipeline uut(
        .A(A),
        .B(B),
        .Product(Product)
    );

	initial begin 
	     $dumpfile("waveform_comb.vcd");
	     $dumpvars(0,tb_without_pipeline);
	end

    initial begin
        $display("--- Combinational Wallace Tree Test ---");
        $monitor("Time=%0t | A=%d B=%d | Product=%d | Expected=%d",
                 $time, A, B, Product, Expected);

        // Test Case 1
        A = 8'd5; B = 8'd6;
        Expected = A * B;
        #10;
       
        // Test Case 2
        A = 8'd255; B = 8'd255;
        Expected = A * B;
        #10;
       
        // Test Case 3
        A = 8'd123; B = 8'd45;
        Expected = A * B;
        #10;

        $stop;
    end
endmodule
