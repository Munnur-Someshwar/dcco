module ring_counter (
    input wire clk, init, // init signal to set starting state
    output wire [3:0] q
);
    // Connection: Q3 -> Q2 -> Q1 -> Q0 -> Q3 (Feedback)
    // To start a ring counter, we need one bit to be '1'.
    // We use 'init' to Preset FF3 to 1 and Clear others to 0.

    jk_mux_final FF3 (.J(q[0]), .K(~q[0]), .clk(clk), .pr(init), .clr(1'b1), .Q(q[3]));
    jk_mux_final FF2 (.J(q[3]), .K(~q[3]), .clk(clk), .pr(1'b1), .clr(init), .Q(q[2]));
    jk_mux_final FF1 (.J(q[2]), .K(~q[2]), .clk(clk), .pr(1'b1), .clr(init), .Q(q[1]));
    jk_mux_final FF0 (.J(q[1]), .K(~q[1]), .clk(clk), .pr(1'b1), .clr(init), .Q(q[0]));

endmodule