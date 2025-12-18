module johnson_counter (
    input wire clk, clr,
    output wire [3:0] q
);
    // Feedback: The inverted output of the last stage (~q[0]) 
    // is fed back to the first stage (q[3]).

    jk_mux_final FF3 (.J(~q[0]), .K(q[0]),  .clk(clk), .pr(1'b1), .clr(clr), .Q(q[3]));
    jk_mux_final FF2 (.J(q[3]),  .K(~q[3]), .clk(clk), .pr(1'b1), .clr(clr), .Q(q[2]));
    jk_mux_final FF1 (.J(q[2]),  .K(~q[2]), .clk(clk), .pr(1'b1), .clr(clr), .Q(q[1]));
    jk_mux_final FF0 (.J(q[1]),  .K(~q[1]), .clk(clk), .pr(1'b1), .clr(clr), .Q(q[0]));

endmodule