module jk_mux_final (
    input wire J, K, clk,
    input wire pr, clr, // Active-low Preset and Clear
    output reg Q
);
    wire next_Q;
    wire i0, i1, i2, i3;

    // 4:1 MUX Mapping for Synchronous Logic
    assign i0 = Q;      // 00: HOLD
    assign i1 = 1'b0;   // 01: RESET
    assign i2 = 1'b1;   // 10: SET
    assign i3 = ~Q;     // 11: TOGGLE

    assign next_Q = (J == 0 && K == 0) ? i0 :
                    (J == 0 && K == 1) ? i1 :
                    (J == 1 && K == 0) ? i2 : i3;

    // Asynchronous Overrides + Synchronous Edge Trigger
    always @(posedge clk or negedge pr or negedge clr) begin
        if (!pr)        Q <= 1'b1; // ASYNC SET
        else if (!clr)  Q <= 1'b0; // ASYNC RESET
        else            Q <= next_Q; // Synchronous States
    end
endmodule