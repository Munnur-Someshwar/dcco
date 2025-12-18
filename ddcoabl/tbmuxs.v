`timescale 1ns / 1ps

module tb_full_subtractor;

    // Inputs
    reg a;
    reg b;
    reg bin;

    // Outputs
    wire diff;
    wire bout;

    // Instantiate the Unit Under Test (UUT)
    full_subtractor uut (
        .a(a),
        .b(b),
        .bin(bin),
        .diff(diff),
        .bout(bout)
    );

    initial begin
        // Waveform dumping (optional)
        $dumpfile("dump_sub.vcd");
        $dumpvars(0, tb_full_subtractor);

        // Header
        $display("Time | A B Bin | Diff Bout");
        $display("---------------------------");

        // Test all combinations
        // Note: Logic is A - B - Bin
        {a, b, bin} = 3'b000; #10; $display("%4t | %b %b %b   |   %b    %b", $time, a, b, bin, diff, bout);
        {a, b, bin} = 3'b001; #10; $display("%4t | %b %b %b   |   %b    %b", $time, a, b, bin, diff, bout);
        {a, b, bin} = 3'b010; #10; $display("%4t | %b %b %b   |   %b    %b", $time, a, b, bin, diff, bout);
        {a, b, bin} = 3'b011; #10; $display("%4t | %b %b %b   |   %b    %b", $time, a, b, bin, diff, bout);
        {a, b, bin} = 3'b100; #10; $display("%4t | %b %b %b   |   %b    %b", $time, a, b, bin, diff, bout);
        {a, b, bin} = 3'b101; #10; $display("%4t | %b %b %b   |   %b    %b", $time, a, b, bin, diff, bout);
        {a, b, bin} = 3'b110; #10; $display("%4t | %b %b %b   |   %b    %b", $time, a, b, bin, diff, bout);
        {a, b, bin} = 3'b111; #10; $display("%4t | %b %b %b   |   %b    %b", $time, a, b, bin, diff, bout);

        $finish;
    end
endmodule