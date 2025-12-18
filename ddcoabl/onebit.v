// --- 1-Bit Comparator Module ---
module comparator_1bit (
    input a, b,
    output reg a_gt_b, a_lt_b, a_eq_b
);
    always @(*) begin
        // Using high-level logic for clarity
        a_gt_b = (a > b);
        a_lt_b = (a < b);
        a_eq_b = (a == b);
    end
endmodule

// --- Testbench to verify the logic ---
module tb_comparator;
    reg a, b;
    wire gt, lt, eq;

    // Instantiate the comparator
    comparator_1bit uut (
        .a(a), .b(b), 
        .a_gt_b(gt), .a_lt_b(lt), .a_eq_b(eq)
    );

    initial begin
        // Print Header
        $display("Time | A B | GT LT EQ");
        $display("---------------------");

        // Apply all 4 possible combinations
        a = 0; b = 0; #10;
        $display("%4t | %b %b |  %b  %b  %b", $time, a, b, gt, lt, eq);
        
        a = 0; b = 1; #10;
        $display("%4t | %b %b |  %b  %b  %b", $time, a, b, gt, lt, eq);
        
        a = 1; b = 0; #10;
        $display("%4t | %b %b |  %b  %b  %b", $time, a, b, gt, lt, eq);
        
        a = 1; b = 1; #10;
        $display("%4t | %b %b |  %b  %b  %b", $time, a, b, gt, lt, eq);
        
        $finish;
    end
endmodule