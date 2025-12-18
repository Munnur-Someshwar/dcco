// --- 2-Bit Magnitude Comparator Module ---
module comparator_2bit (
    input [1:0] A, B,
    output reg A_gt_B, A_lt_B, A_eq_B
);
    always @(*) begin
        if (A > B) begin
            A_gt_B = 1'b1; A_lt_B = 1'b0; A_eq_B = 1'b0;
        end
        else if (A < B) begin
            A_gt_B = 1'b0; A_lt_B = 1'b1; A_eq_B = 1'b0;
        end
        else begin
            A_gt_B = 1'b0; A_lt_B = 1'b0; A_eq_B = 1'b1;
        end
    end
endmodule

// --- Testbench to generate all 16 cases ---
module tb_2bit_comparator;
    reg [1:0] A, B;
    wire gt, lt, eq;
    integer i, j;

    comparator_2bit uut (
        .A(A), .B(B), 
        .A_gt_B(gt), .A_lt_B(lt), .A_eq_B(eq)
    );

    initial begin
        $display(" A  B | GT LT EQ");
        $display("---------");
        
        for (i = 0; i < 4; i = i + 1) begin
            for (j = 0; j < 4; j = j + 1) begin
                A = i; B = j;
                #10;
                $display("%b %b |  %b  %b  %b", A, B, gt, lt, eq);
            end
        end
        $finish;
    end
endmodule