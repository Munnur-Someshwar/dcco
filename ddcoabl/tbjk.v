`timescale 1ns / 1ps

module tb_final();
    reg J, K, clk, pr, clr;
    wire Q;

    // Instance of the design
    jk_mux_final uut (J, K, clk, pr, clr, Q);

    always #10000000 clk = ~clk; 

    initial begin
        clk = 0; pr = 1; clr = 1; J = 0; K = 0;

        $display("%-10s %-5s | %-3s | %-1s | %-s", "Time", "Pr Cl", "J K", "Q", "State Type");
        $display("----------------------------------------------------------");

        // 1. ASYNC RESET
        #2200000 clr = 0; #100;
        $display("%-10d 1  0  | X X | %b | ASYNC RESET", $time, Q);
        #100 clr = 1;

        // 2. ASYNC SET
        #2300000 pr = 0; #100;
        $display("%-10d 0  1  | X X | %b | ASYNC SET", $time, Q);
        #100 pr = 1;

        // 3. SYNC HOLD
        #10500000 J = 0; K = 0; 
        @(posedge clk); #1000;
        $display("%-10d 1  1  | 0 0 | %b | SYNC HOLD", $time, Q);

        // 4. SYNC RESET
        #20000000 J = 0; K = 1; 
        @(posedge clk); #1000;
        $display("%-10d 1  1  | 0 1 | %b | SYNC RESET", $time, Q);

        // 5. SYNC SET
        #20000000 J = 1; K = 0; 
        @(posedge clk); #1000;
        $display("%-10d 1  1  | 1 0 | %b | SYNC SET", $time, Q);

        // 6. SYNC TOGGLE
        #20000000 J = 1; K = 1; 
        @(posedge clk); #1000;
        $display("%-10d 1  1  | 1 1 | %b | SYNC TOGGLE", $time, Q);

        $finish;
    end
endmodule