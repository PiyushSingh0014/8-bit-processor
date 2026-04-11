module shifter_pipelined(clk, a, sel, dir, out);
    input clk;
    input [7:0] a;
    input [2:0] sel;
    input dir;
    output reg [7:0] out;

    reg [7:0] s1_data;
    reg [7:0] s2_data;
    reg [2:0] s1_sel, s2_sel;
    reg s1_dir, s2_dir;

    always @(posedge clk) begin
        s1_sel <= sel;
        s1_dir <= dir;
        if (sel[2])
            s1_data <= dir ? {a[3:0], 4'b0} : {4'b0, a[7:4]};
        else
            s1_data <= a;
    end

    always @(posedge clk) begin
        s2_sel <= s1_sel;
        s2_dir <= s1_dir;
        if (s1_sel[1])
            s2_data <= s1_dir ? {s1_data[5:0], 2'b0} : {2'b0, s1_data[7:2]};
        else
            s2_data <= s1_data;
    end

    always @(posedge clk) begin
        if (s2_sel[0])
            out <= s2_dir ? {s2_data[6:0], 1'b0} : {1'b0, s2_data[7:1]};
        else
            out <= s2_data;
    end
endmodule