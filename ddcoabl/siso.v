module siso_sipo_reg (
    input wire clk, pr, clr,
    input wire serial_in,
    output wire [3:0] q_parallel, // SIPO
    output wire q_serial          // SISO
);
    wire q3, q2, q1, q0;

    // FF3: Most Significant Bit (Leftmost) - Receives Serial In
    jk_mux_final FF3 (.J(serial_in), .K(~serial_in), .clk(clk), .pr(pr), .clr(clr), .Q(q3));

    // FF2: Receives data from FF3
    jk_mux_final FF2 (.J(q3), .K(~q3), .clk(clk), .pr(pr), .clr(clr), .Q(q2));

    // FF1: Receives data from FF2
    jk_mux_final FF1 (.J(q2), .K(~q2), .clk(clk), .pr(pr), .clr(clr), .Q(q1));

    // FF0: Least Significant Bit (Rightmost)
    jk_mux_final FF0 (.J(q1), .K(~q1), .clk(clk), .pr(pr), .clr(clr), .Q(q0));

    // Concatenate for the display: Q3 is MSB, Q0 is LSB
    assign q_parallel = {q3, q2, q1, q0};
    
    // Serial out is the last bit in the chain
    assign q_serial = q0;

endmodule