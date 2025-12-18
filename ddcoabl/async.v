module sync_up_counter (
    input wire clk,
    input wire pr, clr,
    output wire [2:0] count
);
    wire qa, qb, qc;
    
    // QA (LSB): Toggles every clock (J=1, K=1)
    jk_mux_final FF_A ( .J(1'b1), .K(1'b1), .clk(clk), .pr(pr), .clr(clr), .Q(qa) );

    // QB: Toggles only when QA is 1
    jk_mux_final FF_B ( .J(qa),   .K(qa),   .clk(clk), .pr(pr), .clr(clr), .Q(qb) );

    // QC (MSB): Toggles only when (QA AND QB) are both 1
    jk_mux_final FF_C ( .J(qa & qb), .K(qa & qb), .clk(clk), .pr(pr), .clr(clr), .Q(qc) );

    // Concatenate bits so QC is MSB (Decimal 4) and QA is LSB (Decimal 1)
    assign count = {qc, qb, qa}; 
endmodule