module piso_pipo_reg (
    input wire clk, pr, clr,
    input wire load,           // 1 = PIPO Load, 0 = PISO Shift
    input wire [3:0] par_in,   // Parallel Data Input
    output wire [3:0] q_par,   // Parallel Output (PIPO)
    output wire q_ser          // Serial Output (PISO)
);
    wire [3:0] d;

    // MUX Logic: If load is 1, take par_in. If load is 0, take previous Q (Shift Right).
    assign d[3] = (load) ? par_in[3] : 1'b0; 
    assign d[2] = (load) ? par_in[2] : q_par[3];
    assign d[1] = (load) ? par_in[1] : q_par[2];
    assign d[0] = (load) ? par_in[0] : q_par[1];

    // Instantiate 4 JK Flip-Flops
    jk_mux_final FF3 (.J(d[3]), .K(~d[3]), .clk(clk), .pr(pr), .clr(clr), .Q(q_par[3]));
    jk_mux_final FF2 (.J(d[2]), .K(~d[2]), .clk(clk), .pr(pr), .clr(clr), .Q(q_par[2]));
    jk_mux_final FF1 (.J(d[1]), .K(~d[1]), .clk(clk), .pr(pr), .clr(clr), .Q(q_par[1]));
    jk_mux_final FF0 (.J(d[0]), .K(~d[0]), .clk(clk), .pr(pr), .clr(clr), .Q(q_par[0]));

    // PISO serial out is the last bit (LSB)
    assign q_ser = q_par[0];

endmodule