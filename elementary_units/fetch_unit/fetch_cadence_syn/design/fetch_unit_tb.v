

module tb_Fetch_Unit;
    // Inputs
    reg clk;
    reg reset;
    reg load_en;
    reg [31:0] tb_instr_in;
    reg [5:0] read_addr;

    // Outputs
    wire [31:0] instr_out;

    // Instantiate the Unit Under Test (UUT)
    Fetch_Unit uut (
        .clk(clk),
        .reset(reset),
        .load_en(load_en),
        .tb_instr_in(tb_instr_in),
        .read_addr(read_addr),
        .instr_out(instr_out)
    );

    // Clock generation (10ns period)
    always #5 clk = ~clk;

    initial begin
        // Initialize Inputs
        clk = 0;
        reset = 1;
        load_en = 0;
        tb_instr_in = 32'd0;
        read_addr = 6'd0;

        // Wait 20 ns for reset
        #20;
        reset = 0;

        // Load first instruction manually
        load_en = 1;
        tb_instr_in = 32'hAAAA_BBBB;
        #10;
       
        // Load second instruction manually
        tb_instr_in = 32'h1111_2222;
        #10;
       
        // Stop loading
        load_en = 0;
       
        // Read from address 0
        read_addr = 6'd0;
        #10;
       
        // Read from address 1
        read_addr = 6'd1;
        #10;

        $finish;
    end
endmodule
