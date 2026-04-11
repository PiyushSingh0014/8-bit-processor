`timescale 1ns / 1ps

module tb_divider_pipe;

    reg clk;
    reg [7:0] divnd, divsr;
    wire [7:0] q, r;

    // dut
    non_restoring_divider_8bit_pipelined uut (
        .clk(clk),
        .Dividend(divnd),
        .Divisor(divsr),
        .Quotient(q),
        .Remainder(r)
    );

    // standard lazy clk gen
    initial clk = 0;
    always #5 clk = ~clk; 

    initial begin
        $dumpfile("waves.vcd");
        $dumpvars;

        // init
        divnd = 0; divsr = 1;
        #27; // weird offset so inputs don't change exactly on clock edges

        // push tests into the pipe back-to-back
        @(posedge clk) begin divnd = 100; divsr = 3;  end 
        @(posedge clk) begin divnd = 42;  divsr = 10; end
        @(posedge clk) begin divnd = 255; divsr = 2;  end
        
        // pipe is 9 stages deep. we just burned 3 cycles pushing data in,
        // so wait 6 more cycles for the first result to pop out.
        repeat(6) @(posedge clk);

        // read them out as they stream out
        @(posedge clk) #1 $display("t=%0t | 100/3 -> q:%d r:%d", $time, q, r);
        @(posedge clk) #1 $display("t=%0t | 42/10 -> q:%d r:%d", $time, q, r);
        @(posedge clk) #1 $display("t=%0t | 255/2 -> q:%d r:%d", $time, q, r);

        // throw a few randoms in just to check waveform
        repeat(5) begin
            @(posedge clk);
            divnd = $random;
            divsr = $random % 100 + 1; // +1 to prevent div by zero
        end
        
        // flush pipe
        repeat(10) @(posedge clk);

        $display("done.");
        $finish;
    end

endmodule