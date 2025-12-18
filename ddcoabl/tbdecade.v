`timescale 1ns / 1ps
module tb_7seg();
    reg clk, pr, clr;
    wire [3:0] bcd;
    wire [6:0] seg;

    decade_counter cnt (.clk(clk), .pr(pr), .clr_in(clr), .q(bcd));
    decoder_7seg dec (.bcd(bcd), .seg(seg));

    always #5000 clk = ~clk;

    initial begin
        clk = 0; pr = 1; clr = 1;
        $display("%-10s | %-4s | %-7s | %-s", "Time", "BCD", "abcdefg", "Display");
        $display("----------------------------------------------");
        clr = 0; #100 clr = 1;
        
        repeat (11) begin
            @(posedge clk); #100;
            $display("%-10d | %d    | %b | Digit %d", $time, bcd, seg, bcd);
        end
        $finish;
    end
endmodule