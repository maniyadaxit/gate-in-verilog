`timescale 1ns/1ps

// XOR Gate using NAND
module xor_using_nand(
    input a,
    input b,
    output y
);
    wire n1, n2, n3;

    nand nand1(n1, a, b);   // Step 1
    nand nand2(n2, a, n1);  // Step 2
    nand nand3(n3, b, n1);  // Step 3
    nand nand4(y, n2, n3);  // Step 4 (XOR output)

endmodule

// Testbench
module tb_xor_using_nand;
    reg a, b;
    wire y;

    xor_using_nand dut (
        .a(a),
        .b(b),
        .y(y)
    );

    initial begin
        $dumpfile("xor_using_nand.vcd");
        $dumpvars(0, tb_xor_using_nand);

        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        $display("Test Complete");
        $finish;
    end
endmodule
