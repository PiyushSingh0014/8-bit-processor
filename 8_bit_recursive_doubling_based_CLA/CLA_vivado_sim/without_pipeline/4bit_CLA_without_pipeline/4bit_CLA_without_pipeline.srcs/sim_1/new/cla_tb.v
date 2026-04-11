`timescale 1ns / 1ps

module tb_cla_4bit;

    reg [3:0] A, B;
    reg Cin;
    wire [3:0] Sum;
    wire Cout;

    // instantiate the design
    cla_4bit_rd uut (
        .A(A), 
        .B(B), 
        .Cin(Cin), 
        .Sum(Sum), 
        .Cout(Cout)
    );

    initial begin
        // setup waveforms if running in standard simulators
        $dumpfile("waves.vcd");
        $dumpvars(0, tb_cla_4bit);

        // monitor changes
        $monitor("time=%0t | A=%d B=%d Cin=%b | Sum=%d Cout=%b", 
                 $time, A, B, Cin, Sum, Cout);

        // test cases
        A = 0; B = 0; Cin = 0;
        #10;
        
        A = 4; B = 3; Cin = 0; // 4+3 = 7
        #10;
        
        A = 4; B = 3; Cin = 1; // 4+3+1 = 8
        #10;
        
        A = 15; B = 1; Cin = 0; // 15+1 = 16 (Sum=0, Cout=1)
        #10;
        
        A = 10; B = 5; Cin = 0; // 10+5 = 15
        #10;
        
        A = 15; B = 15; Cin = 1; // max values: 15+15+1 = 31 (Sum=15, Cout=1)
        #10;

        $display("done testing.");
        $finish;
    end

endmodule