module sync_up_counter (
    input wire clk,
    input wire pr, clr,
    output wire [2:0] count
);
    wire qa, qb, qc;
    
    jk_mux_final FF_A (.J(1'b1), .K(1'b1), .clk(clk), .pr(pr), .clr(clr), .Q(qa));
    jk_mux_final FF_B (.J(qa),   .K(qa),   .clk(clk), .pr(pr), .clr(clr), .Q(qb));
    jk_mux_final FF_C (.J(qa&qb),.K(qa&qb),.clk(clk), .pr(pr), .clr(clr), .Q(qc));

    assign count = {qc, qb, qa};
endmodule