module tb_non_pipe;


    reg [7:0] dividend;
    reg [7:0] divisor;

    wire [7:0] quotient;
    wire [7:0] remainder;

    non_restoring_div_comb uut (
        .dividend(dividend),
        .divisor(divisor),
        .quotient(quotient),
        .remainder(remainder)
    );

    initial begin
        $dumpfile("div_comb.vcd");
        $dumpvars(0, tb_non_pipe);

        $display("=========================================================");
        $display("   TESTBENCH: 8-bit Non-Restoring Divider (Combinational)");
        $display("=========================================================");
        $display(" Time | Dividend / Divisor | Expected (Q, R) | Actual (Q, R)");
        $display("------+--------------------+-----------------+--------------");

        // case1 
        dividend = 100; divisor = 10;
        #10; // Wait 10ns for logic to settle
        check_result(100, 10, 10, 0);

        // --- TEST CASE 2 ---
        dividend = 255; divisor = 5;
        #10;
        check_result(255, 5, 51, 0);

        // --- TEST CASE 3 ---
        dividend = 128; divisor = 3;
        #10;
        check_result(128, 3, 42, 2);

        // --- TEST CASE 4 ---
        dividend = 50; divisor = 7;
        #10;
        check_result(50, 7, 7, 1);

        // --- TEST CASE 5 ---
        dividend = 15; divisor = 4;
        #10;
        check_result(15, 4, 3, 3);
       
        $display("=========================================================");
        $finish;
    end

    // Task to verify results automatically
    task check_result;
        input [7:0] div_in, dvr_in;
        input [7:0] exp_q, exp_r;
        begin
            if (quotient === exp_q && remainder === exp_r) begin
                 $display(" %4t |   %3d    /   %3d    |   (%3d, %3d)    |   (%3d, %3d)  [PASS]",
                          $time, div_in, dvr_in, exp_q, exp_r, quotient, remainder);
            end else begin
                 $display(" %4t |   %3d    /   %3d    |   (%3d, %3d)    |   (%3d, %3d)  [FAIL] <---",
                          $time, div_in, dvr_in, exp_q, exp_r, quotient, remainder);
            end
        end
    endtask

endmodule

