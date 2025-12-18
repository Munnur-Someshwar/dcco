`timescale 1ns / 1ps
module tb_ring();
    reg clk, init;
    wire [3:0] q;

    ring_counter uut (clk, init, q);

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        
        // Step 1: Initialize the ring to 1000
        init = 0; #10; init = 1; 

        $display("Time | Parallel Output (Q3 Q2 Q1 Q0) | State");
        $display("----------------------------------------------");
        $display("%-4d |           %b           | INITIAL", $time, q);

        // Step 2: Run for 6 clock cycles to see rotation
        repeat (6) begin
            @(posedge clk); #1;
            $display("%-4d |           %b           | Rotating", $time, q);
        end

        $finish;
    end
endmodule