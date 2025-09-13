`timescale 1ns/1ps

// NOR Gate using NAND
module nor_using_nand(
    input a,
    input b,
    output y
);
    wire a_inv, b_inv;

    // Step 1: Inputs invert (NAND as NOT)
    nand nand1(a_inv, a, a);
    nand nand2(b_inv, b, b);

    // Step 2: Inverted inputs ko NAND me dal ke AND bana lo
    nand nand3(y, a_inv, b_inv); // Output is NOR
endmodule

// Testbench
module tb_nor_using_nand;
    reg a, b;
    wire y;

    nor_using_nand dut (
        .a(a),
        .b(b),
        .y(y)
    );

    initial begin
        $dumpfile("nor_using_nand.vcd");
        $dumpvars(0, tb_nor_using_nand);

        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        $display("Test Complete");
        $finish;
    end
endmodule
