module tb_mux8();
    reg a, b, c, d;
    wire y;
    integer j;

    mux8to1_4var uut (a, b, c, d, y);

    initial begin
        $display("A B C | D | Y");
        $display("----------");
        for (j = 0; j < 16; j = j + 1) begin
            {a, b, c, d} = j;
            #10;
            $display("%b %b %b | %b | %b", a, b, c, d, y);
        end
        $finish;
    end
endmodule