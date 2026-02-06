module tb_cla_structural_pipelined;

    reg clk, rst;
    reg [7:0] A, B;
    reg Cin;
    wire [7:0] Sum;
    wire Cout;

    cla_structural_pipelined uut (
        .clk(clk), .rst(rst),
        .A(A), .B(B), .Cin(Cin),
        .Sum(Sum), .Cout(Cout)
    );

    always #5 clk = ~clk;

    initial begin
       
        $shm_open("waves_pipe.shm");
        $shm_probe("AS");


        clk = 0; rst = 1; A = 0; B = 0; Cin = 0;
       
        $display("--- Starting Pipelined Simulation ---");
       
        #15;
        rst = 0;

        @(posedge clk);
        A = 8'd10; B = 8'd20; Cin = 0;

        @(posedge clk);
        A = 8'd50; B = 8'd50; Cin = 0;

        @(posedge clk);
        A = 8'd255; B = 8'd1; Cin = 0;

        @(posedge clk);
        A = 8'd10; B = 8'd10; Cin = 1;

        check_result(10, 20, 0, Sum, Cout);
       
        @(posedge clk); #1; 
        check_result(50, 50, 0, Sum, Cout);
       
        @(posedge clk); #1; 
        check_result(255, 1, 0, Sum, Cout);
       
        @(posedge clk); #1;
        check_result(10, 10, 1, Sum, Cout);

        #20;
        $display("--- Simulation Finished ---");
        $stop;
    end

    task check_result;
        input [7:0] in_a, in_b;
        input       in_cin;
        input [7:0] dut_sum;
        input       dut_cout;
        reg [8:0] exp;
        begin
            exp = in_a + in_b + in_cin;
            if (dut_sum === exp[7:0] && dut_cout === exp[8])
                $display("[PASS] %d + %d + %d = %d (Cout=%b)", in_a, in_b, in_cin, dut_sum, dut_cout);
            else
                $display("[FAIL] %d + %d + %d. Exp %d, Got %d", in_a, in_b, in_cin, exp[7:0], dut_sum);
        end
    endtask

endmodule


