// --- 1. Define the 4:1 Multiplexer (Same as before) ---
module mux4x1 (
    input i0, i1, i2, i3,
    input s1, s0,
    output y
);
    assign y = (~s1 & ~s0 & i0) |
               (~s1 &  s0 & i1) |
               ( s1 & ~s0 & i2) |
               ( s1 &  s0 & i3);
endmodule

// --- 2. Implement Full Subtractor using the Mux ---
module full_subtractor (
    input a,      // Minuend (Select S1)
    input b,      // Subtrahend (Select S0)
    input bin,    // Borrow In
    output diff,
    output bout
);

    // Logic derived from Step 1
    // Diff Mux inputs: bin, ~bin, ~bin, bin
    mux4x1 diff_mux (
        .i0(bin),
        .i1(~bin),
        .i2(~bin),
        .i3(bin),
        .s1(a),
        .s0(b),
        .y(diff)
    );

    // Bout Mux inputs: bin, 1, 0, bin
    mux4x1 bout_mux (
        .i0(bin),
        .i1(1'b1),
        .i2(1'b0),
        .i3(bin),
        .s1(a),
        .s0(b),
        .y(bout)
    );

endmodule