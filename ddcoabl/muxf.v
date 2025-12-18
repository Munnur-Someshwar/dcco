// --- 1. Define the 4:1 Multiplexer ---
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

// --- 2. Implement Full Adder using the Mux ---
module full_adder (
    input a,      // Select input S1
    input b,      // Select input S0
    input cin,    // Third input
    output sum,
    output cout
);

    // Logic derived from Step 1
    // Sum Mux inputs: cin, ~cin, ~cin, cin
    mux4x1 sum_mux (
        .i0(cin),
        .i1(~cin),
        .i2(~cin),
        .i3(cin),
        .s1(a),
        .s0(b),
        .y(sum)
    );

    // Cout Mux inputs: 0, cin, cin, 1
    mux4x1 cout_mux (
        .i0(1'b0),
        .i1(cin),
        .i2(cin),
        .i3(1'b1),
        .s1(a),
        .s0(b),
        .y(cout)
    );

endmodule