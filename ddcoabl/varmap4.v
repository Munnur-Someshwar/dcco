module mux_4var_impl (
    input wire A, B, // Select Lines
    input wire C, D, // Mapping Variables
    output reg Y     // Final Function Output
);

    // Internal wires representing the mapping expressions
    wire i0, i1, i2, i3;

    // Mapping Logic based on the Truth Table expressions
    assign i0 = C & D;   // AND logic
    assign i1 = ~D;      // NOT logic
    assign i2 = C;       // Direct mapping
    assign i3 = 1'b1;    // Constant High

    // 4:1 Multiplexer logic
    always @(*) begin
        case ({A, B})
            2'b00: Y = i0;
            2'b01: Y = i1;
            2'b10: Y = i2;
            2'b11: Y = i3;
            default: Y = 1'b0;
        endcase
    end

endmodule