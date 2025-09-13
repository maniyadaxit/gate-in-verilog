`timescale 1ns/1ps

// NOT Gate using NAND
module not_using_nand(
    input a,
    output y
);
    // दोनों inputs same रखें
    nand nand1(y, a, a);
endmodule

// Testbench
module tb_not_using_nand;
    reg a;
    wire y;

    not_using_nand dut (
        .a(a),
        .y(y)
    );

    initial begin
        $dumpfile("not_using_nand.vcd");
        $dumpvars(0, tb_not_using_nand);

        a = 0; #10;
        a = 1; #10;

        $display("Test Complete");
        $finish;
    end
endmodule
