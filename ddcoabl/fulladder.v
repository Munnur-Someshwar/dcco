// Define a basic NAND gate
module my_nand(input a, b, output y);
    assign y = ~(a & b);
endmodule

// Full Adder using only NAND gates
module full_adder_nand(
    input A, B, Cin,
    output Sum, Cout
);
    wire n1, n2, n3, n4, n5, n6, n7, n8, n9;

    // First Half Adder logic using NANDs
    my_nand g1(A, B, n1);
    my_nand g2(A, n1, n2);
    my_nand g3(B, n1, n3);
    my_nand g4(n2, n3, n4); // n4 is the intermediate sum (A XOR B)

    // Second Half Adder logic using NANDs
    my_nand g5(n4, Cin, n5);
    my_nand g6(n4, n5, n6);
    my_nand g7(Cin, n5, n7);
    my_nand g8(n6, n7, Sum); // Final Sum output

    // Final Carry Out logic
    my_nand g9(n1, n5, Cout); // Final Carry output

endmodule