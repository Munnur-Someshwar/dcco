`timescale 1ns / 1ps

module tb_counter();
    reg clk, pr, clr;
    wire [2:0] count;

    // Instantiate Counter
    sync_up_counter uut ( .clk(clk), .pr(pr), .clr(clr), .count(count) );

    // Clock with 10ms period (5ms half-period)
    always #5000000 clk = ~clk; 

    initial begin
        clk = 0; pr = 1; clr = 1;
        
        $display("%-10s | %-7s | %-8s | %-s", "Time", "Decimal", "QC QB QA", "State");
        $display("---------------------------------------------------------");

        // Initial Asynchronous Reset to 0
        clr = 0; #100 clr = 1;
        $display("%-10d |    %d    |  %b  %b  %b  | INITIAL", $time, count, count[2], count[1], count[0]);

        // Run for 8 clock cycles
        repeat (8) begin
            @(posedge clk); 
            #100; // Small delay to let binary bits settle
            $display("%-10d |    %d    |  %b  %b  %b  | Up Count", 
                     $time, count, count[2], count[1], count[0]);
        end

        $finish;
    end
endmodule