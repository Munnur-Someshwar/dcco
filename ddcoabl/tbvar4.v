`timescale 1ns / 1ps

module tb_mux_4var();

    // Inputs
    reg A, B, C, D;
    // Outputs
    wire Y;

    // Instantiate the Unit Under Test (UUT)
    mux_4var_impl uut (
        .A(A), 
        .B(B), 
        .C(C), 
        .D(D), 
        .Y(Y)
    );

    // Variable for the loop
    integer i;

    initial begin
        // Display header for the results
        $display("Time\t A B | C D | Y (Output)");
        $display("----------------------------");

        // Loop through all 16 combinations (2^4)
        for (i = 0; i < 16; i = i + 1) begin
            {A, B, C, D} = i; // Assign bit values using concatenation
            #10; // Wait 10 time units
            $display("%0t\t %b %b | %b %b | %b", $time, A, B, C, D, Y);
        end

        #10;
        $display("----------------------------");
        $display("Simulation Complete.");
        $finish;
    end

endmodule