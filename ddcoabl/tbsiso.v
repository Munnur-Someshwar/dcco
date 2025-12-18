`timescale 1ns / 1ps
module tb_siso_sipo();
    reg clk, pr, clr, serial_in;
    wire [3:0] q_parallel;
    wire q_serial;

    siso_sipo_reg uut (clk, pr, clr, serial_in, q_parallel, q_serial);

    // Clock period of 10ns
    always #5 clk = ~clk;

    initial begin
        clk = 0; pr = 1; clr = 0; serial_in = 0;
        #10 clr = 1; // Release reset at time 10

        $display("Time | Serial In | Parallel (Q3 Q2 Q1 Q0) | Serial Out");
        $display("------------------------------------------------------");

        // Cycle 1: Enter 1
        serial_in = 1; @(posedge clk); #1;
        $display("%-4d |    %b     |          %b          |     %b      (1 enters Q3)", $time, serial_in, q_parallel, q_serial);

        // Cycle 2: Enter 0
        serial_in = 0; @(posedge clk); #1;
        $display("%-4d |    %b     |          %b          |     %b      (1 moves to Q2, 0 enters Q3)", $time, serial_in, q_parallel, q_serial);

        // Cycle 3: Enter 1
        serial_in = 1; @(posedge clk); #1;
        $display("%-4d |    %b     |          %b          |     %b      (pattern shifts right)", $time, serial_in, q_parallel, q_serial);

        // Cycle 4: Enter 1
        serial_in = 1; @(posedge clk); #1;
        $display("%-4d |    %b     |          %b          |     %b      (Full: 1011 entered)", $time, serial_in, q_parallel, q_serial);

        // Cycle 5: Shift Out (Enter 0)
        serial_in = 0; @(posedge clk); #1;
        $display("%-4d |    %b     |          %b          |     %b      (shifting out...)", $time, serial_in, q_parallel, q_serial);

        // Cycle 6: Shift Out (Enter 0)
        serial_in = 0; @(posedge clk); #1;
        $display("%-4d |    %b     |          %b          |     %b", $time, serial_in, q_parallel, q_serial);

        $finish;
    end
endmodule