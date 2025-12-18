`timescale 1ns / 1ps

module tb_ha_nand;
    reg a, b;
    wire sum, carry;

    half_adder_nand uut (
        .a(a), .b(b),
        .sum(sum), .carry(carry)
    );

    initial begin
        $display("A B | Sum Carry");
        $display("----------");
        
        a = 0; b = 0; #10; $display("%b %b |  %b     %b", a, b, sum, carry);
        a = 0; b = 1; #10; $display("%b %b |  %b     %b", a, b, sum, carry);
        a = 1; b = 0; #10; $display("%b %b |  %b     %b", a, b, sum, carry);
        a = 1; b = 1; #10; $display("%b %b |  %b     %b", a, b, sum, carry);
        
        $finish;
    end
endmodule