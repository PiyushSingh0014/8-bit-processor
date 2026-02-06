module tb_divider;

    reg clk;
    reg rst_n;
    reg [7:0] dividend;
    reg [7:0] divisor;

    wire [7:0] quotient;
    wire [7:0] remainder;

    non_restoring_div_pipe uut (
        .clk(clk),
        .rst_n(rst_n),
        .dividend(dividend),
        .divisor(divisor),
        .quotient(quotient),
        .remainder(remainder)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst_n = 0;      
        dividend = 0;
        divisor = 1;    

        $display("=================================================================");
        $display("   TESTBENCH: 8-bit Non-Restoring Divider (8-Stage Pipeline)     ");
        $display("=================================================================");
        $display("Time  | Input (Div / Dvr)  | Output (Q, R)      | Note");
        $display("------+--------------------+--------------------+----------------");

       
        #15 rst_n = 1;  

        @(posedge clk);
        dividend = 100; divisor = 10;
        #1; 
        $display("%4t  |   %3d   /   %3d    |   (Wait...)        | Input 1 Fed", $time, dividend, divisor);


        @(posedge clk);
        dividend = 255; divisor = 5;
        #1;
        $display("%4t  |   %3d   /   %3d    |   (Wait...)        | Input 2 Fed", $time, dividend, divisor);

        @(posedge clk);
        dividend = 128; divisor = 3;
        #1;
        $display("%4t  |   %3d   /   %3d    |   (Wait...)        | Input 3 Fed", $time, dividend, divisor);

        @(posedge clk);
        dividend = 50; divisor = 7;
        #1;
        $display("%4t  |   %3d   /   %3d    |   (Wait...)        | Input 4 Fed", $time, dividend, divisor);

        @(posedge clk);
        dividend = 15; divisor = 4;
        #1;
        $display("%4t  |   %3d   /   %3d    |   (Wait...)        | Input 5 Fed", $time, dividend, divisor);

        @(posedge clk);
        dividend = 0; divisor = 1;
        $display("%4t  |   ---   /   ---    |   (Wait...)        | Inputs Done", $time);

       
        repeat(3) @(posedge clk);

        $display("-----------------------------------------------------------------");
        $display("Reading Results...");

        @(posedge clk); #1;
        $display("%4t  |   ---   /   ---    |   Q=%3d, R=%3d     | Expect: 10, 0", $time, quotient, remainder);

        @(posedge clk); #1;
        $display("%4t  |   ---   /   ---    |   Q=%3d, R=%3d     | Expect: 51, 0", $time, quotient, remainder);

        @(posedge clk); #1;
        $display("%4t  |   ---   /   ---    |   Q=%3d, R=%3d     | Expect: 42, 2", $time, quotient, remainder);

        @(posedge clk); #1;
        $display("%4t  |   ---   /   ---    |   Q=%3d, R=%3d     | Expect: 7, 1", $time, quotient, remainder);

        @(posedge clk); #1;
        $display("%4t  |   ---   /   ---    |   Q=%3d, R=%3d     | Expect: 3, 3", $time, quotient, remainder);

        $display("=================================================================");

        #20 $finish;
    end

endmodule

