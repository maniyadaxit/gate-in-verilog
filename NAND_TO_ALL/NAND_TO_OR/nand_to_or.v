`timescale 1ns/1ps

// OR Gate using NAND
module or_using_nand(
    input a,
    input b,
    output y
);
    wire a_inv, b_inv;

    // इनपुट invert करने के लिए NAND
    nand nand1(a_inv, a, a);
    nand nand2(b_inv, b, b);

    // दोनों inverted inputs को NAND में डालो
    nand nand3(y, a_inv, b_inv);

endmodule

// Testbench
module tb_or_using_nand;
    reg a, b;
    wire y;

    or_using_nand dut (
        .a(a),
        .b(b),
        .y(y)
    );

    initial begin
        $dumpfile("or_using_nand.vcd");
        $dumpvars(0, tb_or_using_nand);

        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        $display("Test Complete");
        $finish;
    end
endmodule
