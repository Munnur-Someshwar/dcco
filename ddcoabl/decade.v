module decade_counter (
    input wire clk, pr, clr_in,
    output wire [3:0] q
);
    wire qa, qb, qc, qd;
    wire reset_logic;

    // Reset when count = 10 (Binary 1010: qd=1 and qb=1)
    assign reset_logic = clr_in & ~(qd & qb);

    jk_mux_final FF_A (.J(1'b1), .K(1'b1), .clk(clk), .pr(pr), .clr(reset_logic), .Q(qa));
    jk_mux_final FF_B (.J(qa),   .K(qa),   .clk(clk), .pr(pr), .clr(reset_logic), .Q(qb));
    jk_mux_final FF_C (.J(qa&qb),.K(qa&qb),.clk(clk), .pr(pr), .clr(reset_logic), .Q(qc));
    jk_mux_final FF_D (.J(qa&qb&qc), .K(qa&qb&qc), .clk(clk), .pr(pr), .clr(reset_logic), .Q(qd));

    assign q = {qd, qc, qb, qa};
endmodule