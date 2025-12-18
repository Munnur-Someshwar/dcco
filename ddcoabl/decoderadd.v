// --- 1. Define the 3-to-8 Decoder ---
module decoder3x8 (
    input [2:0] x,
    output reg [7:0] d
);
    always @(*) begin
        d = 8'b00000000;
        d[x] = 1'b1; // Set the bit corresponding to the decimal value of x
    end
endmodule

// --- 2. Implement Full Adder using Decoder ---
module full_adder_decoder (
    input a, b, cin,
    output sum, cout
);
    wire [7:0] w; // Wires to carry the 8 minterms

    // Instantiate the decoder
    // Inputs {a, b, cin} act as the 3-bit selection lines
    decoder3x8 dec (
        .x({a, b, cin}),
        .d(w)
    );

    // Sum = Σm(1, 2, 4, 7)
    assign sum = w[1] | w[2] | w[4] | w[7];

    // Cout = Σm(3, 5, 6, 7)
    assign cout = w[3] | w[5] | w[6] | w[7];

endmodule