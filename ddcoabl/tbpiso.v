`timescale 1ns / 1ps
module tb_piso_pipo();
    reg clk, pr, clr, load;
    reg [3:0] par_in;
    wire [3:0] q_par;
    wire q_ser;

    piso_pipo_reg uut (clk, pr, clr, load, par_in, q_par, q_ser);

    always #5 clk = ~clk;

    initial begin
        clk = 0; pr = 1; clr = 0; load = 0; par_in = 4'b0000;
        #10 clr = 1;

        $display("Time | Load | Parallel In | PIPO (Q3-Q0) | PISO (Out)");
        $display("------------------------------------------------------");

        // Step 1: PIPO Load (Load 1101)
        load = 1; par_in = 4'b1101; @(posedge clk); #1;
        $display("%-4d |  %b   |    %b     |     %b     |     %b      (Parallel Load)", $time, load, par_in, q_par, q_ser);

        // Step 2: PISO Shift Out
        load = 0; 
        repeat (4) begin
            @(posedge clk); #1;
            $display("%-4d |  %b   |    XXXX     |     %b     |     %b      (Shifting Right)", $time, load, q_par, q_ser);
        end

        $finish;
    end
endmodule