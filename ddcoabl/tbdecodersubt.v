`timescale 1ns / 1ps

module tb_decoder_fs;
    reg a, b, bin;
    wire diff, bout;

    full_subtractor_decoder uut (
        .a(a), .b(b), .bin(bin),
        .diff(diff), .bout(bout)
    );

    initial begin
        $display("A B Bin | Diff Bout");
        $display("-----------");
        
        {a, b, bin} = 3'b000; #10; $display("%b %b %b   |   %b    %b", a, b, bin, diff, bout);
        {a, b, bin} = 3'b001; #10; $display("%b %b %b   |   %b    %b", a, b, bin, diff, bout);
        {a, b, bin} = 3'b010; #10; $display("%b %b %b   |   %b    %b", a, b, bin, diff, bout);
        {a, b, bin} = 3'b011; #10; $display("%b %b %b   |   %b    %b", a, b, bin, diff, bout);
        {a, b, bin} = 3'b100; #10; $display("%b %b %b   |   %b    %b", a, b, bin, diff, bout);
        {a, b, bin} = 3'b101; #10; $display("%b %b %b   |   %b    %b", a, b, bin, diff, bout);
        {a, b, bin} = 3'b110; #10; $display("%b %b %b   |   %b    %b", a, b, bin, diff, bout);
        {a, b, bin} = 3'b111; #10; $display("%b %b %b   |   %b    %b", a, b, bin, diff, bout);
        
        $finish;
    end
endmodule