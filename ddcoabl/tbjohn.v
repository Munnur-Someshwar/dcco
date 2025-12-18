`timescale 1ns / 1ps
module tb_johnson();
    reg clk, clr;
    wire [3:0] q;

    johnson_counter uut (clk, clr, q);

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        
        // Reset the counter to 0000
        clr = 0; #10; clr = 1; 

        $display("Time | Parallel Output (Q3 Q2 Q1 Q0) | State Description");
        $display("----------------------------------------------------------");

        // Run for 10 clock cycles
        repeat (10) begin
            @(posedge clk); #1;
            $display("%-4d |           %b           | %s", 
                     $time, q, (q == 4'b1111) ? "All Ones" : (q == 4'b0000) ? "All Zeros" : "Shifting");
        end

        $finish;
    end
endmodule