// --- 1. Define the 3-to-8 Decoder ---
module decoder3x8 (
    input [2:0] x,
    output reg [7:0] d
);
    always @(*) begin
        d = 8'b00000000;
        d[x] = 1'b1; // The input x selects which output bit is high
    end
endmodule

// --- 2. Implement Full Subtractor using Decoder ---
module full_subtractor_decoder (
    input a, b, bin,
    output diff, bout
);
    wire [7:0] m; // Wires representing minterms m0 to m7

    // Instantiate the decoder
    // The inputs {a, b, bin} form a 3-bit binary number
    decoder3x8 dec (
        .x({a, b, bin}),
        .d(m)
    );

    // Difference = Σm(1, 2, 4, 7)
    assign diff = m[1] | m[2] | m[4] | m[7];

    // Borrow Out = Σm(1, 2, 3, 7)
    assign bout = m[1] | m[2] | m[3] | m[7];

endmodule