`timescale 1ns / 1ps

module tb_full_adder;

    // Inputs (Reg because we assign values to them)
    reg a;
    reg b;
    reg cin;

    // Outputs (Wire because we monitor them)
    wire sum;
    wire cout;

    // Instantiate the Unit Under Test (UUT)
    full_adder uut (
        .a(a),
        .b(b),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );

    initial begin
        // For waveform display (optional, depending on tool)
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_full_adder);

        // Header for text output
        $display("Time | A B Cin | Sum Cout");
        $display("--------------------------");

        // Test all combinations (000 to 111)
        {a, b, cin} = 3'b000; #10; $display("%4t | %b %b %b   |  %b   %b", $time, a, b, cin, sum, cout);
        {a, b, cin} = 3'b001; #10; $display("%4t | %b %b %b   |  %b   %b", $time, a, b, cin, sum, cout);
        {a, b, cin} = 3'b010; #10; $display("%4t | %b %b %b   |  %b   %b", $time, a, b, cin, sum, cout);
        {a, b, cin} = 3'b011; #10; $display("%4t | %b %b %b   |  %b   %b", $time, a, b, cin, sum, cout);
        {a, b, cin} = 3'b100; #10; $display("%4t | %b %b %b   |  %b   %b", $time, a, b, cin, sum, cout);
        {a, b, cin} = 3'b101; #10; $display("%4t | %b %b %b   |  %b   %b", $time, a, b, cin, sum, cout);
        {a, b, cin} = 3'b110; #10; $display("%4t | %b %b %b   |  %b   %b", $time, a, b, cin, sum, cout);
        {a, b, cin} = 3'b111; #10; $display("%4t | %b %b %b   |  %b   %b", $time, a, b, cin, sum, cout);

        $finish;
    end
endmodule