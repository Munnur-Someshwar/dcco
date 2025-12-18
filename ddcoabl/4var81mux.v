module mux8to1_4var (
    input wire A, B, C, D, // 4 Variables
    output reg Y           // Output
);

    wire [7:0] i; // Data inputs for the 8:1 Mux

    // Minterm Mapping Logic
    // Example based on the table above:
    assign i[0] = D;     // m0=0, m1=1
    assign i[1] = ~D;    // m2=1, m3=0
    assign i[2] = 1'b1;  // m4=1, m5=1
    assign i[3] = 1'b0;  // m6=0, m7=0
    assign i[4] = D;     // m8=0, m9=1
    assign i[5] = ~D;    // m10=1, m11=0
    assign i[6] = 1'b0;  // m12=0, m13=0
    assign i[7] = 1'b1;  // m14=1, m15=1

    // 8:1 Multiplexer Logic
    always @(*) begin
        case ({A, B, C})
            3'b000: Y = i[0];
            3'b001: Y = i[1];
            3'b010: Y = i[2];
            3'b011: Y = i[3];
            3'b100: Y = i[4];
            3'b101: Y = i[5];
            3'b110: Y = i[6];
            3'b111: Y = i[7];
            default: Y = 1'b0;
        endcase
    end
endmodule