`timescale 1ns/1ps

// XNOR Gate using NAND
module xnor_using_nand(
    input a,
    input b,
    output y
);
    wire n1, n2, n3, xor_out;

    // XOR using NAND
    nand nand1(n1, a, b);
    nand nand2(n2, a, n1);
    nand nand3(n3, b, n1);
    nand nand4(xor_out, n2, n3);

    // XOR ko invert karke XNOR banao
    nand nand5(y, xor_out, xor_out);

endmodule

// Testbench
module tb_xnor_using_nand;
    reg a, b;
    wire y;

    xnor_using_nand dut (
        .a(a),
        .b(b),
        .y(y)
    );

    initial begin
        $dumpfile("xnor_using_nand.vcd");
        $dumpvars(0, tb_xnor_using_nand);

        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        $display("Test Complete");
        $finish;
    end
endmodule
