module tb_cla_structural_non_pipelined;

    reg [7:0] A;
    reg [7:0] B;
    reg Cin;

    wire [7:0] Sum;
    wire Cout;

    integer i;

    cla_structural_non_pipelined uut (
        .A(A),
        .B(B),
        .Cin(Cin),
        .Sum(Sum),
        .Cout(Cout)
    );

    initial begin
     
        $shm_open("waves.shm"); 
        $shm_probe("AS");       

        A = 0; B = 0; Cin = 0;

        $display("--- Starting MUX-Based CLA Simulation ---");
        $monitor("T=%0t | A=%d B=%d Cin=%b | Sum=%d Cout=%b", $time, A, B, Cin, Sum, Cout);

        #10;

        A = 8'd5; B = 8'd10; Cin = 1'b0;
        #10;
        check_result(5, 10, 0, Sum, Cout);

        A = 8'd255; B = 8'd1; Cin = 1'b0;
        #10;
        check_result(255, 1, 0, Sum, Cout);

        A = 8'd10; B = 8'd10; Cin = 1'b1;
        #10;
        check_result(10, 10, 1, Sum, Cout);

        A = 8'd123; B = 8'd45; Cin = 1'b1;
        #10;
        check_result(123, 45, 1, Sum, Cout);

        $display("--- Simulation Finished ---");


        $stop;
    end

    task check_result;
        input [7:0] in_a;
        input [7:0] in_b;
        input       in_cin;
        input [7:0] dut_sum;
        input       dut_cout;
       
        reg [8:0] expected;
        begin
            expected = in_a + in_b + in_cin;
           
       
            if (dut_sum === expected[7:0] && dut_cout === expected[8]) begin

            end else begin
                $display("   [FAIL] Expected %d (Cout=%b), Got %d (Cout=%b)",
                         expected[7:0], expected[8], dut_sum, dut_cout);
            end
        end
    endtask

endmodule
