// --- 1. Define a NAND gate module ---
module my_nand (
    input p, q,
    output r
);
    assign r = ~(p & q);
endmodule

// --- 2. Implement Half Adder using NAND Gates ---
module half_adder_nand (
    input a, b,
    output sum, carry
);
    wire w1, w2, w3, w4;

    // Gate 1: Common NAND gate
    my_nand g1 (.p(a),  .q(b),  .r(w1)); // w1 = ~(a & b)

    // Gate 2 & 3: Part of the XOR (Sum) logic
    my_nand g2 (.p(a),  .q(w1), .r(w2)); // w2 = ~(a & w1)
    my_nand g3 (.p(w1), .q(b),  .r(w3)); // w3 = ~(w1 & b)

    // Gate 4: Final Sum output
    my_nand g4 (.p(w2), .q(w3), .r(sum)); // sum = ~(w2 & w3)

    // Gate 5: Carry output (Inverting the first NAND)
    my_nand g5 (.p(w1), .q(w1), .r(carry)); // carry = ~(w1 & w1) = a & b

endmodule
